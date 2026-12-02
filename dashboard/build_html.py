# -*- coding: utf-8 -*-
"""读取元数据快照 + 已写注释 SQL，注入 template.html 生成最终看板 HTML。

口径：
- 「已写 SQL」= `sql/注释DDL/*.sql` 里真实存在的 `MODIFY COLUMN ... COMMENT` 语句，
  不是数据库里的现有注释（DDL 尚未由 DBA 执行），也不是工作底稿 CSV 的判读结论。
- 元数据快照的 `column_comment` / `table_comment` 作为「库里现有」参考列一并展示。
"""
import csv, json, os, re, datetime

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, "data", "metadata")
SQLDIR = os.path.join(ROOT, "sql", "注释DDL")
DASH = os.path.join(ROOT, "dashboard")

CATEGORIES = [
    ("患者建档与就诊", "患者主索引、建档、人口学、就诊记录、床位、转科转床", "pa_ / pac_ / rq_"),
    ("医嘱", "医嘱主表/子表/执行/状态、医嘱类型与个人医嘱套", "oe_ / oec_ / arc 相关"),
    ("挂号预约", "号源、预约、挂号登记、队列与排队叫号", "rb_ / rbc_ / dhc_queue 等"),
    ("检验(LIS)", "检测项目、标本、抗生素、报告结果、危急值、微生物流程", "bt_ / rp_ / mc_"),
    ("医技检查(RIS)", "检查申请单、检查部位、执行状态与检查排队", "ens_ / dhc_app* / dhcexa*"),
    ("手术麻醉", "手术申请/安排、麻醉排班与方法、手术室、切口与身体部位", "orc_ / oper* / ana*"),
    ("电子病历与病案", "电子病历、诊断、病案首页、病历模板、实例数据打散", "emr* / mr_ / mrc_ / vol*"),
    ("体检(PE)", "个人/团体/职业健康体检：预约、套餐、流程、总检与报告", "dhc_pe_*（86 张）"),
    ("健康管理(HMC)", "健康档案、问卷、评估、健康提示", "dhc_hm_* / dhchmc*"),
    ("药品与药房", "药学项、剂型、频次、用药途径、发药退药、药品统计", "ph_ / phc_ / phain_ / dhc_ph*"),
    ("耗材物资与库存", "采购订单、入库、批次库存、盘点、调价、供应商、生产商", "in_ / inc_ / dhc_in* / dhc_stk*"),
    ("价表收费与项目目录", "价表项目、病人账单、收据、发票、收费打印、预交金", "ar_ / arc_ / tar* / dhc_patbill*"),
    ("医保", "医保就诊、结算、三大目录对照与字典", "insu_"),
    ("输血", "输血申请、取血、血袋包装", "bd_"),
    ("公共码表与机构", "公共码表、行政区划、科室、员工、用户、节假日配置", "ct_ / ss_ / careprovider"),
    ("急诊与会诊", "急诊分诊分级、急诊会诊与会诊字典", "dhc_em* / dhc_empat*"),
    ("互联网医院", "互联网病人基本信息、线上码表分组配置", "dhc_wl* / dhcwl*"),
    ("成本核算与绩效", "工作量统计、量本利、权责发生核算", "hrp_ / lbl_ / qzfs_"),
    ("数据治理标准", "数据标准、标准目录、标准码表与映射（治理基准表）", "data_governance_"),
    ("全量宽表(OLAP)", "full_ 前缀的全量快照与分析宽表", "full_"),
    ("医疗质量与不良事件", "不良事件/不良反应报告", "dhc_advmaster"),
    ("其它", "暂无明确业务归属，待人工确认", "—"),
]

COL_RE = re.compile(r"MODIFY\s+COLUMN\s+`?([A-Za-z0-9_]+)`?", re.I)
CMT_RE = re.compile(r"COMMENT\s+(['\"])(.*?)\1\s*(?:,|;|$)", re.S | re.I)
TAB_CMT_RE = re.compile(
    r"(?im)^ALTER\s+TABLE\s+`?([A-Za-z0-9_]+)`?\s+MODIFY\s+COMMENT\s+(['\"])(.*?)\2\s*;", )
