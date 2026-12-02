-- ============================================================
-- 医嘱 · 注释 DDL
-- 说明：本文件是该分类下注释 DDL 的归位载体，后续增量按
--       docs/03_SQL编写标准.md 追加到本文件。
-- 包含表（15）：ods_his_oec_ordertype、ods_his_oec_priority、ods_his_dhc_oe_ordexec、ods_his_dhc_oe_orditem、ods_his_dhc_userfavitems、ods_his_oe_ordexec、ods_his_oe_ordstatus、ods_his_oec_bodysite、ods_his_oec_ordcatrecloc、ods_his_oec_order_adminstatus、ods_his_oec_ordercategory、ods_his_oec_orderstatus、ods_his_oe_orditem、ods_his_oe_order、ods_his_oe_orditem
-- 列注释语句：276 条
-- 归并来源：data/sheets/医嘱.csv（2026-12-02 人工审定回填全量重建）；已做工作表注释建议.xlsx 并入（2026-12-02，缺口表补全）
-- ============================================================

-- ---------- ods_his_oec_ordertype ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_oec_ordertype
  MODIFY COLUMN typ_code varchar(45) NULL COMMENT '代码',
  MODIFY COLUMN typ_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN typ_desc varchar(660) NULL COMMENT '医嘱类型描述';

-- ---------- ods_his_oec_priority ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_oec_priority
  MODIFY COLUMN oecpr_code varchar(45) NULL COMMENT '代码',
  MODIFY COLUMN oecpr_desc varchar(660) NULL COMMENT '描述',
  MODIFY COLUMN oecpr_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN oecpr_priority varchar(90) NULL COMMENT '优先级（全0）',
  MODIFY COLUMN oecpr_color varchar(90) NULL COMMENT '颜色标识 (ALL NULL)';

-- ---------- ods_his_dhc_oe_ordexec ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 30 条
ALTER TABLE ods_his_dhc_oe_ordexec
  MODIFY COLUMN dhcore_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN dhcore_ctloc_dr varchar(300) NULL COMMENT '执行科室指针→ods_his_ct_loc.ctloc_rowid',
  MODIFY COLUMN dhcore_oeore_dr varchar(300) NULL COMMENT '医嘱执行主表指针',
  MODIFY COLUMN dhcore_oeore_date date NULL COMMENT '医嘱执行日期',
  MODIFY COLUMN dhcore_querycode varchar(60) NULL COMMENT '单据代码',
  MODIFY COLUMN dhcore_oeore_time datetime NULL COMMENT '医嘱时间',
  MODIFY COLUMN dhcore_ssuser_dr varchar(300) NULL COMMENT '执行用户指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN dhcore_printed varchar(180) NULL COMMENT '打印标志 (ALL NULL)',
  MODIFY COLUMN dhcore_ward_dr varchar(300) NULL COMMENT '病区 (ALL NULL)指针→ods_his_pac_ward.ward_rowid',
  MODIFY COLUMN dhcore_group varchar(180) NULL COMMENT '分组 (ALL NULL)',
  MODIFY COLUMN dhcore_seatno varchar(120) NULL COMMENT '座位号 (ALL NULL)',
  MODIFY COLUMN dhcore_oeori_dr varchar(300) NULL COMMENT '医嘱项 (ALL NULL)指针→ods_his_oe_orditem.OEORI_RowId',
  MODIFY COLUMN dhcore_speccolluser varchar(300) NULL COMMENT '特殊采集用户 (ALL NULL)',
  MODIFY COLUMN dhcore_speccolldate date NULL COMMENT '特殊采集日期 (ALL NULL)',
  MODIFY COLUMN dhcore_speccolltime datetime NULL COMMENT '特殊采集时间 (ALL NULL)',
  MODIFY COLUMN dhcore_printuser_dr varchar(300) NULL COMMENT '打印用户 (ALL NULL)指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN dhcore_printdate date NULL COMMENT '打印日期 (ALL NULL)',
  MODIFY COLUMN dhcore_printtime datetime NULL COMMENT '打印时间 (ALL NULL)',
  MODIFY COLUMN dhcore_audituser_dr varchar(300) NULL COMMENT '审核用户 (ALL NULL)指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN dhcore_auditdate date NULL COMMENT '审核日期 (ALL NULL)',
  MODIFY COLUMN dhcore_audittime datetime NULL COMMENT '审核时间 (ALL NULL)',
  MODIFY COLUMN dhcore_medunitcareprov_dr varchar(300) NULL COMMENT '医疗单元负责人 (ALL NULL)指针→ods_his_ct_careprov.ctpcp_rowid',
  MODIFY COLUMN dhcore_peimedical varchar(18) NULL COMMENT '医保审核标志 (ALL NULL)',
  MODIFY COLUMN dhcore_peimedicaluser_dr int(11) NULL COMMENT '医保审核人 (ALL NULL)指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN dhcore_peimedicaldate date NULL COMMENT '医保审核日期 (ALL NULL)',
  MODIFY COLUMN dhcore_peimedicaltime datetime NULL COMMENT '医保审核时间 (ALL NULL)',
  MODIFY COLUMN dhcore_hesmedical varchar(18) NULL COMMENT 'HIS审核标志 (ALL NULL)',
  MODIFY COLUMN dhcore_hesmedicaluser_dr int(11) NULL COMMENT 'HIS审核人 (ALL NULL)指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN dhcore_hesmedicalldate date NULL COMMENT 'HIS审核日期 (ALL NULL)',
  MODIFY COLUMN dhcore_hesmedicalltime datetime NULL COMMENT 'HIS审核时间 (ALL NULL)';

