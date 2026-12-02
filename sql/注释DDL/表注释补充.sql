-- ============================================================
-- 表注释补充 · 缺表注释清单 143 张中的 141 张 + 已做工作簿并入 1 张 = 142 张（1 张范围外待人工命名）
-- 生成日期：2026-12-02
-- 语法：ALTER TABLE <table> MODIFY COMMENT '<注释>';
--       Apache Doris 官方 ALTER TABLE COMMENT 语法（同步执行）；
--       未经本仓库测试环境执行验证，由 DBA 审查确认后执行。
-- 注释来源：data/sheets 分类 CSV「表注释」列 + 已做工作表注释建议.xlsx（2026-12-02 人工审定）
-- 待人工命名（范围外、无注释来源）：ods_his_pa_admext
-- ============================================================

-- [患者建档与就诊]（7 张）
ALTER TABLE ods_his_dhc_admvisitstatus MODIFY COMMENT '就诊状态变更表';
ALTER TABLE ods_his_dhc_pacvisitstatus MODIFY COMMENT '就诊状态字典';
ALTER TABLE ods_his_dhc_patlisttype MODIFY COMMENT '患者类型字典';
ALTER TABLE ods_his_dhc_specpat MODIFY COMMENT '特殊患者登记表';
ALTER TABLE ods_his_pac_admreason MODIFY COMMENT '入院原因字典';
ALTER TABLE ods_his_rq_request MODIFY COMMENT '申请单表';
ALTER TABLE ods_his_transrecord MODIFY COMMENT '转科转床记录表';

-- [挂号预约]（15 张）
ALTER TABLE ods_his_dhc_rbappointment MODIFY COMMENT '预约登记表';
ALTER TABLE ods_his_dhc_rbapptschedule MODIFY COMMENT '排班号源表';
ALTER TABLE ods_his_dhc_rbapptscheduleappqty MODIFY COMMENT '号源额度表';
ALTER TABLE ods_his_dhc_rbcasstatus MODIFY COMMENT '排班状态字典';
ALTER TABLE ods_his_dhc_rbreseffdatesessappqty MODIFY COMMENT '场次号源额度表';
ALTER TABLE ods_his_dhcqueuestatus MODIFY COMMENT '叫号状态表';
ALTER TABLE ods_his_rb_appointment MODIFY COMMENT '预约表';
ALTER TABLE ods_his_rb_apptschedule MODIFY COMMENT '门诊排班表';
ALTER TABLE ods_his_rb_reseffdate MODIFY COMMENT '资源有效期表';
ALTER TABLE ods_his_rb_reseffdatesession MODIFY COMMENT '排班模板表';
ALTER TABLE ods_his_rb_resource MODIFY COMMENT '排班资源表';
ALTER TABLE ods_his_rbc_appointmethod MODIFY COMMENT '预约方式字典';
ALTER TABLE ods_his_rbc_clinicgroup MODIFY COMMENT '诊区字典';
ALTER TABLE ods_his_rbc_reasonnotavail MODIFY COMMENT '停诊原因字典';
ALTER TABLE ods_his_rbc_sessiontype MODIFY COMMENT '号别字典';