TABLE_COMMENT_FILE = "表注释补充.sql"


def safe_int(v, default=0):
    """数值安全解析：None/空/非数字回退默认值，避免单行脏数据炸掉整个看板构建。"""
    try:
        return int(float(v))
    except (TypeError, ValueError):
        return default


def unescape(s):
    return s.replace("\\'", "'").replace('\\"', '"').replace("\\\\", "\\")


def parse_sql_comments():
    """解析 sql/注释DDL/*.sql，返回 (列注释索引, 统计)。

    索引：{(表名, 列名): 注释文本}；同一列多次出现时以后出现的为准。
    语句切分按 `ALTER TABLE` → `MODIFY COLUMN` 两段，避免类型里的逗号（decimal(18, 4)）
    和注释里的逗号把语句截断。
    表级注释文件（表注释补充.sql）只做 MODIFY COLUMN 扫描时的跳过，单独解析。
    """
    idx, files = {}, []
    latest = None
    for fn in sorted(os.listdir(SQLDIR)):
        if not fn.lower().endswith(".sql"):
            continue
        if fn == TABLE_COMMENT_FILE:
            tm = os.path.getmtime(os.path.join(SQLDIR, fn))
            latest = tm if latest is None else max(latest, tm)
            continue
        path = os.path.join(SQLDIR, fn)
        txt = open(path, encoding="utf-8").read()
        mtime = os.path.getmtime(path)
        latest = mtime if latest is None else max(latest, mtime)
        files.append({"file": fn, "statements": len(COL_RE.findall(txt))})
        # 逐条 ALTER TABLE 扫描：块内再按 MODIFY COLUMN 切段，取段内 COMMENT
        pos = 0
        while True:
            am = re.search(r"(?i)ALTER\s+TABLE\s+`?([A-Za-z0-9_]+)`?", txt[pos:])
            if not am:
                break
            tn = am.group(1)
            start = pos + am.end()
            nxt = re.search(r"(?i)ALTER\s+TABLE\s+", txt[start:])
            end = start + (nxt.start() if nxt else len(txt) - start)
            body = txt[start:end]
            for cm in COL_RE.finditer(body):
                col = cm.group(1)
                tail = body[cm.end():]
                nxtcm = COL_RE.search(tail)
                seg = tail[:nxtcm.start()] if nxtcm else tail
                qm = CMT_RE.search(seg)
                if qm:
                    idx[(tn, col)] = unescape(qm.group(2))
            pos = end
    biz = sum(1 for v in idx.values() if v.strip() and v.strip().upper() != "(ALL NULL)")
    allnull = sum(1 for v in idx.values() if v.strip().upper() == "(ALL NULL)")
    return idx, {
        "files": len(files),
        "file_detail": files,
        "statements": len(idx),
        "biz": biz,
        "allnull": allnull,
        "tables": len({k[0] for k in idx}),
        "latest_mtime": datetime.datetime.fromtimestamp(latest).strftime("%Y-%m-%d %H:%M") if latest else "",
    }


def parse_sql_table_comments():
    """解析表注释补充.sql 的 ALTER TABLE … MODIFY COMMENT 语句，返回 {表名: 注释}。"""
    path = os.path.join(SQLDIR, TABLE_COMMENT_FILE)
    if not os.path.exists(path):
        return {}
    txt = open(path, encoding="utf-8").read()
    return {m.group(1): unescape(m.group(3)) for m in TAB_CMT_RE.finditer(txt)}