-- ---------- ods_his_dhc_oe_orditem ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 41 条
ALTER TABLE ods_his_dhc_oe_orditem
  MODIFY COLUMN DHCORI_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN DHCORI_OEORI_Dr string NULL COMMENT '医嘱项指针',
  MODIFY COLUMN DHCORI_SkinTestCtcp_Dr string NULL COMMENT '皮试结果登记人指针→ods_his_ct_careprov.ctpcp_rowid',
  MODIFY COLUMN DHCORI_SkinTestDate date NULL COMMENT '皮试结果日期',
  MODIFY COLUMN DHCORI_SkinTestTime datetime NULL COMMENT '皮试结果时间',
  MODIFY COLUMN DHCORI_PAALG_Dr string NULL COMMENT '过敏记录 (Almost NULL)指针→ods_his_pa_allergy.alg_rowid',
  MODIFY COLUMN DHCORI_RefundAuditStatus varchar(36) NULL COMMENT '退费审核状态',
  MODIFY COLUMN DHCORI_RefundAuditUser_Dr int(11) NULL COMMENT '退费审核用户指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN DHCORI_RefundAuditDate date NULL COMMENT '退费审核日期',
  MODIFY COLUMN DHCORI_RefundAuditTime datetime NULL COMMENT '退费审核时间',
  MODIFY COLUMN DHCORI_RefundReason string NULL COMMENT '退费原因',
  MODIFY COLUMN DHCORI_RefAuditLoc_DR int(11) NULL COMMENT '退费审核科室指针→ods_his_ct_loc.ctloc_rowid',
  MODIFY COLUMN DHCORI_DisconUser_Dr int(11) NULL COMMENT '停止医嘱处理人 (ALL NULL)指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN DHCORI_DisconDate date NULL COMMENT '停止医嘱日期 (ALL NULL)',
  MODIFY COLUMN DHCORI_DisconTime datetime NULL COMMENT '停止医嘱时间 (ALL NULL)',
  MODIFY COLUMN DHCORI_MedAuditUser_Dr int(11) NULL COMMENT '领药审核人 (ALL NULL)指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN DHCORI_MedAuditDate date NULL COMMENT '领药审核日期 (ALL NULL)',
  MODIFY COLUMN DHCORI_MedAuditTime datetime NULL COMMENT '领药审核时间 (ALL NULL)',
  MODIFY COLUMN DHCORI_DispTimeList varchar(180) NULL COMMENT '发药时间列表 (ALL NULL)',
  MODIFY COLUMN DHCORI_SkinTestAuditCtcp_Dr string NULL COMMENT '皮试审核人 (ALL NULL)指针→ods_his_ct_careprov.ctpcp_rowid',
  MODIFY COLUMN DHCORI_SkinTestAuditDate date NULL COMMENT '皮试审核日期 (ALL NULL)',
  MODIFY COLUMN DHCORI_SkinTestAuditTime datetime NULL COMMENT '皮试审核时间 (ALL NULL)',
  MODIFY COLUMN DHCORI_LISReport_DR varchar(180) NULL COMMENT '第三方报告状态 (ALL NULL)指针',
  MODIFY COLUMN DHCORI_Approved varchar(18) NULL COMMENT '记账/医保审核状态 (ALL NULL)',
  MODIFY COLUMN DHCORI_ApprovedUser_dr int(11) NULL COMMENT '记账/医保审核人 (ALL NULL)指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN DHCORI_ApprovedDate date NULL COMMENT '记账审核日期 (ALL NULL)',
  MODIFY COLUMN DHCORI_ApprovedTime datetime NULL COMMENT '记账审核时间 (ALL NULL)',
  MODIFY COLUMN DHCORI_ApprovedPercent double NULL COMMENT '记账审核比例 (ALL NULL)',
  MODIFY COLUMN DHCORI_ApprovedLimit double NULL COMMENT '记账审核限额 (ALL NULL)',
  MODIFY COLUMN DHCORI_ApprovedFlag varchar(300) NULL COMMENT '记账审核类型 (ALL NULL)',
  MODIFY COLUMN DHCORI_ApproveType varchar(300) NULL COMMENT '医保需审类型 (ALL NULL)',
  MODIFY COLUMN DHCORI_ConfirmFlag varchar(36) NULL COMMENT '财务审核标志 (ALL NULL)',
  MODIFY COLUMN DHCORI_ConfirmDate date NULL COMMENT '财务审核日期 (ALL NULL)',
  MODIFY COLUMN DHCORI_ConfirmTime datetime NULL COMMENT '财务审核时间 (ALL NULL)',
  MODIFY COLUMN DHCORI_ConfirmUser int(11) NULL COMMENT '财务审核人 (ALL NULL)',
  MODIFY COLUMN DHCORI_WardID int(11) NULL COMMENT '病区ID (ALL NULL)',
  MODIFY COLUMN DHCORI_Paadm_dr int(11) NULL COMMENT '就诊 (ALL NULL)指针→ods_his_pa_adm.PAADM_RowID',
  MODIFY COLUMN DHCORI_DoctorConfirmFlag varchar(300) NULL COMMENT '科室审核标志 (ALL NULL)',
  MODIFY COLUMN DHCORI_DoctorConfirmDate date NULL COMMENT '科室审核日期 (ALL NULL)',
  MODIFY COLUMN DHCORI_DoctorConfirmTime datetime NULL COMMENT '科室审核时间 (ALL NULL)',
  MODIFY COLUMN DHCORI_DoctorConfirmUser_Dr int(11) NULL COMMENT '科室审核人 (ALL NULL)指针→ods_his_ss_user.SSUSR_RowId';

