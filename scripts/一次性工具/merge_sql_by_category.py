# -*- coding: utf-8 -*-
"""
把 sql/注释DDL/ 下散装的注释 SQL（全表注释汇总、2.1.1、单表文件）按看板 21 个业务分类
归位为 NN_分类名.sql 系列文件，作为后续增量追加的载体。只做位置整理，不新写、不改写任何
COMMENT 内容；同一表同一列在多个源文件出现时，按「语义注释优先于纯括号尾注，否则保留先出现者」
去重（冲突清单打印在控制台）。同一表的多个源 ALTER 块各自保留为独立 ALTER 语句，
列名、类型、注释内容逐字保留，行内分隔符由脚本按块重建。

原散装文件归档到 sql/注释DDL/_合并前原稿/，不删除。

分类顺序与 dashboard/build_html.py 的 CATEGORIES 完全一致（不含「其它」）。
命名与内容遵循 docs/03_SQL编写标准.md。

用法（仓库根目录）：
    python scripts/merge_sql_by_category.py
"""
import csv
import os
import re
import shutil

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DDL = os.path.join(ROOT, "sql", "注释DDL")
META = os.path.join(ROOT, "data", "metadata")
LEGACY = os.path.join(DDL, "_合并前原稿")

CATEGORIES = [
    "患者建档与就诊", "医嘱", "挂号预约", "检验(LIS)", "医技检查(RIS)", "手术麻醉",
    "电子病历与病案", "体检(PE)", "健康管理(HMC)", "药品与药房", "耗材物资与库存",
    "价表收费与项目目录", "医保", "输血", "公共码表与机构", "急诊与会诊", "互联网医院",
    "成本核算与绩效", "数据治理标准", "全量宽表(OLAP)", "医疗质量与不良事件",
]

TRAILER_RE = re.compile(r"^\(\s*(ALL NULL|Almost Null)\s*\)$", re.IGNORECASE)
# 提取 (列名, 类型, 注释)，行尾自带 , 或 ; 一并匹配
MODIFY_RE = re.compile(
    r"^\s*MODIFY COLUMN\s+(\w+)\s+(.+?)\s+COMMENT\s+'((?:[^']|'')*)'\s*[,;]?\s*$",
    re.IGNORECASE,
)


def load_table_categories():
    mapping = {}
    with open(os.path.join(META, "ods_his_tables_classified.csv"), encoding="utf-8-sig", newline="") as f:
        for r in csv.DictReader(f):
            mapping[r["table_name"]] = r["category"]
    return mapping


def is_trailer(comment):
    return bool(TRAILER_RE.match(comment.strip()))


def parse_source(path):
    """返回 {table: [block, ...]}，block 为 [(col, type, comment), ...]。"""
    tables = {}
    cur = None
    for line in open(path, encoding="utf-8"):
        m = re.match(r"\s*ALTER TABLE (\S+)", line)
        if m:
            cur = m.group(1)
            tables.setdefault(cur, []).append([])
            continue
        if cur is None:
            continue
        mm = MODIFY_RE.match(line)
        if mm:
            tables[cur][-1].append((mm.group(1), mm.group(2).strip(), mm.group(3)))
    return tables


def emit_block(table, block):
    """按块重建 ALTER 语句：列内容逐字保留，行尾分隔符按块位置重建。"""
    lines = [f"ALTER TABLE {table}"]
    for i, (col, typ, comment) in enumerate(block):
        sep = "," if i < len(block) - 1 else ";"
        lines.append(f"  MODIFY COLUMN {col} {typ} COMMENT '{comment}'{sep}")
    return lines