-- [检验(LIS)]（28 张）
ALTER TABLE ods_his_bt_admissiontype MODIFY COMMENT '就诊类型字典';
ALTER TABLE ods_his_bt_antibiotics MODIFY COMMENT '抗菌药物字典';
ALTER TABLE ods_his_bt_department MODIFY COMMENT '检验科室字典';
ALTER TABLE ods_his_bt_disease MODIFY COMMENT '疾病字典';
ALTER TABLE ods_his_bt_diseasetype MODIFY COMMENT '疾病分类字典';
ALTER TABLE ods_his_bt_doctor MODIFY COMMENT '医生字典';
ALTER TABLE ods_his_bt_hospital MODIFY COMMENT '医院字典';
ALTER TABLE ods_his_bt_location MODIFY COMMENT '科室字典';
ALTER TABLE ods_his_bt_locationclass MODIFY COMMENT '科室类别字典';
ALTER TABLE ods_his_bt_positiontitle MODIFY COMMENT '职称字典';
ALTER TABLE ods_his_bt_sensitivity MODIFY COMMENT '药敏结果字典';
ALTER TABLE ods_his_bt_testset MODIFY COMMENT '检验组合字典';
ALTER TABLE ods_his_bt_testsetlayout MODIFY COMMENT '检验组合项目配置表';
ALTER TABLE ods_his_bt_ward MODIFY COMMENT '病区字典';
ALTER TABLE ods_his_bt_workgroup MODIFY COMMENT '检验工作组表';
ALTER TABLE ods_his_dhc_antcvreport MODIFY COMMENT '传染病报告卡';
ALTER TABLE ods_his_dhc_antcvreporttrans MODIFY COMMENT '传染病报告上报记录表';
ALTER TABLE ods_his_mc_processrecord MODIFY COMMENT '微生物处理记录表';
ALTER TABLE ods_his_rp_visitnumber MODIFY COMMENT '检验申请表';
ALTER TABLE ods_his_rp_visitnumberpanicreport MODIFY COMMENT '危急值报告表';
ALTER TABLE ods_his_rp_visitnumberrecord MODIFY COMMENT '标本操作日志表';
ALTER TABLE ods_his_rp_visitnumberrepmid MODIFY COMMENT '微生物中间报告表';
ALTER TABLE ods_his_rp_visitnumberrepmidres MODIFY COMMENT '微生物报告结果表';
ALTER TABLE ods_his_rp_visitnumberrepmidressen MODIFY COMMENT '药敏明细表';
ALTER TABLE ods_his_rp_visitnumberreport MODIFY COMMENT '检验报告表';
ALTER TABLE ods_his_rp_visitnumberreportimage MODIFY COMMENT '报告图像表';
ALTER TABLE ods_his_rp_visitnumberreportressen MODIFY COMMENT '报告药敏结果表';
ALTER TABLE ods_his_rp_visitnumbertestset MODIFY COMMENT '检验申请项目表';

-- [医技检查(RIS)]（8 张）
ALTER TABLE ods_his_dhc_appreparc MODIFY COMMENT '检查申请项目表';
ALTER TABLE ods_his_dhc_appreport MODIFY COMMENT '检查报告表';
ALTER TABLE ods_his_dhc_appreppart MODIFY COMMENT '检查部位执行表';
ALTER TABLE ods_his_dhcborexaroom MODIFY COMMENT '检查室关系表';
ALTER TABLE ods_his_dhcexabordep MODIFY COMMENT '检查科室关系表';
ALTER TABLE ods_his_dhcexaborough MODIFY COMMENT '检查诊区表';
ALTER TABLE ods_his_ens_status MODIFY COMMENT '检查状态表';
ALTER TABLE ods_his_ens_statuscode MODIFY COMMENT '检查状态码字典';

-- [手术麻醉]（1 张）
ALTER TABLE ods_his_dhc_an_oparrange MODIFY COMMENT '手术排班麻醉记录表';

-- [电子病历与病案]（18 张）
ALTER TABLE ods_his_dataitems MODIFY COMMENT '电子病历数据元字典';
ALTER TABLE ods_his_datarecord MODIFY COMMENT '数据元取值表';
ALTER TABLE ods_his_dhcdoc_ct_define MODIFY COMMENT '病历自定义字典定义表';
ALTER TABLE ods_his_dhcdoc_ct_definedata MODIFY COMMENT '病历自定义字典明细表';
ALTER TABLE ods_his_dhcdocipbdictory MODIFY COMMENT '住院预约字典';
ALTER TABLE ods_his_dhcmrbed MODIFY COMMENT '病案归档统计表';
ALTER TABLE ods_his_dhcmrinfo MODIFY COMMENT '病案首页表';
ALTER TABLE ods_his_dhctempmultdata MODIFY COMMENT '病历模板多值数据表';
ALTER TABLE ods_his_extraitem MODIFY COMMENT '病案首页附加项字典';
ALTER TABLE ods_his_fpadmitinfo MODIFY COMMENT '病案首页附加项取值表';
ALTER TABLE ods_his_fpoperation MODIFY COMMENT '病案首页手术记录表';
ALTER TABLE ods_his_frontpage MODIFY COMMENT '病案首页记录表';
ALTER TABLE ods_his_glossaryitem MODIFY COMMENT '病历模板术语字典';
ALTER TABLE ods_his_mr_observations MODIFY COMMENT '病历观察项表';
ALTER TABLE ods_his_mrc_alltype MODIFY COMMENT '病历分类字典';
ALTER TABLE ods_his_templateversion MODIFY COMMENT '病历模板版本表';
ALTER TABLE ods_his_volstatus MODIFY COMMENT '病案卷状态表';
ALTER TABLE ods_his_volume MODIFY COMMENT '病案卷表';

