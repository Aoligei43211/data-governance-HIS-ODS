# -*- coding: utf-8 -*-
"""
读取 data/sheets 下的分类 CSV（10 列真源），导出染色工作簿（11 列）。

- 第 11 列「抽样数据示例」：把 注释重做任务/rounds/R*_samples.json 按 表名.列名 拼进来，
  换行分隔；导出时拼接，不写回 CSV。
- 空值占比：CSV 存 0–1 小数，xlsx 里按百分比格式显示。
- 置信度：0–1，四位小数；染色口径左闭右开，先 round 4 位再判边界：
  绿 p≥0.90、黄 0.60≤p<0.90、红 p<0.60；无置信度不染色。
- CSV 是真源，本 xlsx 只是染色派生物。

用法（仓库根目录）：
    python scripts/csv_to_xlsx.py [输出xlsx路径]
"""
import csv
import glob
import json
import os
import sys

from openpyxl import Workbook
from openpyxl.styles import Alignment, Border, Font, PatternFill, Side
from openpyxl.utils import get_column_letter

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SHEETS = os.path.join(ROOT, "data", "sheets")

# 频繁改动的 xlsx 不进仓库，统一放仓库外目录（可用环境变量 LOCAL_XLSX_DIR 覆盖）
LOCAL_XLSX_DIR = os.environ.get(
    "LOCAL_XLSX_DIR",
    os.path.join(os.path.dirname(ROOT), "数治_补充注释", "_本地工作底稿_不上传", "注释重做任务"),
)
# 分轮抽样结果（仓库外），用于拼第 11 列
SAMPLES_DIR = os.environ.get(
    "SAMPLES_DIR",
    os.path.join(os.path.dirname(ROOT), "数治_补充注释", "_本地工作底稿_不上传", "注释重做任务", "rounds"),
)

CATEGORY_ORDER = [
    "患者建档与就诊", "医嘱", "挂号预约", "检验(LIS)", "医技检查(RIS)", "手术麻醉",
    "电子病历与病案", "体检(PE)", "健康管理(HMC)", "药品与药房", "耗材物资与库存",
    "价表收费与项目目录", "医保", "输血", "公共码表与机构", "急诊与会诊", "互联网医院",
    "成本核算与绩效", "数据治理标准", "全量宽表(OLAP)", "医疗质量与不良事件",
]

HEADER = ["表名", "表注释", "列序", "类型", "列名", "现有注释", "建议注释",
          "空值占比", "置信度", "依据来源", "抽样数据示例"]
WIDTHS = [30, 24, 6, 18, 26, 28, 30, 10, 10, 40, 30]

HEAD_FILL = PatternFill("solid", fgColor="0F766E")
HEAD_FONT = Font(color="FFFFFF", bold=True, size=10.5)
TIER_FILL = {
    "绿": PatternFill("solid", fgColor="C6EFCE"),
    "黄": PatternFill("solid", fgColor="FFEB9C"),
    "红": PatternFill("solid", fgColor="FFC7CE"),
}
THIN = Border(*[Side(style="thin", color="D9E0E8")] * 4)


def safe_filename(name):
    for ch in '\\/:*?"<>|':
        name = name.replace(ch, "_")
    return name


def sheet_title(cat):
    """Excel sheet 名最长 31 字符；分类名均合法，超长时截断兜底。"""
    return cat[:31]


def load_samples(pattern_dir):
    """合并 R*_samples.json → {表名.列名: "值1\\n值2..."}。全空字段留空。"""
    out = {}
    if not pattern_dir or not os.path.isdir(pattern_dir):
        return out
    for path in sorted(glob.glob(os.path.join(pattern_dir, "R*_samples.json"))):
        try:
            data = json.load(open(path, encoding="utf-8"))
        except (OSError, ValueError):
            continue
        for key, val in data.items():
            if not isinstance(val, dict) or val.get("all_null"):
                continue
            values = [str(v) for v in (val.get("values") or [])]
            if values:
                out[key] = "\n".join(values)
    return out


def tier_of(conf):
    """置信度 → 三档（绿/黄/红）；空/非数值返回 None（不染色）。"""
    if conf is None:
        return None
    try:
        p = round(float(conf), 4)
    except (TypeError, ValueError):
        return None
    if p >= 0.90:
        return "绿"
    if p >= 0.60:
        return "黄"
    return "红"


def as_float(text):
    text = (text or "").strip()
    if not text:
        return None
    try:
        return float(text)
    except ValueError:
        return None


def as_int(text):
    text = (text or "").strip()
    try:
        return int(float(text))
    except ValueError:
        return text or None


def add_sheet(wb, cat, samples, first=False):
    path = os.path.join(SHEETS, safe_filename(cat) + ".csv")
    with open(path, encoding="utf-8-sig", newline="") as f:
        reader = csv.DictReader(f)
        rows = list(reader)
    if not rows:
        return 0

    ws = wb.active if (first and wb.active is not None) else wb.create_sheet()
    ws.title = sheet_title(cat)
    ws.append(HEADER)
    for cell in ws[1]:
        cell.fill = HEAD_FILL
        cell.font = HEAD_FONT
        cell.alignment = Alignment(horizontal="center", vertical="center", wrap_text=True)
        cell.border = THIN
    ws.row_dimensions[1].height = 22

    for r in rows:
        key = f"{r['表名']}.{r['列名']}"
        ws.append([
            r["表名"], r.get("表注释") or None, as_int(r.get("列序")), r.get("类型"),
            r["列名"], r.get("现有注释") or None, r.get("建议注释") or None,
            as_float(r.get("空值占比")), as_float(r.get("置信度")),
            r.get("依据来源") or None, samples.get(key) or None,
        ])
        row_idx = ws.max_row
        fill = TIER_FILL.get(tier_of(r.get("置信度")))
        for cell in ws[row_idx]:
            cell.border = THIN
            cell.font = Font(size=9.5)
            cell.alignment = Alignment(vertical="top")
            if fill:
                cell.fill = fill
        ws.cell(row_idx, 3).alignment = Alignment(horizontal="center", vertical="top")
        ws.cell(row_idx, 8).number_format = "0.00%"
        ws.cell(row_idx, 8).alignment = Alignment(horizontal="center", vertical="top")
        ws.cell(row_idx, 9).number_format = "0.0000"
        ws.cell(row_idx, 9).alignment = Alignment(horizontal="center", vertical="top")
        ws.cell(row_idx, 10).alignment = Alignment(vertical="top", wrap_text=True)
        ws.cell(row_idx, 11).alignment = Alignment(vertical="top", wrap_text=True)

    for i, w in enumerate(WIDTHS, 1):
        ws.column_dimensions[get_column_letter(i)].width = w
    ws.freeze_panes = "A2"
    ws.auto_filter.ref = f"A1:K{ws.max_row}"
    return len(rows)


def main():
    os.makedirs(LOCAL_XLSX_DIR, exist_ok=True)
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(LOCAL_XLSX_DIR, "ods_his注释补充工作底稿.xlsx")
    samples = load_samples(SAMPLES_DIR)

    wb = Workbook()
    wb.remove(wb.active)
    total = 0
    used = 0
    for cat in CATEGORY_ORDER:
        path = os.path.join(SHEETS, safe_filename(cat) + ".csv")
        if not os.path.exists(path):
            continue
        n = add_sheet(wb, cat, samples, first=(used == 0))
        if n:
            used += 1
            total += n
            print(f"  {cat}: {n} 行")

    wb.save(out)
    print("written:", out)
    print("sheets:", len(wb.sheetnames), "data rows:", total, "samples:", len(samples))


if __name__ == "__main__":
    main()
