-- ============================================================
-- 价表收费与项目目录 · 注释 DDL
-- 说明：本文件是该分类下注释 DDL 的归位载体，后续增量按
--       docs/03_SQL编写标准.md 追加到本文件。
-- 包含表（36）：ods_his_arc_alias、ods_his_arc_billgrp、ods_his_arc_billsub、ods_his_arc_itemcat、ods_his_arc_itemexternalcodes、ods_his_arc_ordsets、ods_his_dhc_jfuserjk、ods_his_dhc_patbilldetails、ods_his_dhc_patbillorder、ods_his_dhc_patientbill、ods_his_dhc_sfprintdetail、ods_his_dhc_taritem、ods_his_dhc_taritemprice、ods_his_ar_rcptalloc、ods_his_ar_rcptpaymode、ods_his_ar_receipts、ods_his_arc_itemcatrecloc、ods_his_arc_itmrecloc、ods_his_arc_sktinfo、ods_his_dhc_arcitemaut、ods_his_dhc_billconinv、ods_his_dhc_marktype、ods_his_dhc_orderlinktar、ods_his_dhc_tarac、ods_his_dhc_taracctcate、ods_his_dhc_tarcate、ods_his_dhc_taric、ods_his_dhc_tarinpatcate、ods_his_dhc_taritemalias、ods_his_dhc_tarmrcate、ods_his_dhc_taroc、ods_his_dhc_taroutpatcate、ods_his_dhc_tarsubcate、ods_his_tarmrcate、ods_his_arc_itmmast、ods_his_arc_itmmast
-- 列注释语句：601 条
-- 归并来源：data/sheets/价表收费与项目目录.csv（2026-12-02 人工审定回填全量重建）；已做工作表注释建议.xlsx 并入（2026-12-02，缺口表补全）
-- ============================================================

-- ---------- ods_his_arc_alias ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 15 条
ALTER TABLE ods_his_arc_alias
  MODIFY COLUMN alias_rowid bigint(20) NOT NULL COMMENT 'RowId',
  MODIFY COLUMN alias_arcim_dr varchar(762) NULL COMMENT '医嘱项指针',
  MODIFY COLUMN alias_arcos_dr varchar(150) NULL COMMENT '医嘱套指针',
  MODIFY COLUMN alias_desc varchar(660) NULL COMMENT '描述（医嘱项或医嘱套）',
  MODIFY COLUMN alias_ordersubcat_dr int(11) NULL COMMENT '子类指针',
  MODIFY COLUMN alias_type varchar(765) NULL COMMENT '类型（医嘱项或医嘱套）',
  MODIFY COLUMN alias_text varchar(765) NULL COMMENT '别名',
  MODIFY COLUMN alias_orderonitsown varchar(9) NULL COMMENT '独立医嘱标志',
  MODIFY COLUMN alias_datefrom date NULL COMMENT '起日期',
  MODIFY COLUMN alias_dateto date NULL COMMENT '止日期 (ALL NULL)',
  MODIFY COLUMN alias_serviceset_dr int(11) NULL COMMENT 'alias外键 (ALL NULL)指针',
  MODIFY COLUMN alias_auxinstype_dr int(11) NULL COMMENT 'alias外键 (ALL NULL)指针',
  MODIFY COLUMN alias_instype_dr int(11) NULL COMMENT 'alias外键 (ALL NULL)指针',
  MODIFY COLUMN alias_generic_dr int(11) NULL COMMENT '通用名 (ALL NULL)指针',
  MODIFY COLUMN alias_service varchar(765) NULL COMMENT '服务 (ALL NULL)';

-- ---------- ods_his_arc_billgrp ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 14 条
ALTER TABLE ods_his_arc_billgrp
  MODIFY COLUMN arcbg_code varchar(45) NULL COMMENT '代码',
  MODIFY COLUMN arcbg_desc varchar(660) NULL COMMENT '描述',
  MODIFY COLUMN arcbg_abbrev varchar(360) NULL COMMENT '缩写',
  MODIFY COLUMN arcbg_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN arcbg_timedependent varchar(9) NULL COMMENT '时间依赖标志 (ALL NULL)',
  MODIFY COLUMN arcbg_materialsamedate varchar(51) NULL COMMENT '材料同日标志 (ALL NULL)',
  MODIFY COLUMN arcbg_materialdiffdate varchar(48) NULL COMMENT '材料异日标志 (ALL NULL)',
  MODIFY COLUMN arcbg_servicesamedate varchar(39) NULL COMMENT '服务同日标志 (ALL NULL)',
  MODIFY COLUMN arcbg_servicediffdate varchar(24) NULL COMMENT '服务异日标志 (ALL NULL)',
  MODIFY COLUMN arcbg_displayzeroitems varchar(9) NULL COMMENT '显示零项标志 (ALL NULL)',
  MODIFY COLUMN arcbg_occurencerule varchar(42) NULL COMMENT '发生规则 (ALL NULL)',
  MODIFY COLUMN arcbg_considerorderset varchar(9) NULL COMMENT '考虑套餐标志 (ALL NULL)',
  MODIFY COLUMN arcbg_qtytoday varchar(9) NULL COMMENT '当日数量 (ALL NULL)',
  MODIFY COLUMN arcbg_maxordernoingrpwarn decimal(18, 4) NULL COMMENT '组内最大单号预警 (ALL NULL)';

-- ---------- ods_his_arc_billsub ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 14 条
ALTER TABLE ods_his_arc_billsub
  MODIFY COLUMN arcsg_code varchar(45) NULL COMMENT '描述',
  MODIFY COLUMN arcsg_desc varchar(660) NULL COMMENT '代码',
  MODIFY COLUMN arcsg_abbrev varchar(360) NULL COMMENT '缩写',
  MODIFY COLUMN arcsg_arcbg_parref int(11) NULL COMMENT '账单组父指针→ods_his_arc_billgrp.arcbg_rowid',
  MODIFY COLUMN arcsg_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN arcsg_childsub bigint(20) NULL COMMENT '子序号',
  MODIFY COLUMN arcsg_revorder decimal(18, 4) NULL COMMENT '反转顺序 (ALL NULL)',
  MODIFY COLUMN arcsg_displayzeroitems varchar(9) NULL COMMENT '显示零项标志 (ALL NULL)',
  MODIFY COLUMN arcsg_materialdiffdate varchar(48) NULL COMMENT '材料异日标志 (ALL NULL)',
  MODIFY COLUMN arcsg_materialsamedate varchar(51) NULL COMMENT '材料同日标志 (ALL NULL)',
  MODIFY COLUMN arcsg_servicediffdate varchar(24) NULL COMMENT '服务异日标志 (ALL NULL)',
  MODIFY COLUMN arcsg_servicesamedate varchar(39) NULL COMMENT '服务同日标志 (ALL NULL)',
  MODIFY COLUMN arcsg_occurencerule varchar(42) NULL COMMENT '发生规则 (ALL NULL)',
  MODIFY COLUMN arcsg_considerorderset varchar(9) NULL COMMENT '考虑套餐标志 (ALL NULL)';

-- ---------- ods_his_arc_itemcat ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 33 条
ALTER TABLE ods_his_arc_itemcat
  MODIFY COLUMN arcic_code varchar(210) NULL COMMENT '代码',
  MODIFY COLUMN arcic_desc varchar(660) NULL COMMENT '描述',
  MODIFY COLUMN arcic_ordertype varchar(60) NULL COMMENT '医嘱类型',
  MODIFY COLUMN arcic_ordcat_dr int(11) NULL COMMENT '医嘱大类指针→ods_his_oec_ordercategory.orcat_rowid',
  MODIFY COLUMN arcic_execcateg_dr int(11) NULL COMMENT '执行类型指针',
  MODIFY COLUMN arcic_template varchar(90) NULL COMMENT 'Template (ALL NULL)',
  MODIFY COLUMN arcic_calcqtyflag varchar(9) NULL COMMENT '计算数量（全N）',
  MODIFY COLUMN arcic_nurseworkbench varchar(9) NULL COMMENT '在护士站显示 (ALL NULL)',
  MODIFY COLUMN arcic_textresulttype_dr int(11) NULL COMMENT '文本结果类型 (ALL NULL)指针',
  MODIFY COLUMN arcic_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN arcic_execfreq varchar(9) NULL COMMENT '执行频次标志（全N）',
  MODIFY COLUMN arcic_execdose varchar(9) NULL COMMENT '执行剂量标志（全N）',
  MODIFY COLUMN arcic_questionnaire_dr int(11) NULL COMMENT 'arcic外键 (ALL NULL)指针',
  MODIFY COLUMN arcic_countertypedr int(11) NULL COMMENT 'arcic外键 (ALL NULL)指针',
  MODIFY COLUMN arcic_restrictedorder varchar(9) NULL COMMENT '受限医嘱标志（全N）',
  MODIFY COLUMN arcic_userdefwindow_dr int(11) NULL COMMENT 'arcic外键 (ALL NULL)指针',
  MODIFY COLUMN arcic_execflag varchar(33) NULL COMMENT '执行标志 (ALL NULL)',
  MODIFY COLUMN arcic_dosetype varchar(15) NULL COMMENT '剂量类型 (ALL NULL)',
  MODIFY COLUMN arcic_dicomresult varchar(9) NULL COMMENT 'DICOM结果标志 (ALL NULL)',
  MODIFY COLUMN arcic_allowtoenteroneresultonly varchar(9) NULL COMMENT '仅允许录入一个结果标志 (ALL NULL)',
  MODIFY COLUMN arcic_overrideprice varchar(9) NULL COMMENT '价格覆盖标志 (ALL NULL)',
  MODIFY COLUMN arcic_useodbcforword varchar(9) NULL COMMENT 'ODBC用词标志 (ALL NULL)',
  MODIFY COLUMN arcic_hl7resulttype varchar(42) NULL COMMENT 'HL7结果类型 (ALL NULL)',
  MODIFY COLUMN arcic_billingtype varchar(51) NULL COMMENT '计费类型 (ALL NULL)',
  MODIFY COLUMN arcic_onlyshowverres varchar(9) NULL COMMENT '仅显示版本结果标志 (ALL NULL)',
  MODIFY COLUMN arcic_laboratorycodes varchar(90) NULL COMMENT '检验代码 (ALL NULL)',
  MODIFY COLUMN arcic_recievespecimens varchar(9) NULL COMMENT '接收标本标志 (ALL NULL)',
  MODIFY COLUMN arcic_secsignforadm varchar(9) NULL COMMENT '二次签名标志 (ALL NULL)',
  MODIFY COLUMN arcic_warningnonverresult varchar(9) NULL COMMENT '非版本结果预警标志 (ALL NULL)',
  MODIFY COLUMN arcic_prescrexpdays decimal(18, 4) NULL COMMENT '处方有效期天数 (ALL NULL)',
  MODIFY COLUMN arcic_prescrrepeatdays decimal(18, 4) NULL COMMENT '处方重复天数 (ALL NULL)',
  MODIFY COLUMN arcic_ivexpiry decimal(18, 4) NULL COMMENT 'IV有效期 (ALL NULL)',
  MODIFY COLUMN arcic_phoneorderreviewtime decimal(18, 4) NULL COMMENT '电话医嘱复核时间 (ALL NULL)';