-- [药品与药房]（13 张）
ALTER TABLE ods_his_dhc_phacollectitm MODIFY COMMENT '发药明细表';
ALTER TABLE ods_his_dhc_phacollectitmlb MODIFY COMMENT '发药批次分摊表';
ALTER TABLE ods_his_dhc_phareturn MODIFY COMMENT '退药单表';
ALTER TABLE ods_his_dhc_phareturnitm MODIFY COMMENT '退药单明细表';
ALTER TABLE ods_his_dhc_phareturnitmlb MODIFY COMMENT '退药批次分摊表';
ALTER TABLE ods_his_dhc_phdisitem MODIFY COMMENT '处方发药明细表';
ALTER TABLE ods_his_dhc_phdisitmclb MODIFY COMMENT '处方发药批次分摊表';
ALTER TABLE ods_his_dhc_phloc MODIFY COMMENT '药房配置表';
ALTER TABLE ods_his_dhc_phretitm MODIFY COMMENT '药品退货明细表';
ALTER TABLE ods_his_dhc_phreturn MODIFY COMMENT '药库退货单表';
ALTER TABLE ods_his_ph_manufacturer MODIFY COMMENT '药品生产厂家字典';
ALTER TABLE ods_his_phc_drgformprop MODIFY COMMENT '剂型属性表';
ALTER TABLE ods_his_phc_formdoseequiv MODIFY COMMENT '剂型剂量当量表';

-- [耗材物资与库存]（14 张）
ALTER TABLE ods_his_apc_vendor MODIFY COMMENT '供应商字典';
ALTER TABLE ods_his_dhc_ingdrec MODIFY COMMENT '入库单表';
ALTER TABLE ods_his_dhc_ingdrecitm MODIFY COMMENT '入库单明细表';
ALTER TABLE ods_his_dhc_ingdret MODIFY COMMENT '入库退货单表';
ALTER TABLE ods_his_dhc_inpoitm MODIFY COMMENT '采购订单明细表';
ALTER TABLE ods_his_dhc_invpaymode MODIFY COMMENT '发票支付方式表';
ALTER TABLE ods_his_dhc_invprt MODIFY COMMENT '门诊收费发票表';
ALTER TABLE ods_his_dhc_invprtreports MODIFY COMMENT '发票日结报表';
ALTER TABLE ods_his_dhc_invprtzy MODIFY COMMENT '住院收费票据表';
ALTER TABLE ods_his_dhc_stkcatgrprelations MODIFY COMMENT '库存类别组关系表';
ALTER TABLE ods_his_dhc_stklocgrpitm MODIFY COMMENT '库存货位组表';
ALTER TABLE ods_his_inc_itm MODIFY COMMENT '物资项目字典';
ALTER TABLE ods_his_inc_itmloc MODIFY COMMENT '科室库存表';
ALTER TABLE ods_his_invupdetails MODIFY COMMENT '电子发票上传明细表';