-- ---------- ods_his_dhc_userfavitems ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_dhc_userfavitems
  MODIFY COLUMN fav_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN fav_hosp_dr int(11) NULL COMMENT '医院 (Almost NULL)指针→ods_his_ct_hospital.hosp_rowid（全2）',
  MODIFY COLUMN fav_type varchar(150) NULL COMMENT '项目类型（全ARCOS）',
  MODIFY COLUMN fav_user_dr int(11) NULL COMMENT '用户指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN fav_itemrowid varchar(150) NULL COMMENT '项目Rowid',
  MODIFY COLUMN fav_dep_dr int(11) NULL COMMENT '使用科室指针',
  MODIFY COLUMN fav_celertype varchar(150) NULL COMMENT '启用标志',
  MODIFY COLUMN fav_other varchar(150) NULL COMMENT '其他用途 (ALL NULL)',
  MODIFY COLUMN fav_contraltype varchar(150) NULL COMMENT '使用类型 (ALL NULL)',
  MODIFY COLUMN fav_medunit_dr varchar(150) NULL COMMENT '医疗单元 (ALL NULL)指针';

-- ---------- ods_his_oe_ordexec ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 47 条
ALTER TABLE ods_his_oe_ordexec
  MODIFY COLUMN oeore_rowid varchar(1524) NOT NULL COMMENT '主键',
  MODIFY COLUMN oeore_ctuom_dr int(11) NULL COMMENT '单位 (Almost NULL)指针→ods_his_ct_uom.ctuom_rowid',
  MODIFY COLUMN oeore_oeori_parref string NULL COMMENT '医嘱明细引用',
  MODIFY COLUMN oeore_childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN oeore_order_status_dr int(11) NULL COMMENT '医嘱执行状态指针',
  MODIFY COLUMN oeore_billed varchar(42) NULL COMMENT '账单状态',
  MODIFY COLUMN oeore_billeddate date NULL COMMENT '计费日期',
  MODIFY COLUMN oeore_billedtime datetime NULL COMMENT '计费时间',
  MODIFY COLUMN oeore_dateexecuted date NULL COMMENT '执行日期',
  MODIFY COLUMN oeore_timeexecuted datetime NULL COMMENT '执行时间',
  MODIFY COLUMN oeore_xdate date NULL COMMENT '注销日期',
  MODIFY COLUMN oeore_xtime datetime NULL COMMENT '注销时间',
  MODIFY COLUMN oeore_exstdate date NULL COMMENT '要求执行日期',
  MODIFY COLUMN oeore_exsttime datetime NULL COMMENT '要求执行时间',
  MODIFY COLUMN oeore_exendate date NULL COMMENT '执行结束日期 (Almost NULL)',
  MODIFY COLUMN oeore_exentime datetime NULL COMMENT '执行结束时间 (Almost NULL)',
  MODIFY COLUMN oeore_insertdate date NULL COMMENT '录入日期',
  MODIFY COLUMN oeore_inserttime datetime NULL COMMENT '录入时间',
  MODIFY COLUMN oeore_phqtyord double NULL COMMENT '医嘱数量',
  MODIFY COLUMN oeore_qtyadmin double NULL COMMENT '单次计费数量',
  MODIFY COLUMN oeore_phqtyiss double NULL COMMENT '已发数量（全0） (Almost NULL)',
  MODIFY COLUMN oeore_exvol double NULL COMMENT '执行容量',
  MODIFY COLUMN oeore_ctpcp_dr string NULL COMMENT '执行人员指针→ods_his_ct_careprov.ctpcp_rowid',
  MODIFY COLUMN oeore_insuflag varchar(18) NULL COMMENT '医保标志',
  MODIFY COLUMN oeore_signature varchar(180) NULL COMMENT '签名标识',
  MODIFY COLUMN oeore_prevbagvolume double NULL COMMENT '前袋容量 (ALL NULL)',
  MODIFY COLUMN oeore_timetaken double NULL COMMENT '执行耗时 (ALL NULL)',
  MODIFY COLUMN oeore_adminroute_dr int(11) NULL COMMENT '给药途径 (ALL NULL)指针',
  MODIFY COLUMN oeore_alertreason_dr int(11) NULL COMMENT '警示原因 (ALL NULL)指针',
  MODIFY COLUMN oeore_altrecloc_dr int(11) NULL COMMENT '替代执行科室 (ALL NULL)指针→ods_his_ct_loc.ctloc_rowid',
  MODIFY COLUMN oeore_appt_dr string NULL COMMENT '预约 (ALL NULL)指针',
  MODIFY COLUMN oeore_ctpcpstarted_dr string NULL COMMENT '开始执行人员 (ALL NULL)指针→ods_his_ct_careprov.ctpcp_rowid',
  MODIFY COLUMN oeore_desc string NULL COMMENT '描述 (ALL NULL)',
  MODIFY COLUMN oeore_dispensing_dr string NULL COMMENT '配药 (ALL NULL)指针',
  MODIFY COLUMN oeore_medoutcome_dr int(11) NULL COMMENT '医疗结果 (ALL NULL)指针',
  MODIFY COLUMN oeore_notes string NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN oeore_outcome_dr int(11) NULL COMMENT '执行结果 (ALL NULL)指针',
  MODIFY COLUMN oeore_overseeuser_dr int(11) NULL COMMENT '监督用户 (ALL NULL)指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN oeore_prevadminenddate date NULL COMMENT '上次执行结束日期 (ALL NULL)',
  MODIFY COLUMN oeore_prevadminendtime datetime NULL COMMENT '上次执行结束时间 (ALL NULL)',
  MODIFY COLUMN oeore_primaryintervention varchar(18) NULL COMMENT '主要干预项 (ALL NULL)',
  MODIFY COLUMN oeore_prnreason varchar(180) NULL COMMENT 'PRN原因 (ALL NULL)',
  MODIFY COLUMN oeore_route_dr int(11) NULL COMMENT '执行途径 (ALL NULL)指针',
  MODIFY COLUMN oeore_rvibc_dr string NULL COMMENT '库存批次 (ALL NULL)指针',
  MODIFY COLUMN oeore_signfile varchar(1200) NULL COMMENT '签名文件 (ALL NULL)',
  MODIFY COLUMN oeore_skintestoutcome_dr int(11) NULL COMMENT '皮试结果 (ALL NULL)指针',
  MODIFY COLUMN oeore_stockbatches string NULL COMMENT '库存批次 (ALL NULL)';

