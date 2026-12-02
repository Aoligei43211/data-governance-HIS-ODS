# -*- coding: utf-8 -*-
"""
读取染色工作簿（10/11 列中文表头），生成可交 DBA 执行的列注释 DDL。
输出到 sql/注释DDL/generated/：02_列注释.sql（全量）+ 列注释_<分类>.sql（按分类拆分）。

只生成「建议注释非空、与现有注释不同、不含待补充/括号尾注」的列；仅改 COMMENT，
类型按工作簿原样回填，可空性从 data/metadata/ods_his_columns.tsv 查（工作簿已不含该列）。

用法（仓库根目录）：
  python gen_alter_sql.py                     # 读默认底稿（仓库外 _本地工作底稿_不上传/注释重做任务）
  python gen_alter_sql.py 其它底稿.xlsx        # 指定底稿
"""
import csv
import datetime
import os
import re
import sys

from openpyxl import load_workbook

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
LOCAL_XLSX_DIR = os.environ.get(
    "LOCAL_XLSX_DIR",
    os.path.join(os.path.dirname(ROOT), "数治_补充注释", "_本地工作底稿_不上传", "注释重做任务"),
)
META_COLUMNS = os.path.join(ROOT, "data", "metadata", "ods_his_columns.tsv")
INT_TYPES = {"bigint", "int", "smallint", "tinyint", "largeint", "integer"}
SUFFIX_RE = re.compile(r"\s*\((?:ALL NULL|Almost NULL|全为占位符[^)]*)\)\s*$")


def norm_type(t: str) -> str:
    """information_schema 显示类型 → Doris DDL 可用类型。"""
    t = (t or "").strip()
    m = re.match(r"^([a-zA-Z0-9]+)\s*(.*)$", t)
    if not m:
        return t
    base, rest = m.group(1).lower(), m.group(2)
    if base in INT_TYPES:
        return "int" if base == "integer" else base
    if base == "decimalv3":
        return "decimal" + rest
    return t


def q(s: str) -> str:
    return s.strip().replace("\\", "\\\\").replace('"', '\\"')


def header(title, n):
    return f"""-- ============================================================
-- {title}
-- 生成时间：{datetime.datetime.now():%Y-%m-%d %H:%M}
-- 语句数：{n}
-- 目标库：datacenter（Apache Doris）
-- 执行方式：mysql --default-character-set=utf8mb4 ... < 本文件
-- 注意：仅改 COMMENT，类型/可空性已按元数据回填；执行后用 information_schema 校验
-- ============================================================

"""


def load_nullable():
    """(表名, 列名) -> 是否可空（是/否）。"""
    out = {}
    if not os.path.exists(META_COLUMNS):
        print(f"警告：找不到元数据 {META_COLUMNS}，可空性一律按 NULL 处理")
        return out
    with open(META_COLUMNS, encoding="utf-8-sig", newline="") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            out[(r["table_name"], r["column_name"])] = r.get("is_nullable", "YES") == "YES"
    return out


def main():
    wb_path = sys.argv[1] if len(sys.argv) > 1 else os.path.join(
        LOCAL_XLSX_DIR, "ods_his注释补充工作底稿.xlsx")
    if not os.path.isabs(wb_path):
        wb_path = os.path.join(ROOT, wb_path)
    if not os.path.exists(wb_path):
        sys.exit(f"底稿不存在：{wb_path}")
    wb = load_workbook(wb_path, data_only=True, read_only=True)
    nullable = load_nullable()
    outdir = os.path.join(ROOT, "sql", "注释DDL", "generated")
    os.makedirs(outdir, exist_ok=True)

    by_cat = {}
    col_cnt = 0
    skipped_no_nullable = 0
    for ws in wb.worksheets:
        if ws.title in ("说明", "缺口统计", "轮次进度"):
            continue
        rows = ws.iter_rows(values_only=True)
        try:
            hdr = [str(h) if h is not None else None for h in next(rows)]
        except StopIteration:
            continue
        idx = {name: i for i, name in enumerate(hdr) if name}
        # 中文表头（标准）；兼容旧英文表头
        if "表名" in idx:
            k_t, k_c, k_cur, k_new, k_type = "表名", "列名", "现有注释", "建议注释", "类型"
        elif "table_name" in idx:
            k_t, k_c, k_cur, k_new, k_type = (
                "table_name", "column_name", "current_comment", "suggested_comment", "column_type")
        else:
            print(f"跳过（表头不认识）：{ws.title} {hdr[:3]}…")
            continue

        stmts = []
        for row in rows:
            if row is None or row[idx[k_t]] is None:
                continue
            cur = str(row[idx[k_cur]] or "").strip()
            new = str(row[idx[k_new]] or "").strip()
            new = SUFFIX_RE.sub("", new).strip()      # 括号尾注在 DDL 末尾单独加，不参与比较
            if not new or new == cur or "待补充" in new:
                continue
            name, col = row[idx[k_t]], row[idx[k_c]]
            ddl_type = norm_type(row[idx[k_type]])
            is_null = nullable.get((name, col))
            if is_null is None:
                skipped_no_nullable += 1
                null = "NULL"
            else:
                null = "NULL" if is_null else "NOT NULL"
            stmts.append(f'ALTER TABLE {name} MODIFY COLUMN {col} {ddl_type} {null} COMMENT "{q(new)}";')
        if stmts:
            by_cat[ws.title] = stmts
            col_cnt += len(stmts)

    parts = []
    for cat, stmts in by_cat.items():
        parts.append(f"-- [{cat}]（{len(stmts)} 列）\n" + "\n".join(stmts))
    open(os.path.join(outdir, "02_列注释.sql"), "w", encoding="utf-8").write(
        header("列注释补充 DDL", col_cnt) + "\n\n".join(parts) + "\n")

    safe = lambda s: re.sub(r'[\\/:*?"<>|()]', "", s)
    for cat, stmts in by_cat.items():
        open(os.path.join(outdir, f"列注释_{safe(cat)}.sql"), "w", encoding="utf-8").write(
            header(f"列注释补充 · {cat}", len(stmts)) + "\n\n".join(stmts) + "\n")

    print(f"列注释 DDL：{col_cnt} 条 → sql/注释DDL/generated/（按 {len(by_cat)} 个分类拆分）")
    if skipped_no_nullable:
        print(f"注意：{skipped_no_nullable} 条在元数据里查不到可空性，按 NULL 处理")
    if col_cnt == 0:
        print("（没有生成任何语句：检查底稿的「建议注释」列是否为空，或与「现有注释」完全相同）")
        sys.exit(1)


if __name__ == "__main__":
    main()
