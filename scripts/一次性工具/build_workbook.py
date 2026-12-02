# -*- coding: utf-8 -*-
"""
生成《ods_his注释补充工作底稿.xlsx》（人工工作底稿，放在仓库外，不进 git）：
  · 说明
  · 21 个业务分类 sheet（一个分类一个 sheet，列结构与 data/sheets 真源 CSV 完全一致），
    含治理工作列：suggested_comment / confidence / tier / evidence_source，并按 tier 染色
  · 缺口统计（按业务分类的表/列注释缺口）
不再生成独立的「表注释底表」：表注释随列注释表中的 table_comment 列一起处理。

工作列播种顺序：data/sheets 真源 CSV 为准；若旧底稿存在且 CSV 为空，按 (表名,列名) 保留旧人工注释。
用法（仓库根）：python scripts/一次性工具/build_workbook.py
"""
import csv
import glob
import os

from openpyxl import Workbook, load_workbook
from openpyxl.styles import Alignment, Border, Font, PatternFill, Side
from openpyxl.utils import get_column_letter

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SHEETS = os.path.join(ROOT, "data", "sheets")
META = os.path.join(ROOT, "data", "metadata")
LOCAL_XLSX_DIR = os.environ.get(
    "LOCAL_XLSX_DIR",
    os.path.join(os.path.dirname(ROOT), "数治_补充注释", "_本地工作底稿_不上传"),
)

HEAD_FILL = PatternFill("solid", fgColor="0F766E")
HEAD_FONT = Font(color="FFFFFF", bold=True, size=10.5)
TIER_FILL = {
    "绿": PatternFill("solid", fgColor="C6EFCE"),
    "黄": PatternFill("solid", fgColor="FFEB9C"),
    "红": PatternFill("solid", fgColor="FFC7CE"),
}
THIN = Border(*[Side(style="thin", color="D9E0E8")] * 4)
WIDTHS = [16, 30, 22, 6, 26, 18, 8, 16, 28, 30, 10, 6, 18]

HEADER = [
    "category", "table_name", "table_comment", "seq", "column_name", "column_type",
    "is_nullable", "column_default", "current_comment",
    "suggested_comment", "confidence", "tier", "evidence_source",
]
CATEGORY_ORDER = [
    "患者建档与就诊", "医嘱", "挂号预约", "检验(LIS)", "医技检查(RIS)", "手术麻醉",
    "电子病历与病案", "体检(PE)", "健康管理(HMC)", "药品与药房", "耗材物资与库存",
    "价表收费与项目目录", "医保", "输血", "公共码表与机构", "急诊与会诊", "互联网医院",
    "成本核算与绩效", "数据治理标准", "全量宽表(OLAP)", "医疗质量与不良事件",
]


def safe_filename(name):
    for ch in '\\/:*?"<>|':
        name = name.replace(ch, "_")
    return name


def load_legacy_notes(out_path):
    """旧底稿（旧结构）若存在，取列注释底表的人工新注释，按 (表名,列名) 保留。"""
    legacy = {}
    if not os.path.exists(out_path):
        return legacy
    try:
        wb = load_workbook(out_path, read_only=True, data_only=True)
        if "列注释工作底表" not in wb.sheetnames:
            return legacy
        ws = wb["列注释工作底表"]
        for row in ws.iter_rows(min_row=2, values_only=True):
            if row[1] and row[7]:
                legacy[(row[1], row[3])] = str(row[7])
    except Exception as e:
        print("旧底稿读取跳过：", e)
    return legacy


def add_category_sheet(wb, cat, rows):
    ws = wb.create_sheet()
    ws.title = cat[:31]
    ws.append(HEADER)
    for cell in ws[1]:
        cell.fill = HEAD_FILL
        cell.font = HEAD_FONT
        cell.alignment = Alignment(horizontal="center", vertical="center", wrap_text=True)
        cell.border = THIN
    for r in rows:
        ws.append(r)
        tier = r[11].strip() if len(r) > 11 else ""
        fill = TIER_FILL.get(tier)
        for cell in ws[ws.max_row]:
            cell.border = THIN
            cell.alignment = Alignment(horizontal="left", vertical="center")
            if fill:
                cell.fill = fill
    for i, w in enumerate(WIDTHS, 1):
        ws.column_dimensions[get_column_letter(i)].width = w
    ws.freeze_panes = "A2"
    ws.auto_filter.ref = f"A1:{get_column_letter(len(HEADER))}{ws.max_row}"
    return len(rows)