-- ---------- ods_his_oe_ordstatus ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 11 条
ALTER TABLE ods_his_oe_ordstatus
  MODIFY COLUMN ST_RowId varchar(1524) NOT NULL COMMENT '主键',
  MODIFY COLUMN ST_Date date NULL COMMENT '状态日期',
  MODIFY COLUMN ST_Time datetime NULL COMMENT '状态时间',
  MODIFY COLUMN ST_Status_DR int(11) NULL COMMENT '医嘱状态指针',
  MODIFY COLUMN ST_User_DR int(11) NULL COMMENT '操作用户指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN ST_Reason_DR int(11) NULL COMMENT '状态原因指针',
  MODIFY COLUMN ST_ReasonComtent varchar(300) NULL COMMENT '状态原因内容 (Almost NULL)',
  MODIFY COLUMN ST_ParRef string NULL COMMENT '父引用',
  MODIFY COLUMN ST_Childsub decimal(18, 4) NULL COMMENT '子序号',
  MODIFY COLUMN ST_Reason varchar(54) NULL COMMENT '状态原因 (ALL NULL)',
  MODIFY COLUMN ST_TextStatus varchar(594) NULL COMMENT '状态文本 (ALL NULL)';

-- ---------- ods_his_oec_bodysite ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_oec_bodysite
  MODIFY COLUMN BODS_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN BODS_Code varchar(135) NULL COMMENT '身体部位代码',
  MODIFY COLUMN BODS_Desc varchar(1980) NULL COMMENT '身体部位描述';