-- ---------- ods_his_arc_itemexternalcodes ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 15 条
ALTER TABLE ods_his_arc_itemexternalcodes
  MODIFY COLUMN ext_parref varchar(762) NOT NULL COMMENT 'ARC_ItmMast Parent Reference',
  MODIFY COLUMN ext_childsub bigint(20) NULL COMMENT 'Childsub (ALL NULL)',
  MODIFY COLUMN ext_datefrom date NOT NULL COMMENT 'Date From',
  MODIFY COLUMN ext_dateto date NULL COMMENT 'Date To（全2020-01-09） (Almost NULL)',
  MODIFY COLUMN ext_instype_dr int(11) NULL COMMENT 'Des Ref InsType (ALL NULL)指针',
  MODIFY COLUMN ext_code varchar(192) NOT NULL COMMENT 'Code',
  MODIFY COLUMN ext_auxinstype_dr int(11) NULL COMMENT 'Des Ref AuxInsType (ALL NULL)指针',
  MODIFY COLUMN ext_desc varchar(660) NULL COMMENT 'Description',
  MODIFY COLUMN ext_billsub_dr varchar(762) NULL COMMENT 'Des Ref Bill Sub (ALL NULL)指针',
  MODIFY COLUMN ext_defaultsend varchar(9) NULL COMMENT 'Default Send',
  MODIFY COLUMN ext_defaultreceive varchar(9) NULL COMMENT 'Default Receive',
  MODIFY COLUMN ext_hl7sendingapp varchar(90) NULL COMMENT 'HL7SendingApp (ALL NULL)',
  MODIFY COLUMN ext_hl7sendingfacility varchar(90) NULL COMMENT 'HL7SendingFacility (ALL NULL)',
  MODIFY COLUMN ext_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN ext_ctloc_dr int(11) NULL COMMENT '地点指针→ods_his_ct_loc.ctloc_rowid';

-- ---------- ods_his_arc_ordsets ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 31 条
ALTER TABLE ods_his_arc_ordsets
  MODIFY COLUMN arcos_code varchar(45) NULL COMMENT '代码',
  MODIFY COLUMN arcos_desc varchar(660) NULL COMMENT '描述',
  MODIFY COLUMN arcos_activeflag varchar(9) NULL COMMENT '激活（全Y）',
  MODIFY COLUMN arcos_ordcat_dr int(11) NULL COMMENT '医嘱大类指针→ods_his_oec_ordercategory.orcat_rowid',
  MODIFY COLUMN arcos_ordsubcat_dr int(11) NULL COMMENT '医嘱子类指针',
  MODIFY COLUMN arcos_labtraktestset varchar(30) NULL COMMENT 'LabTrak检测组套代码 (ALL NULL)',
  MODIFY COLUMN arcos_servicegroup_dr int(11) NULL COMMENT '服务组 (ALL NULL)指针',
  MODIFY COLUMN arcos_defpriority_dr int(11) NULL COMMENT '优先级 (ALL NULL)指针→ods_his_oec_priority.oecpr_rowid',
  MODIFY COLUMN arcos_billgroup_dr int(11) NULL COMMENT '账单组 (ALL NULL)指针→ods_his_arc_billgrp.arcbg_rowid',
  MODIFY COLUMN arcos_billsub_dr varchar(762) NULL COMMENT '账单子组 (ALL NULL)指针→ods_his_arc_billsub.arcsg_rowid',
  MODIFY COLUMN arcos_durationdr int(11) NULL COMMENT '疗程 (Almost NULL)指针→ods_his_phc_duration.phcdu_rowid',
  MODIFY COLUMN arcos_frequencydr int(11) NULL COMMENT '频次 (Almost NULL)指针→ods_his_phc_freq.phcfr_rowid',
  MODIFY COLUMN arcos_effdate date NULL COMMENT '生效日期',
  MODIFY COLUMN arcos_rowid varchar(150) NOT NULL COMMENT '主键',
  MODIFY COLUMN arcos_itemtype_dr int(11) NULL COMMENT 'arcos外键 (ALL NULL)指针',
  MODIFY COLUMN arcos_effdatetime varchar(90) NULL COMMENT '生效日期时间编码',
  MODIFY COLUMN arcos_subscript bigint(20) NULL COMMENT '下标',
  MODIFY COLUMN arcos_version decimal(18, 4) NULL COMMENT '版本号（全1.0000）',
  MODIFY COLUMN arcos_effdatefrom date NULL COMMENT '生效开始日期',
  MODIFY COLUMN arcos_effdateto date NULL COMMENT '生效结束日期',
  MODIFY COLUMN arcos_notes varchar(150) NULL COMMENT '说明 (Almost NULL)',
  MODIFY COLUMN arcos_presctypecode varchar(150) NULL COMMENT '处方类型代码 (Almost NULL)',
  MODIFY COLUMN arcos_instr_dr int(11) NULL COMMENT '说明书 (Almost NULL)指针',
  MODIFY COLUMN arcos_instrlinkdosage_dr int(11) NULL COMMENT '说明书剂量链接 (Almost NULL)指针',
  MODIFY COLUMN arcos_efftime datetime NULL COMMENT '生效时间',
  MODIFY COLUMN arcos_packageprice decimal(18, 4) NULL COMMENT '套餐价格 (ALL NULL)',
  MODIFY COLUMN arcos_minutes decimal(18, 4) NULL COMMENT '分钟数 (ALL NULL)',
  MODIFY COLUMN arcos_days decimal(18, 4) NULL COMMENT '天数 (ALL NULL)',
  MODIFY COLUMN arcos_lastupdatedate date NULL COMMENT '最后更新日期 (ALL NULL)',
  MODIFY COLUMN arcos_lastupdatetime datetime NULL COMMENT '最后更新时间 (ALL NULL)',
  MODIFY COLUMN arcos_lastupdateuserdr int(11) NULL COMMENT '最后更新人 (ALL NULL)指针';

