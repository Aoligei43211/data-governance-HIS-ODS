# -*- coding: utf-8 -*-
"""
校验 sql/注释DDL/ 下 21 个分类 SQL 与 _合并前原稿/ 源文件的内容一致性：
  1. 每个源 (表, 列) 的每个注释变体都必须存在于归位文件，或被语义版替代（被丢弃的只能是纯括号尾注）；
  2. 归位文件里的每个 (表, 列, 类型, 注释) 都必须能在源文件中找到出处；
  3. 每个归位文件中的表都必须属于该分类（与 data/metadata 分类一致）；
  4. 21 个文件命名序号、分类名与 dashboard/build_html.py 的 CATEGORIES 顺序一致。

用法（仓库根目录）：python scripts/verify_sql_split.py
"""
import csv
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DDL = os.path.join(ROOT, "sql", "注释DDL")
LEGACY = os.path.join(DDL, "_合并前原稿")
META = os.path.join(ROOT, "data", "metadata")

CATEGORIES = [
    "患者建档与就诊", "医嘱", "挂号预约", "检验(LIS)", "医技检查(RIS)", "手术麻醉",
    "电子病历与病案", "体检(PE)", "健康管理(HMC)", "药品与药房", "耗材物资与库存",
    "价表收费与项目目录", "医保", "输血", "公共码表与机构", "急诊与会诊", "互联网医院",
    "成本核算与绩效", "数据治理标准", "全量宽表(OLAP)", "医疗质量与不良事件",
]

MODIFY_RE = re.compile(
    r"^\s*MODIFY COLUMN\s+(\w+)\s+(.+?)\s+COMMENT\s+'((?:[^']|'')*)'\s*[,;]?\s*$",
    re.IGNORECASE,
)
TRAILER_RE = re.compile(r"^\(\s*(ALL NULL|Almost Null)\s*\)$", re.IGNORECASE)


def parse(path):
    """返回 {table: {(col, type, comment)}}。"""
    out = {}
    cur = None
    for line in open(path, encoding="utf-8"):
        m = re.match(r"\s*ALTER TABLE (\S+)", line)
        if m:
            cur = m.group(1)
            out.setdefault(cur, set())
            continue
        if cur is None:
            continue
        mm = MODIFY_RE.match(line)
        if mm:
            out[cur].add((mm.group(1), mm.group(2).strip(), mm.group(3)))
    return out


def main():
    # 源文件汇总
    src = {}
    src_files = sorted(f for f in os.listdir(LEGACY) if f.endswith(".sql"))
    for fn in src_files:
        for t, items in parse(os.path.join(LEGACY, fn)).items():
            src.setdefault(t, set()).update(items)

    # 归位文件汇总
    out_files = sorted(f for f in os.listdir(DDL) if re.match(r"^\d{2}_", f))
    assert len(out_files) == 21, f"应有21个归位文件，实际 {len(out_files)}"
    for i, cat in enumerate(CATEGORIES, start=1):
        expect = f"{i:02d}_{cat}.sql"
        assert expect in out_files, f"缺少或命名不符：{expect}"

    dst = {}
    for fn in out_files:
        for t, items in parse(os.path.join(DDL, fn)).items():
            dst.setdefault(t, set()).update(items)

    print("源文件数:", len(src_files), "| 归位文件数:", len(out_files))
    print("源 (表,列) 数:", sum(len({x[0] for x in v}) for v in src.values()),
          "| 归位 (表,列) 数:", sum(len({x[0] for x in v}) for v in dst.values()))
    print("源三元组数:", sum(len(v) for v in src.values()),
          "| 归位三元组数:", sum(len(v) for v in dst.values()))

    # 1) 源每个变体在归位中可寻或为被语义替代的纯尾注
    problems = []
    for t, items in src.items():
        if t not in dst:
            problems.append(f"[{t}] 整表缺失")
            continue
        dst_items = dst[t]
        for col, typ, comment in items:
            match = [x for x in dst_items if x[0] == col]
            if not match:
                problems.append(f"[{t}.{col}] 源 '{comment}' 完全缺失")
                continue
            m = match[0]
            if m[1] != typ:
                problems.append(f"[{t}.{col}] 类型不一致 源={typ} 归位={m[1]}")
            if m[2] != comment:
                # 允许被语义版替代，但替代者必须出现在源的该列变体中
                if not (TRAILER_RE.match(comment.strip()) and comment.strip() != m[2]
                        and m[2] in {x[2] for x in items if x[0] == col}):
                    problems.append(f"[{t}.{col}] 注释不一致 源='{comment}' 归位='{m[2]}'")

    # 2) 归位每个三元组必须来自源
    for t, items in dst.items():
        if t not in src:
            problems.append(f"[{t}] 归位中出现源没有的表")
            continue
        for col, typ, comment in items:
            variants = {(c, tt, cc) for c, tt, cc in src[t] if c == col}
            if (col, typ, comment) not in variants:
                problems.append(f"[{t}.{col}] 归位 '{comment}' 在源中无出处")

    # 3) 分类对应
    tbl_cat = {}
    with open(os.path.join(META, "ods_his_tables_classified.csv"), encoding="utf-8-sig", newline="") as f:
        for r in csv.DictReader(f):
            tbl_cat[r["table_name"]] = r["category"]
    for i, fn in enumerate(out_files, start=1):
        cat = CATEGORIES[i - 1]
        for t in parse(os.path.join(DDL, fn)):
            if tbl_cat.get(t) != cat:
                problems.append(f"[{fn}] 表 {t} 分类为 '{tbl_cat.get(t)}'，与文件分类 '{cat}' 不符")

    if problems:
        print("\n发现问题（", len(problems), "条）：")
        for p in problems:
            print("  ", p)
        sys.exit(1)
    print("\n全部校验通过：内容无丢失、无凭空生成、分类对应一致、命名序号正确。")


if __name__ == "__main__":
    main()
