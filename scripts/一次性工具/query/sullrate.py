r"""统计 qfor211.py 查询所用字段的空值占比。

统计对象与 qfor211.py 一致：ods_his_ss_user 中以 DR 结尾的指针列（共 21 个）。
统计口径与 qfor211.py 的「前 20 行」不同，这里对**全表**做一次聚合：
    总行数   = COUNT(*)
    空值行数 = 该字段 IS NULL 的行数
    空值占比 = 空值行数 / 总行数

结果写入 data/query_results/sullrate_ss_user_DR.xlsx，终端只打印摘要。
列清单、表名等配置全部复用 qfor211.py，避免两个脚本口径不一致。

用法（在仓库根目录）：
    python scripts\query\sullrate.py
"""

from datetime import datetime

from openpyxl import Workbook
from openpyxl.styles import Alignment, Border, Font, PatternFill, Side
from openpyxl.utils import get_column_letter
from sqlalchemy import create_engine, text

from qfor211 import (
    COLUMN_SUFFIX,
    DB_NAME,
    DB_URL,
    PROJECT_ROOT,
    TABLE_NAME,
    get_dr_columns,
    load_table,
)

OUTPUT_FILE = PROJECT_ROOT / "data" / "query_results" / "sullrate_ss_user_DR.xlsx"

HEADER_FILL = PatternFill("solid", fgColor="DDEBF7")
EMPTY_FILL = PatternFill("solid", fgColor="F8CBAD")   # 全空
MOSTLY_FILL = PatternFill("solid", fgColor="FCE4D6")  # 多数为空（≥50%）
SOME_FILL = PatternFill("solid", fgColor="FFF2CC")    # 少量为空
HEADER_FONT = Font(bold=True)
THIN_BORDER = Border(*(Side(style="thin", color="D0D0D0"),) * 4)

LEVEL_EMPTY = "全空"
LEVEL_MOSTLY = "多数为空(≥50%)"
LEVEL_SOME = "少量为空"
LEVEL_NONE = "无空值"


def query_null_counts(engine, columns):
    """一次聚合拿到全表行数与每个字段的空值行数。"""
    aggregates = ",\n       ".join(
        f"SUM(CASE WHEN `{name}` IS NULL THEN 1 ELSE 0 END) AS `{name}__null`"
        for name in columns
    )
    sql = text(
        f"SELECT COUNT(*) AS total,\n"
        f"       {aggregates}\n"
        f"FROM `{DB_NAME}`.`{TABLE_NAME}`"
    )
    with engine.connect() as conn:
        result = conn.execute(sql).one()
    total = int(result[0])
    counts = {name: int(result._mapping[f"{name}__null"] or 0) for name in columns}
    return total, counts


def build_stats(columns, total, null_counts):
    """整理成 (字段名, 空值行数, 非空行数, 占比, 等级)，空值多的排前面。"""
    stats = []
    for name in columns:
        nulls = null_counts[name]
        ratio = (nulls / total) if total else None
        if ratio is None:
            level = "无数据"
        elif nulls == total:
            level = LEVEL_EMPTY
        elif ratio >= 0.5:
            level = LEVEL_MOSTLY
        elif nulls > 0:
            level = LEVEL_SOME
        else:
            level = LEVEL_NONE
        stats.append((name, nulls, total - nulls, ratio, level))
    stats.sort(key=lambda item: (item[3] is None, -(item[3] or 0), item[0]))
    return stats


def write_sheet(ws, columns, total, stats):
    """「空值占比」：顶部元信息 + 每个字段一行统计。"""
    meta_rows = [
        ("库名", DB_NAME),
        ("表名", TABLE_NAME),
        ("统计范围", f"全表 {total} 行；字段名以 {COLUMN_SUFFIX} 结尾的 {len(columns)} 个字段"),
        ("空值口径", "字段值 IS NULL 记为一条空值"),
        ("生成时间", datetime.now().strftime("%Y-%m-%d %H:%M:%S")),
    ]
    for key, value in meta_rows:
        ws.append([key, value])
        ws.cell(ws.max_row, 1).font = HEADER_FONT
        ws.cell(ws.max_row, 1).fill = HEADER_FILL

    ws.append([])
    header_row = ws.max_row + 1
    ws.append(["序号", "字段名", "总行数", "空值行数", "非空行数", "空值占比", "空值等级"])
    for cell in ws[header_row]:
        cell.fill = HEADER_FILL
        cell.font = HEADER_FONT
        cell.alignment = Alignment(horizontal="center", vertical="center")
        cell.border = THIN_BORDER
    ws.freeze_panes = f"A{header_row + 1}"

    fills = {
        LEVEL_EMPTY: EMPTY_FILL,
        LEVEL_MOSTLY: MOSTLY_FILL,
        LEVEL_SOME: SOME_FILL,
    }
    for idx, (name, nulls, not_nulls, ratio, level) in enumerate(stats, start=1):
        ws.append([idx, name, total, nulls, not_nulls, ratio, level])
        row_cells = ws[ws.max_row]
        for cell in row_cells:
            cell.border = THIN_BORDER
            cell.alignment = Alignment(horizontal="left", vertical="center")
        ratio_cell = row_cells[5]
        if ratio is None:
            ratio_cell.value = "无数据"
        else:
            ratio_cell.number_format = "0.00%"
        if level in fills:
            for cell in row_cells:
                cell.fill = fills[level]
            if level == LEVEL_EMPTY:
                row_cells[1].font = HEADER_FONT

    for idx, width in enumerate([8, 32, 12, 12, 12, 12, 20], start=1):
        ws.column_dimensions[get_column_letter(idx)].width = width
    ws.row_dimensions[header_row].height = 22


def main():
    engine = create_engine(DB_URL, pool_pre_ping=True)
    try:
        table = load_table(engine)
        columns = get_dr_columns(table)
        print(f"{TABLE_NAME}：以 {COLUMN_SUFFIX} 结尾的字段 {len(columns)} 个")
        if not columns:
            print("没有匹配的字段，未生成文件。")
            return

        total, null_counts = query_null_counts(engine, columns)
        stats = build_stats(columns, total, null_counts)
        print(f"全表共 {total} 行")

        wb = Workbook()
        ws = wb.active
        ws.title = "空值占比"
        write_sheet(ws, columns, total, stats)
        OUTPUT_FILE.parent.mkdir(parents=True, exist_ok=True)
        wb.save(OUTPUT_FILE)

        empty = sum(1 for item in stats if item[4] == LEVEL_EMPTY)
        mostly = sum(1 for item in stats if item[4] == LEVEL_MOSTLY)
        print(f"全空字段 {empty} 个，多数为空字段 {mostly} 个（阈值 50%）")
        print(f"已生成：{OUTPUT_FILE}")
    finally:
        engine.dispose()


if __name__ == "__main__":
    main()