-- ---------- ods_his_oec_ordcatrecloc ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 14 条
ALTER TABLE ods_his_oec_ordcatrecloc
  MODIFY COLUMN rl_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN rl_function varchar(30) NULL COMMENT '功能类型（全Execute）',
  MODIFY COLUMN rl_ordloc_dr int(11) NULL COMMENT '开单科室指针→ods_his_ct_loc.ctloc_rowid',
  MODIFY COLUMN rl_recloc_dr int(11) NULL COMMENT '接收科室指针→ods_his_ct_loc.ctloc_rowid',
  MODIFY COLUMN rl_defaultflag varchar(9) NULL COMMENT '默认标志',
  MODIFY COLUMN rl_cthospitaldr int(11) NULL COMMENT '医院指针→ods_his_ct_hospital.hosp_rowid（全2）',
  MODIFY COLUMN rl_datefrom date NULL COMMENT '生效日期',
  MODIFY COLUMN rl_parref int(11) NULL COMMENT '父引用',
  MODIFY COLUMN rl_childsub double NULL COMMENT '子序号（全1）',
  MODIFY COLUMN rl_timefrom datetime NULL COMMENT '生效时间 (ALL NULL)',
  MODIFY COLUMN rl_timeto datetime NULL COMMENT '失效时间 (ALL NULL)',
  MODIFY COLUMN rl_dateto date NULL COMMENT '失效日期 (ALL NULL)',
  MODIFY COLUMN rl_orderpriority_dr int(11) NULL COMMENT '医嘱优先级 (ALL NULL)指针→ods_his_oec_priority.oecpr_rowid',
  MODIFY COLUMN rl_daysoftheweek varchar(90) NULL COMMENT '星期几 (ALL NULL)';

-- ---------- ods_his_oec_order_adminstatus ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_oec_order_adminstatus
  MODIFY COLUMN stat_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN stat_code varchar(45) NULL COMMENT '管理状态代码',
  MODIFY COLUMN stat_desc varchar(660) NULL COMMENT '管理状态描述',
  MODIFY COLUMN stat_bill varchar(9) NULL COMMENT '是否计费',
  MODIFY COLUMN stat_deductstock varchar(9) NULL COMMENT '是否扣减库存（全N）',
  MODIFY COLUMN stat_ivcompleted varchar(9) NULL COMMENT '静滴是否完成（全N）',
  MODIFY COLUMN stat_canadminskintest varchar(9) NULL COMMENT '是否允许皮试（全N）';