def main():
    os.makedirs(LOCAL_XLSX_DIR, exist_ok=True)
    out_path = os.path.join(LOCAL_XLSX_DIR, "ods_his注释补充工作底稿.xlsx")
    legacy = load_legacy_notes(out_path)

    wb = Workbook()

    # ---------- 说明 ----------
    ws0 = wb.active
    ws0.title = "说明"
    lines = [
        ("ods_his 注释补充工作底稿 · 使用说明", True),
        ("", False),
        ("1. 21 个分类 sheet 即人工工作基础，列结构与 data/sheets 真源 CSV 一致；表注释在各行 table_comment 列处理。", False),
        ("2. 人工只需要维护 4 个工作列：suggested_comment（建议注释）、confidence（置信度）、tier（绿/黄/红）、evidence_source（依据来源）。", False),
        ("3. 底色按 tier 自动染：绿 p>=0.90、黄 0.60<=p<0.90、红 p<0.60；改完用 xlsx_to_csv.py 写回 CSV 真源。", False),
        ("4. 工作列以 data/sheets CSV 为播种真源；CSV 为空时保留旧底稿人工注释。", False),
        ("5. 审核通过后用 gen_alter_sql.py 生成 DDL（仅 suggested_comment 非空且与 current_comment 不同的列），交 DBA 执行。", False),
        ("6. 只读账号不能执行 DDL；DDL 只改 COMMENT，类型/可空性自动原样回填，勿手工改类型列。", False),
        ("7. 注释规范：一句话说明业务含义；指针列写明指向哪张表；码表列写明代码列；不超过 100 字。", False),
        ("8. 缺口统计 sheet 给出各分类的表/列注释缺口与覆盖率。", False),
    ]
    for i, (text, bold) in enumerate(lines, 1):
        c = ws0.cell(i, 1, text)
        c.font = Font(bold=bold, size=12 if bold else 10.5)
    ws0.column_dimensions["A"].width = 110

    # ---------- 21 分类 sheet（数据来自真源 CSV） ----------
    total = 0
    cat_rows = {}
    for cat in CATEGORY_ORDER:
        path = os.path.join(SHEETS, safe_filename(cat) + ".csv")
        rows = []
        if os.path.exists(path):
            with open(path, encoding="utf-8-sig", newline="") as f:
                for r in csv.reader(f):
                    if r and r[0] == "category":
                        continue
                    # CSV 空工作列时，用旧底稿人工注释兜底
                    if len(r) >= 10 and not r[9].strip():
                        old = legacy.get((r[1], r[4]))
                        if old:
                            r[9] = old
                    rows.append(r)
        cat_rows[cat] = rows

    for cat in CATEGORY_ORDER:
        total += add_category_sheet(wb, cat, cat_rows[cat])

    # ---------- 缺口统计 ----------
    ws_gap = wb.create_sheet("缺口统计")
    h = ["业务分类", "表数", "列总数", "缺列注释数", "列注释覆盖率"]
    ws_gap.append(h)
    stat = {}
    for cat in CATEGORY_ORDER:
        n_tables = set()
        n_cols = 0
        miss = 0
        for r in cat_rows[cat]:
            n_tables.add(r[1])
            n_cols += 1
            if not r[8].strip():
                miss += 1
        cov = (n_cols - miss) / n_cols if n_cols else 1
        ws_gap.append([cat, len(n_tables), n_cols, miss, f"{cov*100:.1f}%"])
    for cell in ws_gap[1]:
        cell.fill = HEAD_FILL
        cell.font = HEAD_FONT
        cell.border = THIN
        cell.alignment = Alignment(horizontal="center", vertical="center")
    for i, w in enumerate([20, 8, 10, 12, 12], 1):
        ws_gap.column_dimensions[get_column_letter(i)].width = w
    ws_gap.freeze_panes = "A2"

    wb.save(out_path)
    print("written:", out_path, round(os.path.getsize(out_path) / 1024, 1), "KB")
    print("分类 sheet:", len(CATEGORY_ORDER), "| 数据行:", total)


if __name__ == "__main__":
    main()