def main():
    os.makedirs(LEGACY, exist_ok=True)

    tbl_cat = load_table_categories()
    merged = {}      # table -> [block, ...]
    col_owner = {}   # table -> {col: (block_idx)}
    sources = {}     # table -> set(file)
    conflicts = []   # [(table, col, old, new, why)]

    src_files = sorted(f for f in os.listdir(DDL)
                       if f.endswith(".sql") and not re.match(r"^\d{2}_", f))
    for fn in src_files:
        tables = parse_source(os.path.join(DDL, fn))
        for t, blocks in tables.items():
            merged.setdefault(t, [])
            col_owner.setdefault(t, {})
            sources.setdefault(t, set()).add(fn)
            for block in blocks:
                new_block = []
                for col, typ, comment in block:
                    holder = col_owner[t].get(col)
                    if holder is not None:
                        old_block = merged[t][holder[0]]
                        old_item = next(x for x in old_block if x[0] == col)
                        old_trailer = is_trailer(old_item[2])
                        new_trailer = is_trailer(comment)
                        if old_trailer and not new_trailer:
                            conflicts.append((t, col, old_item, (col, typ, comment), "保留语义注释（旧为纯尾注）"))
                            old_block.remove(old_item)
                            new_block.append((col, typ, comment))
                        elif not old_trailer and new_trailer:
                            conflicts.append((t, col, old_item, (col, typ, comment), "保留语义注释（新为纯尾注）"))
                        else:
                            conflicts.append((t, col, old_item, (col, typ, comment), "保留先出现者（同等类型）"))
                    else:
                        new_block.append((col, typ, comment))
                if new_block:
                    merged[t].append(new_block)
                    idx = len(merged[t]) - 1
                    for col, _, _ in new_block:
                        col_owner[t][col] = (idx,)

    # 按分类聚合
    by_cat = {c: [] for c in CATEGORIES}
    missing = []
    for t in sorted(merged, key=lambda x: (tbl_cat.get(x, "~"), x)):
        cat = tbl_cat.get(t)
        if cat not in by_cat:
            missing.append(t)
            continue
        by_cat[cat].append(t)

    # 写 21 个分类文件
    total_stmts = 0
    for idx, cat in enumerate(CATEGORIES, start=1):
        tables = by_cat[cat]
        n_stmts = sum(len(b) for t in tables for b in merged[t])
        total_stmts += n_stmts
        src_set = sorted({f for t in tables for f in sources.get(t, [])})
        lines = [
            "-- ============================================================",
            f"-- {cat} · 注释 DDL",
            "-- 说明：本文件是该分类下注释 DDL 的归位载体，后续增量按",
            "--       docs/03_SQL编写标准.md 追加到本文件。",
            f"-- 包含表（{len(tables)}）：{'、'.join(tables) if tables else '暂无，等待增量补充'}",
            f"-- 列注释语句：{n_stmts} 条",
            "-- 归并来源：" + ("、".join(src_set) if src_set else "无"),
            "-- ============================================================",
            "",
        ]
        for t in tables:
            for bi, block in enumerate(merged[t]):
                src_here = sorted(sources.get(t, []))
                lines.append(f"-- ---------- {t} ----------")
                lines.append(f"-- 来源：{'、'.join(src_here)}；本段语句 {len(block)} 条")
                lines.extend(emit_block(t, block))
                lines.append("")
        out = os.path.join(DDL, f"{idx:02d}_{cat}.sql")
        with open(out, "w", encoding="utf-8", newline="\n") as f:
            f.write("\n".join(lines).rstrip("\n") + "\n")
        print(f"{idx:02d}_{cat}.sql  {len(tables)} 表 / {n_stmts} 语句")

    # 归档原文件
    for fn in src_files:
        shutil.move(os.path.join(DDL, fn), os.path.join(LEGACY, fn))
        print(f"归档：{fn} -> _合并前原稿/")

    print("\n列注释语句总数（去重后）：", total_stmts)
    if missing:
        print("警告：分类缺失的表：", missing)
    if conflicts:
        print("\n去重冲突（共", len(conflicts), "条）：")
        for t, c, old, new, why in conflicts:
            print(f"  [{t}.{c}] {why}\n    旧: {old}\n    新: {new}")


if __name__ == "__main__":
    main()