-- ---------- ods_his_oec_ordercategory ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 23 条
ALTER TABLE ods_his_oec_ordercategory
  MODIFY COLUMN orcat_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN orcat_code varchar(45) NULL COMMENT '医嘱类别代码',
  MODIFY COLUMN orcat_desc varchar(660) NULL COMMENT '医嘱类别描述',
  MODIFY COLUMN orcat_repeatinorder varchar(9) NULL COMMENT '是否允许重复医嘱（全N）',
  MODIFY COLUMN orcat_ocgroup_dr int(11) NULL COMMENT '医嘱类别分组指针（全2）',
  MODIFY COLUMN orcat_orderseqno decimal(18, 4) NULL COMMENT '医嘱顺序号 (ALL NULL)',
  MODIFY COLUMN orcat_iconname varchar(90) NULL COMMENT '图标名称 (ALL NULL)',
  MODIFY COLUMN orcat_iconpriority varchar(90) NULL COMMENT '图标优先级 (ALL NULL)',
  MODIFY COLUMN orcat_questionnaire_dr int(11) NULL COMMENT '问卷 (ALL NULL)指针',
  MODIFY COLUMN orcat_hrsresultoverdue decimal(18, 4) NULL COMMENT '结果超期小时数 (ALL NULL)',
  MODIFY COLUMN orcat_iconapptsmade varchar(90) NULL COMMENT '预约图标 (ALL NULL)',
  MODIFY COLUMN orcat_iconresultoverdue varchar(90) NULL COMMENT '结果超期图标 (ALL NULL)',
  MODIFY COLUMN orcat_countertypedr int(11) NULL COMMENT '计数器类型 (ALL NULL)指针',
  MODIFY COLUMN orcat_showiconbeforeenddate varchar(9) NULL COMMENT '结束日期前显示图标 (ALL NULL)',
  MODIFY COLUMN orcat_noshowiconafterexcecut varchar(9) NULL COMMENT '执行后不显示图标 (ALL NULL)',
  MODIFY COLUMN orcat_icondisplayafterexec varchar(90) NULL COMMENT '执行后图标显示 (ALL NULL)',
  MODIFY COLUMN orcat_prescrexpdays decimal(18, 4) NULL COMMENT '处方有效期天数 (ALL NULL)',
  MODIFY COLUMN orcat_prescrrepeatdays decimal(18, 4) NULL COMMENT '处方重复天数 (ALL NULL)',
  MODIFY COLUMN orcat_ivexpiry decimal(18, 4) NULL COMMENT '静脉医嘱有效期 (ALL NULL)',
  MODIFY COLUMN orcat_donotdconadmdisch varchar(9) NULL COMMENT '出院不停止标志 (ALL NULL)',
  MODIFY COLUMN orcat_donotdconadmcancel varchar(9) NULL COMMENT '取消就诊不停止标志 (ALL NULL)',
  MODIFY COLUMN orcat_phoneorderreviewtime decimal(18, 4) NULL COMMENT '电话医嘱审核时间 (ALL NULL)',
  MODIFY COLUMN orcat_applybatchpricing varchar(9) NULL COMMENT '批量计价标志 (ALL NULL)';

-- ---------- ods_his_oec_orderstatus ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_oec_orderstatus
  MODIFY COLUMN OSTAT_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN OSTAT_Code varchar(45) NULL COMMENT '订单状态代码',
  MODIFY COLUMN OSTAT_Desc varchar(660) NULL COMMENT '订单状态描述',
  MODIFY COLUMN OSTAT_Activate varchar(9) NULL COMMENT '是否激活';