-- ---------- ods_his_dhc_jfuserjk ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 28 条
ALTER TABLE ods_his_dhc_jfuserjk
  MODIFY COLUMN jk_date date NULL COMMENT 'JK_Date',
  MODIFY COLUMN jk_time datetime NULL COMMENT 'JK_Time',
  MODIFY COLUMN jk_stdate date NULL COMMENT 'JK_StDate',
  MODIFY COLUMN jk_enddate date NULL COMMENT 'JK_EndDate',
  MODIFY COLUMN jk_user varchar(90) NULL COMMENT 'JK_User',
  MODIFY COLUMN jk_inceptflag varchar(90) NULL COMMENT 'JK_inceptflag (ALL NULL)',
  MODIFY COLUMN jk_inceptdate date NULL COMMENT 'JK_inceptdate (ALL NULL)',
  MODIFY COLUMN jk_incepttime datetime NULL COMMENT 'JK_incepttime (ALL NULL)',
  MODIFY COLUMN jk_inceptuser int(11) NULL COMMENT 'JK_inceptuser (ALL NULL)',
  MODIFY COLUMN jk_flag varchar(90) NULL COMMENT 'JK_Flag（全Single）',
  MODIFY COLUMN jk_normaldepno varchar(1500) NULL COMMENT 'Normal Deposit NO Segment',
  MODIFY COLUMN jk_strikedepno varchar(30000) NULL COMMENT 'Strike Deposit NO Segment',
  MODIFY COLUMN jk_abortdepno varchar(1500) NULL COMMENT 'Abort Deposit NO Segment (Almost NULL)',
  MODIFY COLUMN jk_normaldepnum varchar(1500) NULL COMMENT 'Normal Deposit Number',
  MODIFY COLUMN jk_strikedepnum varchar(1500) NULL COMMENT 'Strike Deposit Number',
  MODIFY COLUMN jk_abortdepnum varchar(1500) NULL COMMENT 'Abort Deposit Number',
  MODIFY COLUMN jk_normalinvno varchar(1500) NULL COMMENT 'Normal Invoice NO Segment (Almost NULL)',
  MODIFY COLUMN jk_strikeinvno varchar(1500) NULL COMMENT 'Strike Invoice NO Segment (Almost NULL)',
  MODIFY COLUMN jk_abortinvno varchar(1500) NULL COMMENT 'Abort Invoice NO Segment (Almost NULL)',
  MODIFY COLUMN jk_normalinvnum varchar(1500) NULL COMMENT '///Normal Invoice Number',
  MODIFY COLUMN jk_strikeinvnum varchar(1500) NULL COMMENT 'Strike Invoice Number',
  MODIFY COLUMN jk_abortinvnum varchar(1500) NULL COMMENT 'Abort Invoice Number',
  MODIFY COLUMN jk_ipreceive_dr int(11) NULL COMMENT 'JK_IPReceive_DR指针',
  MODIFY COLUMN jk_receiveflag varchar(9) NULL COMMENT 'JK_ReceiveFlag',
  MODIFY COLUMN jk_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN jk_hospital_dr varchar(150) NULL COMMENT '医院指针→ods_his_ct_hospital.hosp_rowid（全2）',
  MODIFY COLUMN jk_sttime datetime NULL COMMENT '开始时间',
  MODIFY COLUMN jk_endtime datetime NULL COMMENT '结束时间';

-- ---------- ods_his_dhc_patbilldetails ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 28 条
ALTER TABLE ods_his_dhc_patbilldetails
  MODIFY COLUMN pbd_tari_dr int(11) NULL COMMENT '收费项目指针',
  MODIFY COLUMN pbd_unitprice decimalv3(18, 4) NULL COMMENT '收费项目单价',
  MODIFY COLUMN pbd_billqty decimalv3(18, 4) NULL COMMENT '收费项目数量',
  MODIFY COLUMN pbd_discperc decimalv3(18, 4) NULL COMMENT '折扣率 (ALL NULL)',
  MODIFY COLUMN pbd_totalamount decimalv3(18, 4) NULL COMMENT '发生总数',
  MODIFY COLUMN pbd_discamount decimalv3(18, 4) NULL COMMENT '折扣数',
  MODIFY COLUMN pbd_payorshare decimalv3(18, 4) NULL COMMENT '记账数（全0.0000）',
  MODIFY COLUMN pbd_patientshare decimalv3(18, 4) NULL COMMENT '病人自费数',
  MODIFY COLUMN pbd_billdate date NULL COMMENT '计费归属日期',
  MODIFY COLUMN pbd_billtime datetime NULL COMMENT '计费归属时间',
  MODIFY COLUMN pbd_billuser int(11) NULL COMMENT '操作员',
  MODIFY COLUMN pbd_billstatus varchar(30) NULL COMMENT '(Bill,Paid)',
  MODIFY COLUMN pbd_createdate date NULL COMMENT '计费日期',
  MODIFY COLUMN pbd_createtime datetime NULL COMMENT '计费时间',
  MODIFY COLUMN pbd_execdept_dr int(11) NULL COMMENT '计费归属科室 (ALL NULL)指针',
  MODIFY COLUMN pbd_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN pbd_pbo_parref varchar(762) NULL COMMENT '账单医嘱父级引用',
  MODIFY COLUMN pbd_childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN pbd_discprice decimalv3(18, 4) NULL COMMENT '折扣金额',
  MODIFY COLUMN pbd_insprice decimalv3(18, 4) NULL COMMENT '记账金额（全0.0000）',
  MODIFY COLUMN pbd_patprice decimalv3(18, 4) NULL COMMENT '自费金额',
  MODIFY COLUMN pbd_dsp_dr int(11) NULL COMMENT 'pbd外键 (ALL NULL)指针',
  MODIFY COLUMN pbd_original_dr varchar(150) NULL COMMENT 'pbd外键 (ALL NULL)指针',
  MODIFY COLUMN pbd_arti_dr int(11) NULL COMMENT 'pbd外键 (ALL NULL)指针',
  MODIFY COLUMN pbd_dspb_dr varchar(762) NULL COMMENT '发放账单指针',
  MODIFY COLUMN pbd_extralflag varchar(150) NULL COMMENT '附加标志 (ALL NULL)',
  MODIFY COLUMN pbd_extralcomment varchar(150) NULL COMMENT '附加备注 (ALL NULL)',
  MODIFY COLUMN pbd_arti_disc decimalv3(18, 4) NULL COMMENT '人工折扣 (ALL NULL)';

-- ---------- ods_his_dhc_patbillorder ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 21 条
ALTER TABLE ods_his_dhc_patbillorder
  MODIFY COLUMN pbo_arcim_dr varchar(150) NULL COMMENT '医嘱项指针ARC_ItmMast',
  MODIFY COLUMN pbo_oeori_dr varchar(150) NULL COMMENT '病人医嘱指针OE_OrdItem',
  MODIFY COLUMN pbo_billqty double NULL COMMENT '总计费数量',
  MODIFY COLUMN pbo_refundqty double NULL COMMENT '退费数量',
  MODIFY COLUMN pbo_unitprice double NULL COMMENT '医嘱单价',
  MODIFY COLUMN pbo_totalamount double NULL COMMENT '病人医嘱总费用',
  MODIFY COLUMN pbo_discamount double NULL COMMENT '折扣部分',
  MODIFY COLUMN pbo_payorshare double NULL COMMENT '病人记账部分（全0）',
  MODIFY COLUMN pbo_patientshare double NULL COMMENT '病人自费部分',
  MODIFY COLUMN pbo_orderdate date NULL COMMENT '下医嘱日期',
  MODIFY COLUMN pbo_ordertime datetime NULL COMMENT '下医嘱时间',
  MODIFY COLUMN pbo_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN pbo_pb_parref int(11) NULL COMMENT '账单父级引用',
  MODIFY COLUMN pbo_childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN pbo_originalbill_dr varchar(762) NULL COMMENT 'pbo外键 (ALL NULL)指针',
  MODIFY COLUMN pbo_billstatus varchar(27) NULL COMMENT '账单状态',
  MODIFY COLUMN pbo_discprice double NULL COMMENT '折扣金额',
  MODIFY COLUMN pbo_insprice double NULL COMMENT '记账金额（全0）',
  MODIFY COLUMN pbo_patprice double NULL COMMENT '自费金额',
  MODIFY COLUMN pbo_ordexec_dr varchar(150) NULL COMMENT '医嘱执行指针',
  MODIFY COLUMN pbo_refundflag varchar(9) NULL COMMENT '退费标志 (ALL NULL)';

-- ---------- ods_his_dhc_patientbill ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 23 条
ALTER TABLE ods_his_dhc_patientbill
  MODIFY COLUMN pb_adm_dr varchar(150) NULL COMMENT '病人本次住院的就诊RowId指针',
  MODIFY COLUMN pb_admdate date NULL COMMENT '病人入院日期',
  MODIFY COLUMN pb_dischargedate date NULL COMMENT '病人出院日期',
  MODIFY COLUMN pb_patinstype_dr varchar(150) NULL COMMENT '计费时病人的保险分类.指针',
  MODIFY COLUMN pb_patadmtype_dr varchar(150) NULL COMMENT '病人类型 (Almost NULL)指针（全6）',
  MODIFY COLUMN pb_datefrom date NULL COMMENT '本次计费的日期范围',
  MODIFY COLUMN pb_dateto date NULL COMMENT '本次计费的日期范围',
  MODIFY COLUMN pb_totalamount double NULL COMMENT '本次计费的总额',
  MODIFY COLUMN pb_discamount double NULL COMMENT '本次计费的折扣额',
  MODIFY COLUMN pb_payorshare double NULL COMMENT '本次费用记账额（全0）',
  MODIFY COLUMN pb_patientshare double NULL COMMENT '本次费用病人自付额',
  MODIFY COLUMN pb_amountpaid double NULL COMMENT '病人支付额',
  MODIFY COLUMN pb_amounttopay double NULL COMMENT '病人应当支付额',
  MODIFY COLUMN pb_payedflag varchar(12) NULL COMMENT '计费状态(Paid,Bill)',
  MODIFY COLUMN pb_refundflag varchar(24) NULL COMMENT '红冲标志',
  MODIFY COLUMN pb_originalbill_dr int(11) NULL COMMENT '原单号（在结账后发生红冲时）指针',
  MODIFY COLUMN pb_updatedate date NULL COMMENT '计费日期',
  MODIFY COLUMN pb_updatetime datetime NULL COMMENT '计费时间',
  MODIFY COLUMN pb_updateuser varchar(150) NULL COMMENT '计费员',
  MODIFY COLUMN pb_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN pb_disctype varchar(21) NULL COMMENT '折扣类型（内部类型：病人折扣，项目折扣） (ALL NULL)',
  MODIFY COLUMN pb_billtype varchar(90) NULL COMMENT '本次计费类型（门诊，住院，体检，急诊） (ALL NULL)',
  MODIFY COLUMN pb_discretoutsttype_dr varchar(150) NULL COMMENT '折扣未结类型 (ALL NULL)指针';