-- [价表收费与项目目录]（11 张）
ALTER TABLE ods_his_ar_rcptalloc MODIFY COMMENT '收据分摊表';
ALTER TABLE ods_his_ar_rcptpaymode MODIFY COMMENT '收据支付方式表';
ALTER TABLE ods_his_ar_receipts MODIFY COMMENT '收据表';
ALTER TABLE ods_his_arc_itemexternalcodes MODIFY COMMENT '项目外部编码对照表';
ALTER TABLE ods_his_dhc_billconinv MODIFY COMMENT '账单发票关联表';
ALTER TABLE ods_his_dhc_jfuserjk MODIFY COMMENT '收费员结账表';
ALTER TABLE ods_his_dhc_tarinpatcate MODIFY COMMENT '住院收费分类字典';
ALTER TABLE ods_his_dhc_tarmrcate MODIFY COMMENT '病案收费分类字典';
ALTER TABLE ods_his_dhc_taroc MODIFY COMMENT '门诊收费类别字典';
ALTER TABLE ods_his_dhc_taroutpatcate MODIFY COMMENT '门诊收费分类字典';
ALTER TABLE ods_his_tarmrcate MODIFY COMMENT '病案收费分类字典';

-- [医保]（3 张）
ALTER TABLE ods_his_insu_dataportlist MODIFY COMMENT '医保交易日志表';
ALTER TABLE ods_his_insu_diagnosis MODIFY COMMENT '医保诊断字典';
ALTER TABLE ods_his_insu_icdcontrast MODIFY COMMENT '医保编码对照表';

-- [输血]（3 张）
ALTER TABLE ods_his_bd_pack MODIFY COMMENT '血袋表';
ALTER TABLE ods_his_bd_packin MODIFY COMMENT '血袋入库单表';
ALTER TABLE ods_his_bd_packinitems MODIFY COMMENT '血袋入库明细表';

-- [公共码表与机构]（13 张）
ALTER TABLE ods_his_codecfgversion MODIFY COMMENT '字典版本表';
ALTER TABLE ods_his_ct_community MODIFY COMMENT '社区字典';
ALTER TABLE ods_his_ct_dayofweek MODIFY COMMENT '星期字典';
ALTER TABLE ods_his_ct_healthcareprovider MODIFY COMMENT '医疗机构字典';
ALTER TABLE ods_his_ct_localitytype MODIFY COMMENT '行政区划字典';
ALTER TABLE ods_his_ct_locationlist MODIFY COMMENT '科室清单表';
ALTER TABLE ods_his_ct_loclinklocation MODIFY COMMENT '科室关联表';
ALTER TABLE ods_his_ct_report MODIFY COMMENT '报表定义表';
ALTER TABLE ods_his_ct_title MODIFY COMMENT '职称字典';
ALTER TABLE ods_his_dhcwccodecfgholiday MODIFY COMMENT '节假日配置表';
ALTER TABLE ods_his_ss_group MODIFY COMMENT '用户组权限表';
ALTER TABLE ods_his_ss_userotherlogonloc MODIFY COMMENT '用户登录科室表';
ALTER TABLE ods_his_sys_user MODIFY COMMENT '系统用户表';

-- [急诊与会诊]（3 张）
ALTER TABLE ods_his_dhc_emconsdicitem MODIFY COMMENT '会诊类型字典';
ALTER TABLE ods_his_dhc_empatchecklev MODIFY COMMENT '急诊预检分诊表';
ALTER TABLE ods_his_dhc_empatchkadm MODIFY COMMENT '分诊就诊关联表';

-- [互联网医院]（1 张）
ALTER TABLE ods_his_dhcwlpatbaseinfor MODIFY COMMENT '患者基础信息表';

-- [全量宽表(OLAP)]（2 张）
ALTER TABLE ods_his_full_rp_visitnumber MODIFY COMMENT '检验申请宽表';
ALTER TABLE ods_his_full_rp_visitnumberreport MODIFY COMMENT '检验报告宽表';

-- [医疗质量与不良事件]（1 张）
ALTER TABLE ods_his_dhc_advmaster MODIFY COMMENT '不良事件上报表';

-- [已做工作簿并入]（1 张）
ALTER TABLE ods_his_mr_adm MODIFY COMMENT '诊断聚合壳';
