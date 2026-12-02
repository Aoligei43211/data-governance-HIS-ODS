# -*- coding: utf-8 -*-
"""
按看板 21 个业务分类，把元数据拆成 data/sheets 下的分类 CSV（10 列标准结构）。
每个分类 CSV 只含**本轮要做**的字段，已做过的工作整表剔除；CSV 是真源，xlsx 只是染色派生物。

标准列（与用户锁定的一致）：
    表名 表注释 列序 类型 列名 现有注释 建议注释 空值占比 置信度 依据来源
剔除口径：已做工作表注释建议.xlsx 覆盖的 26 张 ods_his 表不进 CSV，
范围以 数治_补充注释/已做工作表注释/剩余表清单.json 为准（497 表 / 10,162 字段）。
其中「空值占比」来自连库聚合结果（calc_null_rate.py 产出 json），
置信度/依据来源是治理工作列，重跑时按 (表名, 列名) 保留已有结果，不覆盖。

用法（仓库根目录）：
    python scripts/build_sheet_csvs.py
"""
import csv
import json
import os

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
META = os.path.join(ROOT, "data", "metadata")
SHEETS = os.path.join(ROOT, "data", "sheets")

# 工作区目录（数治_补充注释）：空值结果、本轮范围清单都在仓库外
LOCAL_DIR = os.path.join(os.path.dirname(ROOT), "数治_补充注释")
# 空值占比结果文件（由 calc_null_rate.py 连库产出，仓库外）；兼容新旧两个位置
_NR_CANDIDATES = [
    os.path.join(LOCAL_DIR, "_本地工作底稿_不上传", "data", "null_rate_results.json"),
    os.path.join(LOCAL_DIR, "_本地工作底稿_不上传", "null_rate_results.json"),
]
NULL_RATE_JSON = os.environ.get(
    "NULL_RATE_JSON",
    next((p for p in _NR_CANDIDATES if os.path.exists(p)), _NR_CANDIDATES[0]),
)
# 本轮范围清单：只做这些表，不在清单里的（已做过的）整表剔除
SCOPE_JSON = os.environ.get(
    "SCOPE_JSON",
    os.path.join(LOCAL_DIR, "已做工作表注释", "剩余表清单.json"),
)

# 与看板一致的分类顺序（不含“其它”）
CATEGORY_ORDER = [
    "患者建档与就诊", "医嘱", "挂号预约", "检验(LIS)", "医技检查(RIS)", "手术麻醉",
    "电子病历与病案", "体检(PE)", "健康管理(HMC)", "药品与药房", "耗材物资与库存",
    "价表收费与项目目录", "医保", "输血", "公共码表与机构", "急诊与会诊", "互联网医院",
    "成本核算与绩效", "数据治理标准", "全量宽表(OLAP)", "医疗质量与不良事件",
]

# 真源 CSV 标准列（用户锁定顺序）：前 7 列来自元数据，空值占比来自连库，后 2 列为治理工作列
HEADER = [
    "表名", "表注释", "列序", "类型", "列名", "现有注释", "建议注释",
    "空值占比", "置信度", "依据来源",
]
WORK_COLS = ["建议注释", "置信度", "依据来源"]


def safe_filename(name):
    """分类名 → 安全文件名（保留中文与括号，替换文件系统不允许的字符）。"""
    for ch in '\\/:*?"<>|':
        name = name.replace(ch, "_")
    return name


def load_null_rate(path):
    """读空值占比结果，返回 {表名\x00列名: null_rate}。文件不存在时返回空 dict。"""
    if not os.path.exists(path):
        print(f"警告：找不到空值占比文件 {path}，空值占比列留空。")
        return {}
    with open(path, encoding="utf-8") as f:
        raw = json.load(f)
    out = {}
    for k, v in raw.items():
        tbl, col = k.split("\x00")
        out[(tbl, col)] = v.get("null_rate")
    return out


def load_existing_work(path):
    """读已有分类 CSV，返回 (表名, 列名) → 工作列内容。
    兼容旧英文表头（无「表名」键时视为旧结构，工作列不保留，重建为空）。
    """
    kept = {}
    if not os.path.exists(path):
        return kept
    with open(path, encoding="utf-8-sig", newline="") as f:
        reader = csv.DictReader(f)
        if not reader.fieldnames or "表名" not in reader.fieldnames:
            # 旧版英文表头：无中文工作列，直接返回空
            return kept
        for row in reader:
            key = (row["表名"], row["列名"])
            kept[key] = {c: row.get(c, "") for c in WORK_COLS}
    return kept


def load_scope(path):
    """读本轮范围清单（表名列表）。文件不存在时返回 None，表示不剔除（全库）。"""
    if not os.path.exists(path):
        print(f"警告：找不到范围清单 {path}，本次不剔除已做表（全库重建）。")
        return None
    with open(path, encoding="utf-8") as f:
        scope = set(json.load(f))
    print(f"范围清单：{len(scope)} 张表")
    return scope


def main():
    os.makedirs(SHEETS, exist_ok=True)
    null_rate = load_null_rate(NULL_RATE_JSON)
    scope = load_scope(SCOPE_JSON)

    # 表级分类与表注释
    table_info = {}
    with open(os.path.join(META, "ods_his_tables_classified.csv"), encoding="utf-8-sig", newline="") as f:
        for r in csv.DictReader(f):
            table_info[r["table_name"]] = r

    # 列清单，按表分组
    columns = {}
    with open(os.path.join(META, "ods_his_columns.tsv"), encoding="utf-8-sig", newline="") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            columns.setdefault(r["table_name"], []).append(r)

    # 分类 → 行（只收本轮范围清单里的表）
    by_cat = {c: [] for c in CATEGORY_ORDER}
    extra = set()
    skipped_tables, skipped_fields = 0, 0
    for tname, info in table_info.items():
        if scope is not None and tname not in scope:
            skipped_tables += 1
            skipped_fields += len(columns.get(tname, []))
            continue
        cat = info["category"]
        if cat not in by_cat:
            extra.add(cat)
            by_cat.setdefault(cat, [])
        tcomment = info.get("table_comment", "")
        for col in columns.get(tname, []):
            cname = col["column_name"]
            by_cat[cat].append({
                "表名": tname,
                "表注释": tcomment,
                "列序": col["seq"],
                "类型": col["column_type"],
                "列名": cname,
                "现有注释": col["column_comment"],
                "空值占比": null_rate.get((tname, cname), ""),
            })

    total_rows = 0
    missing_null = 0
    for cat in CATEGORY_ORDER:
        rows = by_cat.get(cat, [])
        path = os.path.join(SHEETS, safe_filename(cat) + ".csv")
        kept = load_existing_work(path)
        with open(path, "w", encoding="utf-8-sig", newline="") as f:
            w = csv.DictWriter(f, fieldnames=HEADER)
            w.writeheader()
            for r in rows:
                key = (r["表名"], r["列名"])
                r.update(kept.get(key, {c: "" for c in WORK_COLS}))
                if r["空值占比"] in ("", None):
                    missing_null += 1
                w.writerow(r)
        total_rows += len(rows)
        print(f"{cat}: {len(rows)} 字段 -> {os.path.relpath(path, ROOT)}")

    if extra:
        print("警告：出现未在标准顺序中的分类：", extra)
    if scope is not None:
        print(f"已剔除（已做过）：{skipped_tables} 表 / {skipped_fields} 字段")
    print(f"分类 CSV 字段总数：{total_rows}")
    if missing_null:
        print(f"警告：{missing_null} 个字段空值占比为空，请跑 calc_null_rate.py 刷新")


if __name__ == "__main__":
    main()