-- ---------- ods_his_oe_orditem ----------
-- 来源：E4值语义增量；表注释：医嘱子表；本段语句 19 条
ALTER TABLE ods_his_oe_orditem
  MODIFY COLUMN OEORI_BilledDate date COMMENT '账单日期',
  MODIFY COLUMN OEORI_BilledTime datetime COMMENT '账单时间',
  MODIFY COLUMN OEORI_InsertDate date COMMENT '插入日期',
  MODIFY COLUMN OEORI_InsertTime datetime COMMENT '插入时间',
  MODIFY COLUMN OEORI_ResultFlag string COMMENT '结果标志',
  MODIFY COLUMN OEORI_TimeOrd datetime COMMENT '开医嘱时间',
  MODIFY COLUMN OEORI_UpdateDate date COMMENT '更新日期',
  MODIFY COLUMN OEORI_UpdateTime datetime COMMENT '更新时间',
  MODIFY COLUMN OEORI_UserUpdate int(11) COMMENT '更新用户ID',
  MODIFY COLUMN OEORI_AccessionNumber string COMMENT '检查申请号',
  MODIFY COLUMN OEORI_DemandNumber string COMMENT '申请单号',
  MODIFY COLUMN OEORI_LabTestSetRow varchar(594) COMMENT '检验组合行ID',
  MODIFY COLUMN OEORI_NotifyClinician varchar(18) COMMENT '通知医生标志',
  MODIFY COLUMN OEORI_PortEquipReq varchar(18) COMMENT '便携设备需求标志',
  MODIFY COLUMN OEORI_PrescSeqNo string COMMENT '处方序号',
  MODIFY COLUMN OEORI_PRN string COMMENT '医嘱编号',
  MODIFY COLUMN OEORI_SpeedFlowRate decimal(18, 4) COMMENT '流速',
  MODIFY COLUMN OEORI_UserAuthorise string COMMENT '授权用户',
  MODIFY COLUMN OEORI_WhoGoWhere varchar(102) COMMENT '执行去向标志';

-- ---------- ods_his_oe_order ----------
-- 来源：已做工作表注释建议.xlsx 并入（2026-12-02）；本段语句 5 条
ALTER TABLE ods_his_oe_order
  MODIFY COLUMN OEORD_RowId bigint(20) NOT NULL COMMENT '医嘱主键ID',
  MODIFY COLUMN OEORD_Adm_DR int(11) NULL COMMENT '就诊号（住院流水号）',
  MODIFY COLUMN OEORD_Date date NULL COMMENT '医嘱录入日期',
  MODIFY COLUMN OEORD_Time datetime NULL COMMENT '医嘱录入时间',
  MODIFY COLUMN OEORD_Doctor_DR varchar(765) NULL COMMENT '开单医生→ods_his_bt_doctor.rowid';

