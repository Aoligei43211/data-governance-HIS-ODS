r"""查询 ods_his_ss_user 中所有以 DR 结尾的字段（指针列），取前 20 行并导出 Excel。

DR 结尾的列在 TrakCare 里是行指针（指向其它表的 RowId），
列清单从 information_schema 动态反射得到，表结构变化后无需改脚本。

终端只打印摘要，结果写到 data/query_results/qfor211_ss_user_DR.xlsx：
  - 「DR字段数据」：20 行原始值，表头冻结、可筛选；
  - 「字段清单」：每个 DR 字段的非空行数与示例值，方便判断哪些指针列真有值。

用法（在仓库根目录）：
    python scripts\query\qfor211.py
"""

import os
import warnings
from datetime import datetime
from pathlib import Path

from openpyxl import Workbook
from openpyxl.styles import Alignment, Border, Font, PatternFill, Side
from openpyxl.utils import get_column_letter
from sqlalchemy import MetaData, Table, create_engine, select
from sqlalchemy.exc import SAWarning

# 连接信息：从仓库根目录 .env 读取（.env 不提交）；缺失时直接报错，不内置任何默认密码
PROJECT_ROOT = Path(__file__).resolve().parents[3]


def _load_env():
    env_path = PROJECT_ROOT / ".env"
    if env_path.exists():
        for line in env_path.read_text(encoding="utf-8").splitlines():
            line = line.strip()
            if line and not line.startswith("#") and "=" in line:
                k, v = line.split("=", 1)
                os.environ.setdefault(k.strip(), v.strip())


_load_env()
DB_USER = os.getenv("DB_USER")
DB_PASSWORD = os.getenv("DB_PASSWORD")
DB_HOST = os.getenv("DB_HOST")
DB_PORT = os.getenv("DB_PORT")
DB_NAME = os.getenv("DB_NAME", "datacenter")
if not all([DB_USER, DB_PASSWORD, DB_HOST, DB_PORT]):
    raise RuntimeError("缺少数据库连接配置，请按 .env.example 复制为 .env 并填写后再运行。")

DB_URL = (
    f"mysql+pymysql://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
    "?charset=utf8mb4"
)

TABLE_NAME = "ods_his_ss_user"
COLUMN_SUFFIX = "DR"  # 指针列命名后缀
ROW_LIMIT = 20        # 取前多少行

OUTPUT_FILE = PROJECT_ROOT / "data" / "query_results" / "qfor211_ss_user_DR.xlsx"

HEADER_FILL = PatternFill("solid", fgColor="DDEBF7")
NULL_FILL = PatternFill("solid", fgColor="F2F2F2")
HEADER_FONT = Font(bold=True)
NULL_FONT = Font(color="9E9E9E", italic=True)
THIN_BORDER = Border(*(Side(style="thin", color="D0D0D0"),) * 4)


def display_width(value):
    """按终端/Excel 的观感估算宽度：中文算 2 个字符。"""
    text = "" if value is None else str(value)
    return len(text) + sum(1 for ch in text if ord(ch) > 127)


def load_table(engine):
    """反射整张表；Doris 方言片段导致的反射告警在这里统一静音。"""
    # Doris 的建表语句带 DISTRIBUTED BY / PROPERTIES 等方言片段，
    # 反射时会报 Unknown schema content，属正常现象。
    with warnings.catch_warnings():
        warnings.simplefilter("ignore", SAWarning)
        return Table(
            TABLE_NAME, MetaData(),
            schema=DB_NAME,
            autoload_with=engine,
        )


def get_dr_columns(table):
    """返回表名以 DR 结尾的列名，保持列在表中的顺序。"""
    return [
        col.name for col in table.columns
        if col.name.upper().endswith(COLUMN_SUFFIX)
    ]