-- ---------- ods_his_dhc_sfprintdetail ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 46 条
ALTER TABLE ods_his_dhc_sfprintdetail
  MODIFY COLUMN prt_rcptno varchar(90) NULL COMMENT '收据号',
  MODIFY COLUMN prt_printdate date NULL COMMENT '打印日期',
  MODIFY COLUMN prt_printtime datetime NULL COMMENT '打印时间',
  MODIFY COLUMN prt_adm_dr int(11) NULL COMMENT '指向pa_adm指针',
  MODIFY COLUMN prt_rcpt_dr int(11) NULL COMMENT '指向ar_receipts指针',
  MODIFY COLUMN prt_payamount decimal(18, 4) NULL COMMENT '金额',
  MODIFY COLUMN prt_refundrcpt varchar(90) NULL COMMENT '被冲红的收据号',
  MODIFY COLUMN prt_status varchar(6) NULL COMMENT '收据状态“1”正常，”2”作废，”3”冲红，”4”已冲红，”5”打印',
  MODIFY COLUMN prt_paymode int(11) NULL COMMENT '支付方式',
  MODIFY COLUMN prt_bank int(11) NULL COMMENT '银行 (ALL NULL)',
  MODIFY COLUMN prt_cardno varchar(90) NULL COMMENT '信用卡号 (Almost NULL)',
  MODIFY COLUMN prt_company varchar(90) NULL COMMENT '支付单位 (ALL NULL)',
  MODIFY COLUMN prt_deposit_dr int(11) NULL COMMENT '押金类型，指向arc_deptype为空时代表非押金指针（全1）',
  MODIFY COLUMN prt_adduserid int(11) NULL COMMENT '收款人',
  MODIFY COLUMN prt_deliverdate date NULL COMMENT '转交日期 (ALL NULL)',
  MODIFY COLUMN prt_delivertime datetime NULL COMMENT '转交时间（全1970-01-01 00:00:01）',
  MODIFY COLUMN prt_receivedate date NULL COMMENT '接收日期 (ALL NULL)',
  MODIFY COLUMN prt_receivetime datetime NULL COMMENT '接收时间 (ALL NULL)',
  MODIFY COLUMN prt_receiveuser int(11) NULL COMMENT '接收人 (ALL NULL)',
  MODIFY COLUMN prt_jkuser int(11) NULL COMMENT '交款人',
  MODIFY COLUMN prt_jkdate date NULL COMMENT '交款日期',
  MODIFY COLUMN prt_jktime datetime NULL COMMENT '交款时间',
  MODIFY COLUMN prt_jkflag varchar(30) NULL COMMENT '交款标志（即：也是收款员结算时间，每天上交财务科）',
  MODIFY COLUMN prt_confirmuser int(11) NULL COMMENT '核销人 (ALL NULL)',
  MODIFY COLUMN prt_confirmdate date NULL COMMENT '核销日期 (ALL NULL)',
  MODIFY COLUMN prt_confirmtime datetime NULL COMMENT '核销时间 (ALL NULL)',
  MODIFY COLUMN prt_confirmflag varchar(6) NULL COMMENT '核销标志 (ALL NULL)',
  MODIFY COLUMN prt_deliverflag varchar(90) NULL COMMENT '转交标志 (ALL NULL)',
  MODIFY COLUMN prt_title varchar(90) NULL COMMENT '标题 (ALL NULL)',
  MODIFY COLUMN prt_jk_dr varchar(57) NULL COMMENT 'Dhc_userjk指针',
  MODIFY COLUMN prt_comment1 varchar(300) NULL COMMENT '备用1 (ALL NULL)',
  MODIFY COLUMN prt_comment2 varchar(300) NULL COMMENT '备用2 (Almost NULL)',
  MODIFY COLUMN prt_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN prt_hospital_dr varchar(150) NULL COMMENT '医院指针→ods_his_ct_hospital.hosp_rowid（全2）',
  MODIFY COLUMN prt_yjrefreason_dr int(11) NULL COMMENT '拒付原因指针',
  MODIFY COLUMN prt_comment4 varchar(300) NULL COMMENT '备用4 (ALL NULL)',
  MODIFY COLUMN prt_currward_dr int(11) NULL COMMENT '当前病区指针',
  MODIFY COLUMN prt_currdept_dr int(11) NULL COMMENT '当前科室指针',
  MODIFY COLUMN prt_paidflag varchar(150) NULL COMMENT '已支付标志',
  MODIFY COLUMN prt_abortdate date NULL COMMENT '终止日期 (ALL NULL)',
  MODIFY COLUMN prt_aborttime datetime NULL COMMENT '终止时间 (ALL NULL)',
  MODIFY COLUMN prt_refundrcpt_dr int(11) NULL COMMENT '退款收据指针',
  MODIFY COLUMN prt_oldrcpt_dr int(11) NULL COMMENT '原收据 (Almost NULL)指针',
  MODIFY COLUMN prt_comment3 varchar(300) NULL COMMENT '备用3 (ALL NULL)',
  MODIFY COLUMN prt_transfer varchar(300) NULL COMMENT '转交信息 (ALL NULL)',
  MODIFY COLUMN prt_original varchar(150) NULL COMMENT '原始信息 (ALL NULL)';

-- ---------- ods_his_dhc_taritem ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 32 条
ALTER TABLE ods_his_dhc_taritem
  MODIFY COLUMN tari_code varchar(90) NULL COMMENT '收费项目代码',
  MODIFY COLUMN tari_desc varchar(450) NULL COMMENT '收费项目名称',
  MODIFY COLUMN tari_uom int(11) NULL COMMENT '收费项目单位',
  MODIFY COLUMN tari_subcate int(11) NULL COMMENT '收费项目分类',
  MODIFY COLUMN tari_acctcate int(11) NULL COMMENT '收费项目会计分类',
  MODIFY COLUMN tari_mrcate int(11) NULL COMMENT '病历首页费用分类',
  MODIFY COLUMN tari_startdate date NULL COMMENT '开始日期',
  MODIFY COLUMN tari_enddate date NULL COMMENT '结束日期',
  MODIFY COLUMN tari_externalcode varchar(900) NULL COMMENT '收费项目外部代码',
  MODIFY COLUMN tari_inpatcate int(11) NULL COMMENT '住院收据分类',
  MODIFY COLUMN tari_outpatcate int(11) NULL COMMENT '门诊收据分类',
  MODIFY COLUMN tari_emccate int(11) NULL COMMENT '经济核算分类',
  MODIFY COLUMN tari_specialflag varchar(9) NULL COMMENT '特殊项目标志',
  MODIFY COLUMN tari_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN tari_activeflag varchar(9) NULL COMMENT '启用标志',
  MODIFY COLUMN tari_engname varchar(300) NULL COMMENT '收费说明 (Almost NULL)',
  MODIFY COLUMN tari_chargebasis varchar(300) NULL COMMENT '计费依据编码',
  MODIFY COLUMN tari_mcnew varchar(300) NULL COMMENT '病历首页新分类',
  MODIFY COLUMN tari_itemcatdr int(11) NULL COMMENT '项目分类 (ALL NULL)指针（全19）',
  MODIFY COLUMN tari_connote varchar(3000) NULL COMMENT '收费内涵说明',
  MODIFY COLUMN tari_remark varchar(3000) NULL COMMENT '备注 (Almost NULL)',
  MODIFY COLUMN tari_exclude varchar(3000) NULL COMMENT '除外内容',
  MODIFY COLUMN tari_insucode varchar(300) NULL COMMENT '医保编码 (Almost NULL)',
  MODIFY COLUMN tari_price decimal(18, 4) NULL COMMENT '价格 (ALL NULL)',
  MODIFY COLUMN tari_alterprice1 decimal(18, 4) NULL COMMENT '辅助价格1 (ALL NULL)',
  MODIFY COLUMN tari_alterprice2 decimal(18, 4) NULL COMMENT '辅助价格2 (ALL NULL)',
  MODIFY COLUMN tari_insuname varchar(300) NULL COMMENT '医保名称 (ALL NULL)',
  MODIFY COLUMN tari_createuser varchar(300) NULL COMMENT '创建人 (ALL NULL)',
  MODIFY COLUMN tari_createdate varchar(300) NULL COMMENT '创建日期 (ALL NULL)',
  MODIFY COLUMN tari_createtime varchar(300) NULL COMMENT '创建时间 (ALL NULL)',
  MODIFY COLUMN tari_taxcode varchar(3000) NULL COMMENT '税码 (ALL NULL)',
  MODIFY COLUMN tari_taxrate varchar(90) NULL COMMENT '税率 (ALL NULL)';

