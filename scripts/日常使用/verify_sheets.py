# -*- coding: utf-8 -*-
"""校验：分类 CSV 与元数据一致性 + 三档染色是否生效（按置信度现算，无 tier 列）。
用法（仓库根目录）：python scripts/verify_sheets.py
"""
import csv
import os
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from openpyxl import Workbook, load_workbook

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
META = os.path.join(ROOT, "data", "metadata")
SHEETS = os.path.join(ROOT, "data", "sheets")

# 标准列（用户锁定顺序，10 列）
EXPECTED_HEADER = [
    "表名", "表注释", "列序", "类型", "列名", "现有注释", "建议注释",
    "空值占比", "置信度", "依据来源",
]
IDX_TABLE = 0
IDX_COL = 4
IDX_NULLRATE = 7

# 1. 元数据里的本轮 (table, column) 集合（剔除已做表，范围以剩余表清单为准）
LOCAL_DIR = os.path.join(os.path.dirname(ROOT), "数治_补充注释")
SCOPE_JSON = os.environ.get(
    "SCOPE_JSON", os.path.join(LOCAL_DIR, "已做工作表注释", "剩余表清单.json")
)
scope = None
if os.path.exists(SCOPE_JSON):
    import json
    scope = set(json.load(open(SCOPE_JSON, encoding="utf-8")))
    print("范围清单表数:", len(scope))
else:
    print("警告: 找不到范围清单，按全库校验")

meta_pairs = set()
with open(os.path.join(META, "ods_his_columns.tsv"), encoding="utf-8-sig", newline="") as f:
    for r in csv.DictReader(f, delimiter="\t"):
        if scope is not None and r["table_name"] not in scope:
            continue
        meta_pairs.add((r["table_name"], r["column_name"]))

# 2. 分类 CSV 汇总
csv_pairs = set()
csv_files = [x for x in os.listdir(SHEETS) if x.endswith(".csv")]
assert len(csv_files) == 21, f"应有21个CSV，实际{len(csv_files)}"
total = 0
nullrate_missing = 0
for fn in csv_files:
    with open(os.path.join(SHEETS, fn), encoding="utf-8-sig", newline="") as f:
        rd = csv.reader(f)
        header = next(rd)
        assert header == EXPECTED_HEADER, f"{fn} 表头不符: {header}"
        for row in rd:
            assert len(row) == len(EXPECTED_HEADER), f"{fn} 列数错误: {len(row)}"
            csv_pairs.add((row[IDX_TABLE], row[IDX_COL]))
            if not str(row[IDX_NULLRATE]).strip():
                nullrate_missing += 1
            total += 1

print("CSV 文件数:", len(csv_files))
print("CSV 数据行总数:", total)
print("范围内元数据列总数:", len(meta_pairs))
assert total == len(meta_pairs), "行数与范围内元数据不一致"
assert csv_pairs == meta_pairs, "CSV 与范围内元数据字段集合不一致"
print("字段集合与范围内元数据完全一致：OK")
print("空值占比缺失数:", nullrate_missing)
if nullrate_missing > 0:
    print("警告：仍有空值占比为空的字段（可能原表为空或查询失败，跑 calc_null_rate.py 刷新）")

# 3. 染色验证：按置信度现算三档，回读填充色
tmp = os.path.join(tempfile.gettempdir(), "_tier_color_test.xlsx")
wb = Workbook()
ws = wb.active
ws.append(["置信度", "x"])
for t in ("0.95", "0.70", "0.30", ""):
    ws.append([t, "v"])
import csv_to_xlsx as c2x
for i, t in enumerate(("0.95", "0.70", "0.30", ""), start=2):
    fill = c2x.TIER_FILL.get(c2x.tier_of(t))
    if fill:
        for c in ws[i]:
            c.fill = fill
wb.save(tmp)
wb2 = load_workbook(tmp)
ws2 = wb2.active
got = {r: ws2.cell(row=i, column=1).fill.fgColor.rgb for i, r in enumerate(("0.95", "0.70", "0.30", ""), start=2)}
print("染色回读:", got)
assert got["0.95"].endswith("C6EFCE") and got["0.70"].endswith("FFEB9C") and got["0.30"].endswith("FFC7CE")
assert ws2.cell(row=5, column=1).fill.patternType is None, "空置信度不应染色"
os.remove(tmp)
print("染色规则验证：OK")

# 4. 边界校验：0.90/0.60 归档
assert c2x.tier_of("0.90") == "绿" and c2x.tier_of("0.60") == "黄"
assert c2x.tier_of("0.8999") == "黄" and c2x.tier_of("0.5999") == "红"
print("三档边界校验：OK")