def write_sheet_data(ws, columns, rows):
    """「DR字段数据」：一行表头 + 20 行数据。"""
    ws.append(columns)
    for cell in ws[1]:
        cell.fill = HEADER_FILL
        cell.font = HEADER_FONT
        cell.alignment = Alignment(horizontal="center", vertical="center")
        cell.border = THIN_BORDER
    ws.freeze_panes = "A2"
    ws.auto_filter.ref = f"A1:{get_column_letter(len(columns))}{len(rows) + 1}"

    for row in rows:
        ws.append(list(row))
        for cell in ws[ws.max_row]:
            cell.border = THIN_BORDER
            cell.alignment = Alignment(horizontal="left", vertical="center")
            if cell.value is None:          # 空指针单元格铺浅灰底，一眼看出缺口
                cell.fill = NULL_FILL

    for idx, name in enumerate(columns, start=1):
        sample = ["" if r[idx - 1] is None else str(r[idx - 1]) for r in rows]
        width = max([display_width(name)] + [display_width(v) for v in sample]) + 2
        ws.column_dimensions[get_column_letter(idx)].width = min(max(width, 10), 40)

    ws.row_dimensions[1].height = 22


def write_sheet_columns(ws, columns, rows):
    """「字段清单」：元信息 + 每个 DR 字段的非空行数、示例值。"""
    meta_rows = [
        ("库名", DB_NAME),
        ("表名", TABLE_NAME),
        ("过滤条件", f"字段名以 {COLUMN_SUFFIX} 结尾"),
        ("取样行数", f"按 SSUSR_RowId 升序取前 {len(rows)} 行"),
        ("DR 字段数", len(columns)),
        ("生成时间", datetime.now().strftime("%Y-%m-%d %H:%M:%S")),
    ]
    for key, value in meta_rows:
        ws.append([key, value])
        ws.cell(ws.max_row, 1).font = HEADER_FONT
        ws.cell(ws.max_row, 1).fill = HEADER_FILL

    ws.append([])
    header_row = ws.max_row + 1
    ws.append(["序号", "字段名", "非空行数", f"缺值行数（共{len(rows)}行）", "示例值（首个非空）"])
    for cell in ws[header_row]:
        cell.fill = HEADER_FILL
        cell.font = HEADER_FONT
        cell.alignment = Alignment(horizontal="center", vertical="center")
        cell.border = THIN_BORDER

    for idx, name in enumerate(columns, start=1):
        values = [row[idx - 1] for row in rows]
        not_null = [v for v in values if v is not None]
        sample = not_null[0] if not_null else None
        ws.append([idx, name, len(not_null), len(values) - len(not_null), sample])
        for cell in ws[ws.max_row]:
            cell.border = THIN_BORDER
        ws.cell(ws.max_row, 5).font = NULL_FONT if sample is None else Font()

    widths = [8, 32, 12, 20, 28]
    for idx, width in enumerate(widths, start=1):
        ws.column_dimensions[get_column_letter(idx)].width = width


def main():
    engine = create_engine(DB_URL, pool_pre_ping=True)
    try:
        table = load_table(engine)
        dr_columns = get_dr_columns(table)
        print(f"{TABLE_NAME}：以 {COLUMN_SUFFIX} 结尾的字段 {len(dr_columns)} 个")
        if not dr_columns:
            print("没有匹配的字段，未生成文件。")
            return

        # 按主键排序，保证「前 20 行」每次结果一致（无主键时按库返回顺序）
        stmt = select(*(table.c[name] for name in dr_columns))
        if "SSUSR_RowId" in table.c:
            stmt = stmt.order_by(table.c.SSUSR_RowId)
        stmt = stmt.limit(ROW_LIMIT)

        with engine.connect() as conn:
            rows = conn.execute(stmt).fetchall()
        print(f"已取到 {len(rows)} 行数据")

        wb = Workbook()
        write_sheet_data(wb.active, dr_columns, rows)
        wb.active.title = "DR字段数据"
        write_sheet_columns(wb.create_sheet("字段清单"), dr_columns, rows)

        OUTPUT_FILE.parent.mkdir(parents=True, exist_ok=True)
        wb.save(OUTPUT_FILE)

        has_value = sum(
            1 for i in range(len(dr_columns))
            if any(row[i] is not None for row in rows)
        )
        print(f"其中 {has_value} 个字段在样本里有值，其余全为空")
        print(f"已生成：{OUTPUT_FILE}")
    finally:
        engine.dispose()


if __name__ == "__main__":
    main()