-- ---------- ods_his_dhc_taritemprice ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 17 条
ALTER TABLE ods_his_dhc_taritemprice
  MODIFY COLUMN TP_TARI_ParRef int(11) NULL COMMENT '收费项目指针  DHC_TarItem',
  MODIFY COLUMN TP_ChildSub double NULL COMMENT '收费项目价格指针',
  MODIFY COLUMN TP_StartDate date NULL COMMENT '价格有效日期',
  MODIFY COLUMN TP_EndDate date NULL COMMENT '价格有效日期 (Almost NULL)',
  MODIFY COLUMN TP_Price double NULL COMMENT '标准价格',
  MODIFY COLUMN TP_LimitedPrice double NULL COMMENT '病人最高记账限价 (ALL NULL)',
  MODIFY COLUMN TP_PayorRate double NULL COMMENT '病人记账比例 (ALL NULL)',
  MODIFY COLUMN TP_UpdateUser int(11) NULL COMMENT '调价人',
  MODIFY COLUMN TP_UpdateDate date NULL COMMENT '调价日期',
  MODIFY COLUMN TP_UpdateTime datetime NULL COMMENT '调价时间',
  MODIFY COLUMN TP_AdjustNo varchar(180) NULL COMMENT '调价单号',
  MODIFY COLUMN TP_DiscRate double NULL COMMENT '病人折扣比例 (ALL NULL)',
  MODIFY COLUMN TP_PatInsType int(11) NULL COMMENT '病人保险类型  PAC_AdmReason（全1）',
  MODIFY COLUMN TP_AlterPrice1 double NULL COMMENT '辅助价格 (ALL NULL)',
  MODIFY COLUMN TP_AlterPrice2 double NULL COMMENT '辅助价格 (ALL NULL)',
  MODIFY COLUMN TP_RowId varchar(1524) NOT NULL COMMENT '主键',
  MODIFY COLUMN TP_Hospital_DR int(11) NULL COMMENT '医院指针→ods_his_ct_hospital.hosp_rowid';

-- ---------- ods_his_ar_rcptalloc ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 29 条
ALTER TABLE ods_his_ar_rcptalloc
  MODIFY COLUMN arral_rowid varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN arral_bill_dr int(11) NULL COMMENT 'arral外键 (ALL NULL)指针',
  MODIFY COLUMN arral_payamt decimal(10, 0) NULL COMMENT '支付金额',
  MODIFY COLUMN arral_admission_dr int(11) NULL COMMENT '就诊指针',
  MODIFY COLUMN arral_transact_dr varchar(270) NULL COMMENT 'arral外键 (ALL NULL)指针',
  MODIFY COLUMN arral_alloccode_dr varchar(270) NULL COMMENT 'arral外键 (ALL NULL)指针',
  MODIFY COLUMN arral_deposit_dr int(11) NULL COMMENT '押金指针（全1）',
  MODIFY COLUMN arral_discrate decimal(10, 0) NULL COMMENT '折扣率（全0）',
  MODIFY COLUMN arral_paymode_dr int(11) NULL COMMENT 'arral外键 (ALL NULL)指针',
  MODIFY COLUMN arral_cmcbank_dr int(11) NULL COMMENT 'arral外键 (ALL NULL)指针',
  MODIFY COLUMN arral_arpbil_dr int(11) NULL COMMENT '账单指针',
  MODIFY COLUMN arral_arrca_dr varchar(2286) NULL COMMENT 'arral外键 (ALL NULL)指针',
  MODIFY COLUMN arral_updateuser_dr int(11) NULL COMMENT 'arral外键 (ALL NULL)指针',
  MODIFY COLUMN arral_refundreason_dr int(11) NULL COMMENT 'arral外键 (ALL NULL)指针',
  MODIFY COLUMN arral_arrcp_parref int(11) NULL COMMENT '收据父级引用',
  MODIFY COLUMN arral_childsub int(11) NULL COMMENT '子序号（全1）',
  MODIFY COLUMN arral_discamt decimal(10, 0) NULL COMMENT '折扣金额 (ALL NULL)',
  MODIFY COLUMN arral_prevbal decimal(10, 0) NULL COMMENT '上期余额 (ALL NULL)',
  MODIFY COLUMN arral_1stpayflag varchar(27) NULL COMMENT '首次支付标志 (ALL NULL)',
  MODIFY COLUMN arral_docfeeflag varchar(27) NULL COMMENT '医生费用标志 (ALL NULL)',
  MODIFY COLUMN arral_glbatchno varchar(90) NULL COMMENT '总账批次号 (ALL NULL)',
  MODIFY COLUMN arral_rcflag varchar(27) NULL COMMENT '收据标志 (ALL NULL)',
  MODIFY COLUMN arral_roundamt decimal(10, 0) NULL COMMENT '取整金额 (ALL NULL)',
  MODIFY COLUMN arral_updatedate date NULL COMMENT '更新日期 (ALL NULL)',
  MODIFY COLUMN arral_updatetime datetime NULL COMMENT '更新时间 (ALL NULL)',
  MODIFY COLUMN arral_reasonoverpay varchar(270) NULL COMMENT '多付原因 (ALL NULL)',
  MODIFY COLUMN arral_overpayflag varchar(27) NULL COMMENT '多付标志 (ALL NULL)',
  MODIFY COLUMN arral_recoupflag varchar(27) NULL COMMENT '收回标志 (ALL NULL)',
  MODIFY COLUMN arral_refundno varchar(270) NULL COMMENT '退款单号 (ALL NULL)';

-- ---------- ods_his_ar_rcptpaymode ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 40 条
ALTER TABLE ods_his_ar_rcptpaymode
  MODIFY COLUMN paym_rowid varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN paym_paymode_dr int(11) NULL COMMENT '支付方式指针→ods_his_ct_paymode.CTPM_RowId',
  MODIFY COLUMN paym_cmbank_dr int(11) NULL COMMENT 'paym外键 (ALL NULL)指针',
  MODIFY COLUMN paym_amt decimal(20, 4) NULL COMMENT '支付金额',
  MODIFY COLUMN paym_cardchequeno varchar(270) NULL COMMENT '卡/支票号 (Almost NULL)',
  MODIFY COLUMN paym_currency_dr int(11) NULL COMMENT '币种 (ALL NULL)指针',
  MODIFY COLUMN paym_card_dr int(11) NULL COMMENT 'paym外键 (ALL NULL)指针',
  MODIFY COLUMN paym_credcardpaym_dr int(11) NULL COMMENT 'paym外键 (ALL NULL)指针',
  MODIFY COLUMN paym_glbatch_dr int(11) NULL COMMENT 'paym外键 (ALL NULL)指针',
  MODIFY COLUMN paym_governno varchar(270) NULL COMMENT '商保/单位名称',
  MODIFY COLUMN paym_branch varchar(270) NULL COMMENT '分支标志（全N）',
  MODIFY COLUMN paym_invloc_dr int(11) NULL COMMENT 'paym外键 (ALL NULL)指针',
  MODIFY COLUMN paym_cancelreason_dr int(11) NULL COMMENT 'paym外键 (ALL NULL)指针',
  MODIFY COLUMN paym_updateuser_dr int(11) NULL COMMENT 'paym外键 (ALL NULL)指针',
  MODIFY COLUMN paym_ctloc_dr int(11) NULL COMMENT 'paym外键 (ALL NULL)指针',
  MODIFY COLUMN paym_closeshift_dr int(11) NULL COMMENT 'paym外键 (ALL NULL)指针',
  MODIFY COLUMN paym_parref int(11) NULL COMMENT '父级引用',
  MODIFY COLUMN paym_childsub decimal(10, 0) NULL COMMENT '子序号',
  MODIFY COLUMN paym_authorcode varchar(270) NULL COMMENT '授权码 (ALL NULL)',
  MODIFY COLUMN paym_currencyamt decimal(20, 4) NULL COMMENT '币种金额 (ALL NULL)',
  MODIFY COLUMN paym_changeamount decimal(20, 4) NULL COMMENT '找零金额 (ALL NULL)',
  MODIFY COLUMN paym_chequedate date NULL COMMENT '支票日期 (ALL NULL)',
  MODIFY COLUMN paym_bankslipno varchar(270) NULL COMMENT '银行回单号 (ALL NULL)',
  MODIFY COLUMN paym_invalidflag varchar(27) NULL COMMENT '作废标志 (ALL NULL)',
  MODIFY COLUMN paym_reconcile varchar(27) NULL COMMENT '对账标志 (ALL NULL)',
  MODIFY COLUMN paym_invuser int(11) NULL COMMENT '开票人 (ALL NULL)',
  MODIFY COLUMN paym_invdate date NULL COMMENT '开票日期 (ALL NULL)',
  MODIFY COLUMN paym_invtime datetime NULL COMMENT '开票时间 (ALL NULL)',
  MODIFY COLUMN paym_invnotes varchar(450) NULL COMMENT '开票备注 (ALL NULL)',
  MODIFY COLUMN paym_drawer varchar(270) NULL COMMENT '出票人 (ALL NULL)',
  MODIFY COLUMN paym_cardexpirydate date NULL COMMENT '卡有效期 (ALL NULL)',
  MODIFY COLUMN paym_adddate date NULL COMMENT '创建日期 (ALL NULL)',
  MODIFY COLUMN paym_addtime datetime NULL COMMENT '创建时间 (ALL NULL)',
  MODIFY COLUMN paym_date date NULL COMMENT '业务日期 (ALL NULL)',
  MODIFY COLUMN paym_refundno varchar(270) NULL COMMENT '退款单号 (ALL NULL)',
  MODIFY COLUMN paym_updatedate date NULL COMMENT '更新日期 (ALL NULL)',
  MODIFY COLUMN paym_updatetime datetime NULL COMMENT '更新时间 (ALL NULL)',
  MODIFY COLUMN paym_cancelcomments string NULL COMMENT '作废说明 (ALL NULL)',
  MODIFY COLUMN paym_refundcomments string NULL COMMENT '退款说明 (ALL NULL)',
  MODIFY COLUMN paym_remarks string NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_ar_receipts ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 63 条
