# -*- coding: utf-8 -*-
"""
批量计算 metadata 中 523 张表全部 11905 列的空值占比（连库只读，Doris）。
空值占比 = (COUNT(*) - COUNT(col)) / COUNT(*)。

输出：json { (table, column): {"total": n, "non_null": m, "null_rate": r} }
断点续跑：结果文件已存在时跳过已完成表。
用法：python calc_null_rate.py
"""
import csv, json, os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from db_helper import run_sql, ROOT

META = os.path.join(ROOT, 'data', 'metadata')
OUT = os.path.join(os.path.dirname(ROOT), '数治_补充注释', '_本地工作底稿_不上传', 'null_rate_results.json')
BATCH = 200  # 每批最多列数，防止 SQL 过长

# 读列清单
tables = {}
with open(os.path.join(META, 'ods_his_columns.tsv'), encoding='utf-8-sig', newline='') as f:
    for r in csv.DictReader(f, delimiter='\t'):
        tables.setdefault(r['table_name'], []).append(r['column_name'])

# 加载已有结果
if os.path.exists(OUT):
    with open(OUT, encoding='utf-8') as f:
        raw = json.load(f)
    results = {(k.split("\x00")[0], k.split("\x00")[1]): v for k, v in raw.items()}
else:
    results = {}
print('已缓存表数:', len({k[0] for k in results}) if results else 0, '/', len(tables))

def progress(tables_done):
    return f"{tables_done}/{len(tables)}"

def key(t, c):
    return t + "\x00" + c

t_done = 0
for tname, cols in tables.items():
    # 若该表所有列都已有结果，跳过
    if all(key(tname, c) in results for c in cols):
        t_done += 1
        continue
    # 分片
    for b in range(0, len(cols), BATCH):
        chunk = cols[b:b+BATCH]
        parts = [f"COUNT(`{c}`) AS `c_{i}`" for i, c in enumerate(chunk)]
        sql = "SELECT COUNT(*) AS total, " + ", ".join(parts) + f" FROM {tname};"
        try:
            rows = run_sql(sql, timeout=300)
        except Exception as e:
            # 单表失败：记录该表所有列为错误
            for c in chunk:
                results[key(tname, c)] = {"total": None, "non_null": None, "null_rate": None, "error": str(e)[:200]}
            print(f"[ERR] {tname} 批{b}: {str(e)[:120]}")
            continue
        # rows[0]=表头, rows[1]=数据
        if len(rows) < 2:
            for c in chunk:
                results[key(tname, c)] = {"total": 0, "non_null": 0, "null_rate": None, "error": "empty"}
            continue
        data = rows[1]
        total = int(data[0])
        for i, c in enumerate(chunk):
            non_null = int(data[i+1]) if data[i+1] not in (None, 'NULL', '') else 0
            if total == 0:
                rate = None
            else:
                rate = round((total - non_null) / total, 4)
            results[key(tname, c)] = {"total": total, "non_null": non_null, "null_rate": rate}
    t_done += 1
    # 每完成 20 张表存一次
    if t_done % 20 == 0 or t_done == len(tables):
        with open(OUT, 'w', encoding='utf-8') as f:
            json.dump({k: v for k, v in results.items()}, f, ensure_ascii=False)
        print(f"进度: {progress(t_done)}  已算列: {len(results)}")

# 最终落盘
with open(OUT, 'w', encoding='utf-8') as f:
    json.dump({k: v for k, v in results.items()}, f, ensure_ascii=False)
print("完成。总结果数:", len(results), " 目标列数:", sum(len(v) for v in tables.values()))
