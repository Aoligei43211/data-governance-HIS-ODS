# -*- coding: utf-8 -*-
"""
ods_his 表分类脚本
输入：data/ods_his_tables.tsv（information_schema.tables 拉取）
输出：data/ods_his_tables_classified.csv（带分类），并打印各类计数与“其它”清单
分类依据：东华表结构模块前缀（PA/PAC/OE/CT/SS...）+ 表名关键词 + 表注释
规则按“先具体后一般”顺序匹配，命中即停。
"""
import csv, os, json, collections

BASE = os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))), "data", "metadata")

# (分类名, 规则函数)  —— 按顺序匹配，命中即停
def starts(*prefixes):
    return lambda x, c: any(x.startswith(p) for p in prefixes)

def contains(*words):
    return lambda x, c: any(w in x for w in words)

def comment_has(*words):
    return lambda x, c: any(w in (c or "") for w in words)

RULES = [
    # 1 数据治理标准（本任务直接相关，优先认）
    ("数据治理标准", starts("data_governance_")),
    # 2 全量宽表/OLAP
    ("全量宽表(OLAP)", lambda x, c: x.startswith("full_") or (x == "operation" and (c or "") == "OLAP")),
    # 3 医保
    ("医保", starts("insu_")),
    # 4 输血
    ("输血", starts("bd_")),
    # 5 检验 LIS
    ("检验(LIS)", starts("bt_", "rp_", "mc_processrecord", "dhc_antcvreport")),
    # 6 医技检查（RIS/申请单/排队叫号）
    ("医技检查(RIS)", starts("ens_", "dhc_appreport", "dhc_appreparc", "dhc_appreppart",
                             "dhcexab", "dhcborexaroom")),
    # 7 手术麻醉
    ("手术麻醉", starts("orc_", "operation", "operlist", "operschedule", "operstatus",
                        "anaarrange", "anaesthesia", "anamethod",
                        "location", "department", "bladetype", "bodysite",
                        "dhc_an_")),
    # 8 急诊与会诊
    ("急诊与会诊", starts("dhc_emconsult", "dhc_emconsdicitem",
                          "dhc_empatchecklev", "dhc_empatchkadm")),
    # 9 体检
    ("体检(PE)", starts("dhc_pe_", "dhcpe", "dhc_pecard")),
    # 10 健康管理
    ("健康管理(HMC)", starts("dhc_hm_", "dhchmc", "dhchm")),
    # 11 药品与药房
    ("药品与药房", starts("ph_", "phc_", "phain_",
                          "dhc_ph", "dhc_phc")),
    # 12 耗材物资与库存采购
    ("耗材物资与库存", starts("in_", "inc_", "apc_",
                              "dhc_in", "dhc_inc", "dhc_stk", "dhc_itm",
                              "dhc_asp", "dhc_retasp", "dhc_manf",
                              "dhc_stvendor", "dhc_publicbidding",
                              "dhc_carrier", "dhc_loc", "dhc_storigin",
                              "dhc_planaudit", "dhc_planstatus",
                              "dhc_invprt", "dhc_tempmultdata",
                              "dhc_reasonfor",
                              "invupdetails")),
    # 13 价表收费与项目目录
    ("价表收费与项目目录", starts("ar_", "arc_", "tar", "dhc_tar",
                          "dhc_patbill", "dhc_patientbill",
                          "dhc_billconinv", "dhc_invpaymode",
                          "dhc_sfprintdetail", "dhc_jfuserjk",
                          "dhc_arcitemaut", "dhc_orderlinktar",
                          "dhc_marktype")),
    # 14 挂号预约（含无下划线的粘连命名）
    ("挂号预约", starts("rb_", "rbc_", "dhc_rb",
                        "dhc_timerange", "dhc_queue", "dhc_queuestatus",
                        "dhc_registrationfee", "dhc_workregreport",
                        "dhcqueue", "dhcqueuestatus", "dhcregistrationfee",
                        "dhcworkregreport",
                        "dhc_cardref", "dhc_cardtypedef")),
    # 15 医嘱
    ("医嘱", starts("oe_", "oec_", "dhc_oe", "dhc_userfavitems")),
    # 16 电子病历与病案（含诊断、病案首页、病历模板）
    ("电子病历与病案", starts("emr", "mr_", "mrc_",
                              "template", "glossaryitem",
                              "icomposite", "instancedata", "instancecode",
                              "isectiondesc", "ecrecord",
                              "datamaster", "datarecord", "dataitems",
                              "fpadmitinfo", "fpoperation", "frontpage",
                              "volpaadm", "volstatus", "volume",
                              "directoryinformation",
                              "dhcdoc", "dhcmr", "dhctempmultdata",
                              "extraitem",
                              "emrtemplatecategory", "emrnavigationschemeitem",
                              "ctorganizationschemeitem")),
    # 17 互联网医院
    ("互联网医院", starts("dhc_wl", "dhcwl")),
    # 18 成本核算与绩效（工作量）
    ("成本核算与绩效", starts("hrp_", "lbl_", "qzfs_", "dhc_workload",
                              "dhc_mripdetail", "dhcmripday")),
    # 19 患者建档与就诊
    ("患者建档与就诊", starts("pa_", "pac_", "rq_",
                              "transrecord",
                              "dhc_pacvisitstatus", "dhc_admvisitstatus",
                              "dhc_patlisttype", "dhc_specpat")),
    # 20 公共码表与机构配置
    ("公共码表与机构", starts("ct_", "careprovider", "careprovtype",
                              "ss_", "sys_user", "dhcst_",
                              "codecfgversion", "dhcwccodecfgholiday")),
    # 21 医疗质量与不良事件
    ("医疗质量与不良事件", starts("dhc_advmaster")),
]

def classify(name, comment):
    x = name.replace("ods_his_", "")
    for cat, rule in RULES:
        if rule(x, comment):
            return cat
    return "其它"

def main():
    src = os.path.join(BASE, "ods_his_tables.tsv")
    rows = list(csv.DictReader(open(src, encoding="utf-8-sig"), delimiter="\t"))
    for r in rows:
        r["category"] = classify(r["table_name"], r.get("table_comment", ""))
    # 输出分类 CSV
    out = os.path.join(BASE, "ods_his_tables_classified.csv")
    fields = ["category", "table_name", "table_comment", "table_rows",
              "create_time", "col_cnt", "cols_no_comment"]
    with open(out, "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        for r in sorted(rows, key=lambda r: (r["category"], r["table_name"])):
            w.writerow({k: r.get(k, "") for k in fields})
    # 汇总
    stat = collections.Counter(r["category"] for r in rows)
    print("=== 分类统计 ===")
    for cat, n in sorted(stat.items(), key=lambda x: -x[1]):
        print(f"{cat:18s} {n:4d}")
    print(f"{'合计':18s} {sum(stat.values()):4d}")
    print("\n=== 其它类清单（需人工确认）===")
    for r in rows:
        if r["category"] == "其它":
            print(f"{r['table_name'].replace('ods_his_',''):36s} | {r['table_comment'][:30]:30s} | {r['table_rows']:>11s}")
    # 输出 JSON 供 HTML 使用
    with open(os.path.join(BASE, "tables.json"), "w", encoding="utf-8") as f:
        json.dump(rows, f, ensure_ascii=False, indent=1)

if __name__ == "__main__":
    main()