ALTER TABLE ods_his_ar_receipts
  MODIFY COLUMN arrcp_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN arrcp_papmi_dr int(11) NULL COMMENT '患者档案指针→ods_his_pa_patmas.PAPMI_RowId',
  MODIFY COLUMN arrcp_location_dr int(11) NULL COMMENT 'arrcp外键指针',
  MODIFY COLUMN arrcp_number varchar(270) NULL COMMENT '收据号 (Almost NULL)',
  MODIFY COLUMN arrcp_date date NULL COMMENT '收据日期',
  MODIFY COLUMN arrcp_payamount decimal(10, 0) NULL COMMENT '支付金额（全0） (Almost NULL)',
  MODIFY COLUMN arrcp_recvamt decimal(10, 0) NULL COMMENT '实收金额',
  MODIFY COLUMN arrcp_debtor_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_carddr_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_deposbank_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_commamt decimal(10, 0) NULL COMMENT '手续费金额',
  MODIFY COLUMN arrcp_discamt decimal(10, 0) NULL COMMENT '折扣金额（全0）',
  MODIFY COLUMN arrcp_discrate decimal(10, 0) NULL COMMENT '折扣率（全0）',
  MODIFY COLUMN arrcp_discount_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_finper_dr varchar(270) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_printcount decimal(10, 0) NULL COMMENT '打印次数（全0）',
  MODIFY COLUMN arrcp_unallocamt decimal(10, 0) NULL COMMENT '未分配金额（全0）',
  MODIFY COLUMN arrcp_adduserid int(11) NULL COMMENT '创建人ID',
  MODIFY COLUMN arrcp_adddate date NULL COMMENT '创建日期',
  MODIFY COLUMN arrcp_addtime datetime NULL COMMENT '创建时间',
  MODIFY COLUMN arrcp_paymode_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_locrcptno varchar(261) NULL COMMENT '地点收据号',
  MODIFY COLUMN arrcp_instype_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_glbatch_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_invaliduser_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_canceluser_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_cancelreceipt_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_cancelreason_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_acctclsauxinstype_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_addlocation_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_invlocation_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_refunduser_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_refundlocation_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_insassoc_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_refundreceipt_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_accountingperiod_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_sundrydebtor_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_closeshift_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_cancelaccountingperiod_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_refundreason_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_hospital_dr int(11) NULL COMMENT 'arrcp外键 (ALL NULL)指针',
  MODIFY COLUMN arrcp_payername varchar(360) NULL COMMENT '付款人姓名 (ALL NULL)',
  MODIFY COLUMN arrcp_chequeref varchar(180) NULL COMMENT '支票号 (ALL NULL)',
  MODIFY COLUMN arrcp_chequedate date NULL COMMENT '支票日期 (ALL NULL)',
  MODIFY COLUMN arrcp_crcardno varchar(144) NULL COMMENT '信用卡号 (ALL NULL)',
  MODIFY COLUMN arrcp_crexpdate date NULL COMMENT '信用卡有效期 (ALL NULL)',
  MODIFY COLUMN arrcp_cardauth varchar(90) NULL COMMENT '信用卡授权号 (ALL NULL)',
  MODIFY COLUMN arrcp_status varchar(9) NULL COMMENT '收据状态 (ALL NULL)',
  MODIFY COLUMN arrcp_rcflag varchar(27) NULL COMMENT '收据标志 (ALL NULL)',
  MODIFY COLUMN arrcp_invalidflag varchar(27) NULL COMMENT '作废标志 (ALL NULL)',
  MODIFY COLUMN arrcp_invalidamt decimal(10, 0) NULL COMMENT '作废金额 (ALL NULL)',
  MODIFY COLUMN arrcp_invaliddate date NULL COMMENT '作废日期 (ALL NULL)',
  MODIFY COLUMN arrcp_invalidtime datetime NULL COMMENT '作废时间 (ALL NULL)',
  MODIFY COLUMN arrcp_exppaydate date NULL COMMENT '预计支付日期 (ALL NULL)',
  MODIFY COLUMN arrcp_refunddate date NULL COMMENT '退款日期 (ALL NULL)',
  MODIFY COLUMN arrcp_refundtime datetime NULL COMMENT '退款时间 (ALL NULL)',
  MODIFY COLUMN arrcp_includedinbankrun varchar(27) NULL COMMENT '纳入银行流水标志 (ALL NULL)',
  MODIFY COLUMN arrcp_overpaymentflag varchar(27) NULL COMMENT '多付标志 (ALL NULL)',
  MODIFY COLUMN arrcp_batchno varchar(270) NULL COMMENT '批次号 (ALL NULL)',
  MODIFY COLUMN arrcp_originalpayamount decimal(10, 0) NULL COMMENT '原支付金额 (ALL NULL)',
  MODIFY COLUMN arrcp_cancelcomments string NULL COMMENT '作废说明 (ALL NULL)',
  MODIFY COLUMN arrcp_refundcomments string NULL COMMENT '退款说明 (ALL NULL)',
  MODIFY COLUMN arrcp_remarks string NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_arc_itemcatrecloc ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 14 条
ALTER TABLE ods_his_arc_itemcatrecloc
  MODIFY COLUMN rl_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN rl_function varchar(30) NULL COMMENT '功能（全Execute）',
  MODIFY COLUMN rl_ordloc_dr int(11) NULL COMMENT '开单地点指针',
  MODIFY COLUMN rl_recloc_dr int(11) NULL COMMENT '执行地点指针',
  MODIFY COLUMN rl_defaultflag varchar(9) NULL COMMENT '默认标志',
  MODIFY COLUMN rl_cthospitaldr int(11) NULL COMMENT '医院 (Almost NULL)指针（全2）',
  MODIFY COLUMN rl_datefrom date NULL COMMENT '开始日期',
  MODIFY COLUMN rl_dateto date NULL COMMENT '结束日期',
  MODIFY COLUMN rl_orderpriority_dr int(11) NULL COMMENT 'rl外键 (ALL NULL)指针',
  MODIFY COLUMN rl_parref int(11) NULL COMMENT '父级引用',
  MODIFY COLUMN rl_childsub decimal(18, 4) NULL COMMENT '子序号',
  MODIFY COLUMN rl_timefrom datetime NULL COMMENT '开始时间 (ALL NULL)',
  MODIFY COLUMN rl_timeto datetime NULL COMMENT '结束时间 (ALL NULL)',
  MODIFY COLUMN rl_daysoftheweek varchar(90) NULL COMMENT '星期 (ALL NULL)';

-- ---------- ods_his_arc_itmrecloc ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 14 条
ALTER TABLE ods_his_arc_itmrecloc
  MODIFY COLUMN arcrl_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN arcrl_ordloc_dr int(11) NULL COMMENT '开单地点指针',
  MODIFY COLUMN arcrl_recloc_dr int(11) NULL COMMENT '执行地点指针',
  MODIFY COLUMN arcrl_function varchar(30) NULL COMMENT '功能（全Execute）',
  MODIFY COLUMN arcrl_defaultflag varchar(9) NULL COMMENT '默认标志',
  MODIFY COLUMN arcrl_timeto datetime NULL COMMENT '结束时间（全1970-01-01 00:00:00） (Almost NULL)',
  MODIFY COLUMN arcrl_datefrom date NULL COMMENT '开始日期',
  MODIFY COLUMN arcrl_dateto date NULL COMMENT '结束日期',
  MODIFY COLUMN arcrl_orderpriority_dr int(11) NULL COMMENT '优先级 (Almost NULL)指针（全3）',
  MODIFY COLUMN arcrl_arcimsub decimal(18, 4) NULL COMMENT '项目下标',
  MODIFY COLUMN arcrl_subscript decimal(18, 4) NULL COMMENT '下标',
  MODIFY COLUMN arcrl_timefrom datetime NULL COMMENT '开始时间 (ALL NULL)',
  MODIFY COLUMN arcrl_cthospitaldr int(11) NULL COMMENT '医院 (ALL NULL)指针',
  MODIFY COLUMN arcrl_daysoftheweek varchar(90) NULL COMMENT '星期 (ALL NULL)';

-- ---------- ods_his_arc_sktinfo ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_arc_sktinfo
  MODIFY COLUMN SKT_ROWID bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN SKT_ARCIM_DR varchar(762) NULL COMMENT '项目指针',
  MODIFY COLUMN SKT_REARCIM_DR varchar(762) NULL COMMENT '项目指针';

