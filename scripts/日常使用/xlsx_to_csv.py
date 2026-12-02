# -*- coding: utf-8 -*-
"""
把 21 个分类 sheet 的工作簿按 sheet 拆回 data/sheets 下的分类 CSV（10 列真源）。

与 csv_to_xlsx.py 互为逆操作，但**丢弃第 11 列「抽样数据示例」**——那是导出时拼的
展示列，不属于 CSV 真源；拆回后 CSV 仍是 10 列。

用途：人工在 xlsx 里审查/修改「建议注释、置信度、依据来源」后，用本脚本把结果同步回
CSV 真源，避免 xlsx 与 CSV 两份数据打架。

用法（仓库根目录）：
    python scripts/日常使用/xlsx_to_csv.py [工作簿路径]
默认读仓库外 注释重做任务/rounds/ods_his注释补充工作底稿.xlsx。
"""
import csv
import os
import sys

from openpyxl import load_workbook

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SHEETS = os.path.join(ROOT, "data", "sheets")

LOCAL_XLSX_DIR = os.environ.get(
    "LOCAL_XLSX_DIR",
    os.path.join(os.path.dirname(ROOT), "数治_补充注释", "_本地工作底稿_不上传", "注释重做任务", "rounds"),
)
DEFAULT_XLSX = os.path.join(LOCAL_XLSX_DIR, "ods_his注释补充工作底稿.xlsx")

# CSV 真源固定 10 列；xlsx 的第 11 列抽样数据示例在拆回时丢弃
HEADER = ["表名", "表注释", "列序", "类型", "列名", "现有注释", "建议注释",
          "空值占比", "置信度", "依据来源"]
SKIP_SHEETS = {"说明", "缺口统计", "轮次进度"}


def safe_filename(name):
    for ch in '\\/:*?"<>|':
        name = name.replace(ch, "_")
    return name


def main():
    src = sys.argv[1] if len(sys.argv) > 1 else DEFAULT_XLSX
    if not os.path.exists(src):
        raise FileNotFoundError(f"找不到工作簿：{src}")
    os.makedirs(SHEETS, exist_ok=True)

    wb = load_workbook(src, data_only=True, read_only=True)
    total = 0
    for ws in wb.worksheets:
        if ws.title in SKIP_SHEETS:
            continue
        rows = ws.iter_rows(values_only=True)
        try:
            header = [str(h).strip() if h is not None else "" for h in next(rows)]
        except StopIteration:
            continue
        missing = [c for c in HEADER if c not in header]
        if missing:
            print(f"[warn] {ws.title} 缺列 {missing}，跳过")
            continue
        idx = {c: header.index(c) for c in HEADER}

        out = os.path.join(SHEETS, safe_filename(ws.title) + ".csv")
        n = 0
        with open(out, "w", encoding="utf-8-sig", newline="") as f:
            w = csv.writer(f)
            w.writerow(HEADER)
            for r in rows:
                if r is None or all(v is None or str(v).strip() == "" for v in r):
                    continue
                vals = []
                for c in HEADER:
                    v = r[idx[c]]
                    if v is None:
                        vals.append("")
                    elif isinstance(v, float):
                        vals.append(repr(v))
                    else:
                        vals.append(str(v))
                w.writerow(vals)
                n += 1
        total += n
        print(f"{ws.title}: {n} 字段 -> {os.path.relpath(out, ROOT)}")
    print("拆回 CSV 字段总数：", total)


if __name__ == "__main__":
    main()