def main():
    tables = json.load(open(os.path.join(DATA, "tables.json"), encoding="utf-8"))
    meta_tsv = os.path.join(DATA, "ods_his_columns.tsv")
    cols = {}
    for c in csv.DictReader(open(meta_tsv, encoding="utf-8-sig"), delimiter="\t"):
        cols.setdefault(c["table_name"], []).append([
            safe_int(c["seq"]), c["column_name"], c["column_type"],
            c["is_nullable"], c["column_default"] or "", c["column_comment"] or ""
        ])
    sql_idx, sql_meta = parse_sql_comments()
    tab_sql = parse_sql_table_comments()

    # 库统计（scripts/日常使用/refresh_dashboard_stats.py 生成）：行数覆盖 + 列空值占比
    stats_path = os.path.join(DATA, "db_stats.json")
    db_stats = json.load(open(stats_path, encoding="utf-8")) if os.path.exists(stats_path) else None

    matched_tables, unmatched_tables, matched_cols = set(), set(), 0
    meta_keys = set()
    out_tables = []
    for t in tables:
        tn = t["table_name"]
        cols_t = cols.get(tn, [])
        st = db_stats["tables"].get(tn) if db_stats else None
        rows_now = st["rows"] if st and st.get("rows") is not None else safe_int(t.get("table_rows"))
        out_cols = []
        for c in cols_t:
            key = (tn, c[1])
            meta_keys.add(key)
            sqlc = sql_idx.get(key, "")
            if sqlc:
                matched_cols += 1
                matched_tables.add(tn)
            out_cols.append(c + [sqlc, (st["cols"].get(c[1]) if st else None)])
        out_tables.append({
            "n": tn,
            "c": t.get("table_comment", "") or "",
            "sc": tab_sql.get(tn, ""),  # 表注释补充.sql 里的表级注释
            "r": rows_now,
            "ct": (t.get("create_time", "") or "")[:10],
            "cat": t["category"],
            "cols": out_cols,
        })
    meta_tables = set(cols)
    in_meta_unmatched, outside = [], []
    for key in sql_idx:
        if key in meta_keys:
            continue
        unmatched_tables.add(key[0])
        (in_meta_unmatched if key[0] in meta_tables else outside).append(key)
    sql_meta.update({
        "matched_cols": matched_cols,
        "matched_tables": len(matched_tables),
        "unmatched_cols": sql_meta["statements"] - matched_cols,
        "unmatched_tables": sorted(unmatched_tables),
        # 对不上的分两类：同表但快照里没这列（schema 漂移）；表本身不在 ods_his 快照里
        "unmatched_drift": len(in_meta_unmatched),
        "unmatched_outside": len(outside),
        "outside_tables": sorted({k[0] for k in outside}),
        "zero_hit_tables": sorted({k[0] for k in in_meta_unmatched} - matched_tables),
        "meta_snapshot": datetime.datetime.fromtimestamp(os.path.getmtime(meta_tsv))
        .strftime("%Y-%m-%d %H:%M"),
        "tab_comments": len(tab_sql),
        "db_stats_time": (db_stats.get("generated_at", "") if db_stats else ""),
        "db_stats_tables": (len(db_stats.get("tables", {})) if db_stats else 0),
    })
    payload = {
        "generated_at": datetime.datetime.now().strftime("%Y-%m-%d %H:%M"),
        "categories": [{"name": n, "desc": d, "prefixes": p} for n, d, p in CATEGORIES],
        "tables": out_tables,
        "sql_meta": sql_meta,
    }
    raw = json.dumps(payload, ensure_ascii=False, separators=(",", ":")).replace("</", "<\\/")
    tpl = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "template.html"),
               encoding="utf-8").read()
    html = tpl.replace("__DATA__", raw)
    os.makedirs(DASH, exist_ok=True)
    out = os.path.join(DASH, "ods_his表分类与注释治理看板.html")
    open(out, "w", encoding="utf-8").write(html)
    print("written:", out, round(os.path.getsize(out) / 1024 / 1024, 2), "MB")
    print("tables:", len(out_tables), "cols:", sum(len(t["cols"]) for t in out_tables))
    print("sql: 语句 %d（业务 %d / ALL NULL %d），匹配 %d 列 / %d 表；未匹配 %d 列，涉及表 %s"
          % (sql_meta["statements"], sql_meta["biz"], sql_meta["allnull"], sql_meta["matched_cols"],
             sql_meta["matched_tables"], sql_meta["unmatched_cols"], sql_meta["unmatched_tables"]))
    print("表注释补充语句: %d 条" % sql_meta["tab_comments"])
    print("库统计: %s（%d 表；缺统计时回退快照行数）" %
          (sql_meta["db_stats_time"] or "无 db_stats.json", sql_meta["db_stats_tables"]))


if __name__ == "__main__":
    main()