-- ---------- ods_his_dhc_arcitemaut ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 17 条
ALTER TABLE ods_his_dhc_arcitemaut
  MODIFY COLUMN AUT_RowID varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN AUT_Relation varchar(90) NULL COMMENT '关联关系',
  MODIFY COLUMN AUT_Type varchar(15) NULL COMMENT '授权类型',
  MODIFY COLUMN AUT_Operate varchar(90) NULL COMMENT '操作符',
  MODIFY COLUMN AUT_Pointer varchar(90) NULL COMMENT '授权指针',
  MODIFY COLUMN AUT_Deptdr int(11) NULL COMMENT 'AUT外键 (ALL NULL)指针',
  MODIFY COLUMN AUT_AddUser_Dr int(11) NULL COMMENT 'AUT外键指针',
  MODIFY COLUMN AUT_AUT_Dr varchar(762) NULL COMMENT 'AUT外键 (ALL NULL)指针',
  MODIFY COLUMN AUT_Childsub double NULL COMMENT '子序号',
  MODIFY COLUMN AUT_ARCIMSubscript double NULL COMMENT '项目下标',
  MODIFY COLUMN AUT_ARCIMVersion double NULL COMMENT '项目版本（全1）',
  MODIFY COLUMN AUT_Qty double NULL COMMENT '数量 (ALL NULL)',
  MODIFY COLUMN AUT_Reason varchar(90) NULL COMMENT '原因 (ALL NULL)',
  MODIFY COLUMN AUT_Date date NULL COMMENT '日期 (ALL NULL)',
  MODIFY COLUMN AUT_Time datetime NULL COMMENT '时间 (ALL NULL)',
  MODIFY COLUMN AUT_Manage varchar(150) NULL COMMENT '管理信息 (ALL NULL)',
  MODIFY COLUMN AUT_ConQty double NULL COMMENT '合并数量 (ALL NULL)';

-- ---------- ods_his_dhc_billconinv ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_dhc_billconinv
  MODIFY COLUMN dhcbci_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN dhcbci_invdr varchar(450) NULL COMMENT '发票ID',
  MODIFY COLUMN dhcbci_patbilldr varchar(450) NULL COMMENT '患者账单ID',
  MODIFY COLUMN dhcbci_admdr varchar(450) NULL COMMENT '就诊ID';

-- ---------- ods_his_dhc_marktype ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_marktype
  MODIFY COLUMN MT_Rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN MT_Code varchar(90) NULL COMMENT '定价规则编码',
  MODIFY COLUMN MT_Desc varchar(90) NULL COMMENT '定价规则描述',
  MODIFY COLUMN MT_ZbFlag varchar(27) NULL COMMENT '招标标志（全Y）',
  MODIFY COLUMN MT_UseFlag varchar(27) NULL COMMENT '使用标志（全Y）',
  MODIFY COLUMN MT_Type varchar(72) NULL COMMENT '定价类型';

-- ---------- ods_his_dhc_orderlinktar ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_dhc_orderlinktar
  MODIFY COLUMN OLT_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN OLT_ARCIM_DR string NULL COMMENT '医嘱项目指针',
  MODIFY COLUMN OLT_Tariff_DR int(11) NULL COMMENT '费用项目指针',
  MODIFY COLUMN OLT_Qty double NULL COMMENT '计费数量',
  MODIFY COLUMN OLT_StartDate date NULL COMMENT '关联生效开始日期',
  MODIFY COLUMN OLT_EndDate date NULL COMMENT '关联生效结束日期',
  MODIFY COLUMN OLT_BascPriceFlag varchar(18) NULL COMMENT '基础价格标志',
  MODIFY COLUMN OLT_BillOnceFlag varchar(18) NULL COMMENT '一次性计费标志',
  MODIFY COLUMN OLT_Inst_DR int(11) NULL COMMENT '医嘱用法 (ALL NULL)指针',
  MODIFY COLUMN OLT_Priority_DR int(11) NULL COMMENT '医嘱优先级 (ALL NULL)指针';

-- ---------- ods_his_dhc_tarac ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_dhc_tarac
  MODIFY COLUMN tartac_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN tartac_code varchar(270) NULL COMMENT '会计大类代码',
  MODIFY COLUMN tartac_desc varchar(270) NULL COMMENT '会计大类描述';

-- ---------- ods_his_dhc_taracctcate ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_dhc_taracctcate
  MODIFY COLUMN tarac_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN tarac_code varchar(90) NULL COMMENT '会计分类代码',
  MODIFY COLUMN tarac_desc varchar(90) NULL COMMENT '会计分类描述',
  MODIFY COLUMN tarac_tartac_dr int(11) NULL COMMENT '会计大类指针';

-- ---------- ods_his_dhc_tarcate ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_dhc_tarcate
  MODIFY COLUMN TARC_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN TARC_Code varchar(180) NULL COMMENT '收费大类代码',
  MODIFY COLUMN TARC_Desc varchar(180) NULL COMMENT '收费大类描述';

-- ---------- ods_his_dhc_taric ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_dhc_taric
  MODIFY COLUMN tartic_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN tartic_code varchar(270) NULL COMMENT '住院大类代码',
  MODIFY COLUMN tartic_desc varchar(270) NULL COMMENT '住院大类描述';

-- ---------- ods_his_dhc_tarinpatcate ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_dhc_tarinpatcate
  MODIFY COLUMN taric_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN taric_code varchar(90) NULL COMMENT '住院分类代码',
  MODIFY COLUMN taric_desc varchar(90) NULL COMMENT '住院分类描述',
  MODIFY COLUMN taric_tartic_dr int(11) NULL COMMENT '住院大类指针';

-- ---------- ods_his_dhc_taritemalias ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_dhc_taritemalias
  MODIFY COLUMN TIA_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN TIA_TARI_DR int(11) NULL COMMENT '收费项目指针',
  MODIFY COLUMN TIA_Desc string NULL COMMENT '收费项目名称',
  MODIFY COLUMN TIA_Alias string NULL COMMENT '收费项目别名';

-- ---------- ods_his_dhc_tarmrcate ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_dhc_tarmrcate
  MODIFY COLUMN tarmc_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN tarmc_code varchar(90) NULL COMMENT '病案分类代码',
  MODIFY COLUMN tarmc_desc varchar(90) NULL COMMENT '病案分类描述',
  MODIFY COLUMN tarmc_tartmc_dr int(11) NULL COMMENT '病案大类指针';

-- ---------- ods_his_dhc_taroc ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_dhc_taroc
  MODIFY COLUMN tartoc_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN tartoc_code varchar(90) NULL COMMENT '门诊大类代码',
  MODIFY COLUMN tartoc_desc varchar(90) NULL COMMENT '门诊大类描述';

-- ---------- ods_his_dhc_taroutpatcate ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_dhc_taroutpatcate
  MODIFY COLUMN taroc_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN taroc_code varchar(90) NULL COMMENT '门诊分类代码',
  MODIFY COLUMN taroc_desc varchar(90) NULL COMMENT '门诊分类描述',
  MODIFY COLUMN taroc_tartoc_dr int(11) NULL COMMENT '门诊大类指针';

-- ---------- ods_his_dhc_tarsubcate ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_dhc_tarsubcate
  MODIFY COLUMN TARSC_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN TARSC_Code varchar(180) NULL COMMENT '收费子类代码',
  MODIFY COLUMN TARSC_Desc varchar(180) NULL COMMENT '收费子类描述',
  MODIFY COLUMN TARSC_TARC_DR int(11) NULL COMMENT '收费大类指针';

-- ---------- ods_his_tarmrcate ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_tarmrcate
  MODIFY COLUMN tarmc_rowid bigint(20) NOT NULL COMMENT '主键 (ALL NULL)',
  MODIFY COLUMN tarmc_code varchar(90) NULL COMMENT '病案分类代码 (ALL NULL)',
  MODIFY COLUMN tarmc_desc varchar(90) NULL COMMENT '病案分类描述 (ALL NULL)',
  MODIFY COLUMN tarmc_tartmc_dr int(11) NULL COMMENT '病案大类 (ALL NULL)指针';

-- ---------- ods_his_arc_itmmast ----------
-- 来源：E4值语义增量；表注释：医嘱项；本段语句 30 条
ALTER TABLE ods_his_arc_itmmast
  MODIFY COLUMN arcim_profileflg varchar(9) COMMENT '标志',
  MODIFY COLUMN arcim_effdatetime varchar(765) COMMENT '生效日期时间',
  MODIFY COLUMN arcim_effdate date COMMENT '生效日期',
  MODIFY COLUMN arcim_efftime datetime COMMENT '生效时间',
  MODIFY COLUMN arcim_chgdispflg varchar(21) COMMENT '收费发放标志',
  MODIFY COLUMN arcim_chgpostflg varchar(48) COMMENT '收费记账标志',
  MODIFY COLUMN arcim_submasflg varchar(9) COMMENT '子目录标志',
  MODIFY COLUMN arcim_effdateto date COMMENT '生效截止日期',
  MODIFY COLUMN arcim_updatedate date COMMENT '更新日期',
  MODIFY COLUMN arcim_updatetime datetime COMMENT '更新时间',
  MODIFY COLUMN arcim_genericdesc varchar(765) COMMENT '通用名描述',
  MODIFY COLUMN arcim_abbrev varchar(240) COMMENT '医嘱项简称',
  MODIFY COLUMN arcim_chgunitfact decimal(18, 4) COMMENT '收费单位换算系数',
  MODIFY COLUMN arcim_glposttoorderdept varchar(9) COMMENT '记账至开单科室标志',
  MODIFY COLUMN arcim_servmaterial varchar(24) COMMENT '服务物资标志',
  MODIFY COLUMN arcim_orderonitsown varchar(9) COMMENT '可独立下单标志',
  MODIFY COLUMN arcim_updateuser int(11) COMMENT '更新用户ID',
  MODIFY COLUMN arcim_alloworderwostockcheck varchar(9) COMMENT '无库存检查下单标志',
  MODIFY COLUMN arcim_useodbcforword varchar(9) COMMENT 'ODBC文字处理标志',
  MODIFY COLUMN arcim_displaycumulative varchar(9) COMMENT '累计显示标志',
  MODIFY COLUMN arcim_chgorderperhour varchar(9) COMMENT '按小时收费医嘱标志',
  MODIFY COLUMN arcim_deceasedpatientsonly varchar(9) COMMENT '仅已故患者标志',
  MODIFY COLUMN arcim_text1 varchar(150) COMMENT '文本字段1',
  MODIFY COLUMN arcim_restrictem varchar(9) COMMENT '急诊限制标志',
  MODIFY COLUMN arcim_restrictip varchar(9) COMMENT '住院限制标志',
  MODIFY COLUMN arcim_restrictop varchar(9) COMMENT '门诊限制标志',
  MODIFY COLUMN arcim_restricthp varchar(9) COMMENT '限制标志',
  MODIFY COLUMN arcim_oemessage string COMMENT '医嘱提示信息',
  MODIFY COLUMN arcim_subscript bigint(20) COMMENT '序号',
  MODIFY COLUMN arcim_version decimal(18, 4) COMMENT '版本号';