-- ---------- ods_his_oe_orditem ----------
-- 来源：已做工作表注释建议.xlsx 并入（2026-12-02）；本段语句 54 条
ALTER TABLE ods_his_oe_orditem
  MODIFY COLUMN OEORI_RowId varchar(1524) NOT NULL COMMENT 'Row ID',
  MODIFY COLUMN OEORI_Abnormal varchar(18) NULL COMMENT '皮试结果是否异常',
  MODIFY COLUMN OEORI_Action_DR int(11) NULL COMMENT '皮试备注',
  MODIFY COLUMN OEORI_AdministerSkinTest varchar(18) NULL COMMENT '是否要求皮试',
  MODIFY COLUMN OEORI_AdmLoc_DR int(11) NULL COMMENT '就诊科室',
  MODIFY COLUMN OEORI_Anaest_DR string NULL COMMENT '手术ID',
  MODIFY COLUMN OEORI_AnaOper_DR string NULL COMMENT '麻醉手术复合标识',
  MODIFY COLUMN OEORI_ARCOS_DR varchar(300) NULL COMMENT '外键指针→ods_his_arc_ordsets.arcos_rowid',
  MODIFY COLUMN OEORI_ARPBLItem_DR string NULL COMMENT '应收项目复合标识',
  MODIFY COLUMN OEORI_BBExtCode string NULL COMMENT '费别',
  MODIFY COLUMN OEORI_Billed varchar(54) NULL COMMENT '是否结帐（结帐标志）',
  MODIFY COLUMN OEORI_CoverMainIns varchar(18) NULL COMMENT '医保标识(住院)',
  MODIFY COLUMN OEORI_Date date NULL COMMENT '医嘱当前日期',
  MODIFY COLUMN OEORI_DepProcNotes string NULL COMMENT '备注',
  MODIFY COLUMN OEORI_Doctor_DR string NULL COMMENT '开医嘱医生→ods_his_bt_doctor.rowid',
  MODIFY COLUMN OEORI_DoseQty string NULL COMMENT '剂量',
  MODIFY COLUMN OEORI_DRGOrder string NULL COMMENT '诊断分类指针',
  MODIFY COLUMN OEORI_Durat_DR int(11) NULL COMMENT '疗程',
  MODIFY COLUMN OEORI_EndDate date NULL COMMENT '预停日期',
  MODIFY COLUMN OEORI_EndTime datetime NULL COMMENT '预停时间',
  MODIFY COLUMN OEORI_FillerNo varchar(594) NULL COMMENT '滚医嘱来源信息',
  MODIFY COLUMN OEORI_FlowRateUnit_DR int(11) NULL COMMENT '流速单位指针',
  MODIFY COLUMN OEORI_Instr_DR int(11) NULL COMMENT '医嘱用法',
  MODIFY COLUMN OEORI_ItemGroup string NULL COMMENT '组号',
  MODIFY COLUMN OEORI_ItemStat_DR int(11) NULL COMMENT '医嘱状态',
  MODIFY COLUMN OEORI_ItmMast_DR string NULL COMMENT '医嘱项→ods_his_arc_itmmast.arcim_rowid',
  MODIFY COLUMN OEORI_Lab1 string NULL COMMENT '微生物标本来源关联',
  MODIFY COLUMN OEORI_LabEpisodeNo varchar(594) NULL COMMENT '标本号',
  MODIFY COLUMN OEORI_OEORI_DR string NULL COMMENT '关联医嘱',
  MODIFY COLUMN OEORI_OrdDept_DR int(11) NULL COMMENT '开医嘱科室',
  MODIFY COLUMN OEORI_PHFreq_DR int(11) NULL COMMENT '医嘱频率',
  MODIFY COLUMN OEORI_PhQtyOrd decimal(18, 4) NULL COMMENT '医嘱剂量',
  MODIFY COLUMN OEORI_PhSpecInstr varchar(420) NULL COMMENT '草药用法',
  MODIFY COLUMN OEORI_PrescNo string NULL COMMENT '处方号',
  MODIFY COLUMN OEORI_Price string NULL COMMENT '自定义价格',
  MODIFY COLUMN OEORI_Priority_DR int(11) NULL COMMENT '医嘱优先级→ods_his_oec_priority.oecpr_rowid',
  MODIFY COLUMN OEORI_Qty string NULL COMMENT '数量',
  MODIFY COLUMN OEORI_QtyPackUOM decimal(18, 4) NULL COMMENT '整包装数量（药品）',
  MODIFY COLUMN OEORI_RecDep_DR int(11) NULL COMMENT '接收科室（发药科室）',
  MODIFY COLUMN OEORI_RefundQty decimal(18, 4) NULL COMMENT '退费次数',
  MODIFY COLUMN OEORI_Remarks string NULL COMMENT '备注',
  MODIFY COLUMN OEORI_SeqNo string NULL COMMENT '关联号',
  MODIFY COLUMN OEORI_SttDat date NULL COMMENT '医嘱开始日期',
  MODIFY COLUMN OEORI_SttTim datetime NULL COMMENT '医嘱开始时间',
  MODIFY COLUMN OEORI_Time decimal(18, 4) NULL COMMENT '开医嘱时间',
  MODIFY COLUMN OEORI_Unit_DR int(11) NULL COMMENT '单位指针',
  MODIFY COLUMN OEORI_UnitCost decimal(18, 4) NULL COMMENT '单价',
  MODIFY COLUMN OEORI_UserAdd int(11) NULL COMMENT '医生代码',
  MODIFY COLUMN OEORI_UserDepartment_DR int(11) NULL COMMENT '医生科室',
  MODIFY COLUMN OEORI_XCTCP_DR string NULL COMMENT '停止医生',
  MODIFY COLUMN OEORI_XDate date NULL COMMENT '医嘱停止日期',
  MODIFY COLUMN OEORI_XTime datetime NULL COMMENT '医嘱停止时间',
  MODIFY COLUMN OEORI_OEORD_ParRef int(11) NULL COMMENT '医嘱主表引用',
  MODIFY COLUMN OEORI_Childsub int(11) NULL COMMENT '子项序号';