-- ---------- ods_his_arc_itmmast ----------
-- 来源：已做工作表注释建议.xlsx 并入（2026-12-02）；本段语句 14 条
ALTER TABLE ods_his_arc_itmmast
  MODIFY COLUMN arcim_rowid varchar(762) NOT NULL COMMENT '医嘱项目录ID（复合键：项目ID||子序号）',
  MODIFY COLUMN arcim_code varchar(300) NULL COMMENT '院内项目编码',
  MODIFY COLUMN arcim_desc varchar(660) NULL COMMENT '项目名称',
  MODIFY COLUMN arcim_billsub_dr varchar(762) NULL COMMENT '外键指针→ods_his_arc_billsub.arcsg_rowid',
  MODIFY COLUMN arcim_itemcat_dr int(11) NULL COMMENT '外键指针→ods_his_arc_itemcat.arcic_rowid',
  MODIFY COLUMN arcim_phcdf_dr varchar(762) NULL COMMENT '外键指针（复合键）',
  MODIFY COLUMN arcim_servicegroup_dr int(11) NULL COMMENT '服务组指针',
  MODIFY COLUMN arcim_billinguom_dr int(11) NULL COMMENT '计费单位指针',
  MODIFY COLUMN arcim_generic_dr int(11) NULL COMMENT '外键指针→ods_his_phc_generic.phcge_rowid',
  MODIFY COLUMN arcim_defpriority_dr int(11) NULL COMMENT '默认优先级指针',
  MODIFY COLUMN arcim_processingnotes varchar(900) NULL COMMENT '处理注意事项',
  MODIFY COLUMN arcim_sensitive varchar(9) NULL COMMENT '紧急处理标志',
  MODIFY COLUMN arcim_sensitiveorder varchar(9) NULL COMMENT '贵重药标志',
  MODIFY COLUMN arcim_maxqty decimal(18, 4) NULL COMMENT '医嘱最大量，一次开医嘱过程中剂量*频次*疗程算出的基本数量，';

-- ============================================================
-- 2026-12-04 缺口字段注释补充 · 价表收费与项目目录（51 条）
-- 来源：ods_his缺口字段注释底稿_20261204.xlsx（绿/黄档；红档未落）
-- 说明：仅新增缺口列，未覆盖已有语句；执行权在 DBA
-- ============================================================

-- ---------- ods_his_arc_itmmast（51 条） ----------
ALTER TABLE ods_his_arc_itmmast
  MODIFY COLUMN arcim_dosetype varchar(30) NULL COMMENT '剂型',
  MODIFY COLUMN arcim_chgcost decimal(18, 4) NULL COMMENT '单位成本',
  MODIFY COLUMN arcim_minamt decimal(18, 4) NULL COMMENT '最小金额',
  MODIFY COLUMN arcim_maxamt decimal(18, 4) NULL COMMENT '最大金额',
  MODIFY COLUMN arcim_timedepflg varchar(9) NULL COMMENT '时间依赖标志',
  MODIFY COLUMN arcim_stdamt decimal(18, 4) NULL COMMENT '标准金额',
  MODIFY COLUMN arcim_days decimal(18, 4) NULL COMMENT '天数',
  MODIFY COLUMN arcim_billdescription varchar(96) NULL COMMENT '账单描述',
  MODIFY COLUMN arcim_servcat_dr int(11) NULL COMMENT '服务种类',
  MODIFY COLUMN arcim_servtax_dr int(11) NULL COMMENT '服务税',
  MODIFY COLUMN arcim_typeaamt decimal(18, 4) NULL COMMENT 'A类金额',
  MODIFY COLUMN arcim_typebamt decimal(18, 4) NULL COMMENT 'B类金额',
  MODIFY COLUMN arcim_p1chgfact decimal(18, 4) NULL COMMENT '第1期收费系数',
  MODIFY COLUMN arcim_p1stdaddamt decimal(18, 4) NULL COMMENT '第1期标准附加金额',
  MODIFY COLUMN arcim_p1typaaddamt decimal(18, 4) NULL COMMENT '第1期A类附加金额',
  MODIFY COLUMN arcim_p1typbaddamt decimal(18, 4) NULL COMMENT '第1期B类附加金额',
  MODIFY COLUMN arcim_p2chgfact decimal(18, 4) NULL COMMENT '第2期收费系数',
  MODIFY COLUMN arcim_p2stdaddamt decimal(18, 4) NULL COMMENT '第2期标准附加金额',
  MODIFY COLUMN arcim_p2typaaddamt decimal(18, 4) NULL COMMENT '第2期A类附加金额',
  MODIFY COLUMN arcim_p2typbaddamt decimal(18, 4) NULL COMMENT '第2期B类附加金额',
  MODIFY COLUMN arcim_p3chgfact decimal(18, 4) NULL COMMENT '第3期收费系数',
  MODIFY COLUMN arcim_p3stdaddamt decimal(18, 4) NULL COMMENT '第3期标准附加金额',
  MODIFY COLUMN arcim_p3typaaddamt decimal(18, 4) NULL COMMENT '第3期A类附加金额',
  MODIFY COLUMN arcim_p3typbaddamt decimal(18, 4) NULL COMMENT '第3期B类附加金额',
  MODIFY COLUMN arcim_p4chgfact decimal(18, 4) NULL COMMENT '第4期收费标志',
  MODIFY COLUMN arcim_p4stdaddamt decimal(18, 4) NULL COMMENT '第4期标准附加金额',
  MODIFY COLUMN arcim_p4typaaddamt decimal(18, 4) NULL COMMENT '第4期A类附加金额',
  MODIFY COLUMN arcim_p4typbaddamt decimal(18, 4) NULL COMMENT '第4期B类附加金额',
  MODIFY COLUMN arcim_chgminamt decimal(18, 4) NULL COMMENT '最小金额',
  MODIFY COLUMN arcim_chgmaxamt decimal(18, 4) NULL COMMENT '最大金额',
  MODIFY COLUMN arcim_inscodesc varchar(360) NULL COMMENT '保险公司描述',
  MODIFY COLUMN arcim_billbodyp_dr int(11) NULL COMMENT '身体部位',
  MODIFY COLUMN arcim_incsource_dr int(11) NULL COMMENT '收入来源',
  MODIFY COLUMN arcim_ricetype_dr int(11) NULL COMMENT '饮食浓度',
  MODIFY COLUMN arcim_mealtype_dr int(11) NULL COMMENT '饮食进餐时间',
  MODIFY COLUMN arcim_minutes varchar(765) NULL COMMENT '分钟',
  MODIFY COLUMN arcim_wordtemplate varchar(765) NULL COMMENT 'Word模板',
  MODIFY COLUMN arcim_derfeerules_dr int(11) NULL COMMENT '收费规定',
  MODIFY COLUMN arcim_rangefrom varchar(765) NULL COMMENT '范围从',
  MODIFY COLUMN arcim_rangeto varchar(765) NULL COMMENT '范围到',
  MODIFY COLUMN arcim_dosecalcformula varchar(57) NULL COMMENT '剂量计算公式',
  MODIFY COLUMN arcim_observationgroup_dr int(11) NULL COMMENT '观察组',
  MODIFY COLUMN arcim_hl7resulttype varchar(48) NULL COMMENT 'HL7结果类型',
  MODIFY COLUMN arcim_pricecostonordering varchar(99) NULL COMMENT '定价和花费',
  MODIFY COLUMN arcim_payoricdgroup_dr int(11) NULL COMMENT '付费方ICD组',
  MODIFY COLUMN arcim_authorisingclinician varchar(765) NULL COMMENT '授权医师',
  MODIFY COLUMN arcim_uom_dr int(11) NULL COMMENT '单位',
  MODIFY COLUMN arcim_text2 varchar(150) NULL COMMENT '项目文本',
  MODIFY COLUMN arcim_text3 varchar(150) NULL COMMENT '项目文本',
  MODIFY COLUMN arcim_text4 varchar(150) NULL COMMENT '项目文本',
  MODIFY COLUMN arcim_text5 varchar(150) NULL COMMENT '项目文本';
