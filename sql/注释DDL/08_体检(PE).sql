-- ============================================================
-- 体检(PE) · 注释 DDL
-- 说明：本文件是该分类下注释 DDL 的归位载体，后续增量按
--       docs/03_SQL编写标准.md 追加到本文件。
-- 包含表（91）：ods_his_dhc_pe_apstatuschange、ods_his_dhc_pe_contract、ods_his_dhc_pe_crmorder、ods_his_dhc_pe_edalias、ods_his_dhc_pe_edclass、ods_his_dhc_pe_editem、ods_his_dhc_pe_expertdiagnosis、ods_his_dhc_pe_generalsummarize、ods_his_dhc_pe_gsresult、ods_his_dhc_pe_idrelate、ods_his_dhc_pe_ieprice、ods_his_dhc_pe_iesenditem、ods_his_dhc_pe_illnessstandard、ods_his_dhc_pe_itemextend、ods_his_dhc_pe_odstandard、ods_his_dhc_pe_orderdetailrelate、ods_his_dhc_pe_ordsetsex、ods_his_dhc_pe_papbrelate、ods_his_dhc_pe_pregtordent、ods_his_dhc_pe_preiordent、ods_his_dhc_pe_preiordentfee、ods_his_dhc_pe_preiorditemfee、ods_his_dhc_pe_pretimemanager、ods_his_dhc_pe_pretimetemplate、ods_his_dhc_pe_reportprintrecords、ods_his_dhc_pe_ssdiagnosis、ods_his_dhc_pe_ssresult、ods_his_dhc_pe_station、ods_his_dhc_pe_stationloc、ods_his_dhc_pe_stationorder、ods_his_dhc_pe_stationsummarize、ods_his_dhcpecardmonthreportdetail、ods_his_dhcpenetsetsitemdetail、ods_his_dhc_pe_advancepayment、ods_his_dhc_pe_apamountchange、ods_his_dhc_pe_gbaseinfo、ods_his_dhc_pe_invprt、ods_his_dhc_pe_gadm、ods_his_dhc_pe_gsdiagnosis、ods_his_dhc_pe_gteam、ods_his_dhc_pe_iadm、ods_his_dhc_pe_orderdetail、ods_his_dhc_pe_preaudit、ods_his_dhc_pe_pregadm、ods_his_dhc_pe_pregbaseinfo、ods_his_dhc_pe_pregteam、ods_his_dhc_pe_pregtorditem、ods_his_dhc_pe_preiadm、ods_his_dhc_pe_preibaseinfo、ods_his_dhc_pe_preiorditem、ods_his_dhc_pe_report、ods_his_dhc_pe_result、ods_his_dhc_pe_invfocusprt、ods_his_dhc_pe_express、ods_his_dhc_pe_netordsets、ods_his_dhc_pe_netprerecord、ods_his_dhc_pe_admrecordmanager、ods_his_dhc_pe_area、ods_his_dhc_pe_conclusion、ods_his_dhc_pe_curdateadminfo、ods_his_dhc_pe_diagnosticcriteria、ods_his_dhc_pe_edkey、ods_his_dhc_pe_endanger、ods_his_dhc_pe_endangertype、ods_his_dhc_pe_gadmrecordmanager、ods_his_dhc_pe_gsdmodifiedrecords、ods_his_dhc_pe_gsdunitrecord、ods_his_dhc_pe_industry、ods_his_dhc_pe_itemdetailrecord、ods_his_dhc_pe_modifydaterecord、ods_his_dhc_pe_modifyrecord、ods_his_dhc_pe_netitemtype、ods_his_dhc_pe_netpreitemrecord、ods_his_dhc_pe_newmessagetemplet、ods_his_dhc_pe_newsendmessage、ods_his_dhc_pe_omeillness、ods_his_dhc_pe_ometype、ods_his_dhc_pe_positiverecord、ods_his_dhc_pe_preiadmreplace、ods_his_dhc_pe_premanager、ods_his_dhc_pe_pretemplate、ods_his_dhc_pe_protectivemeasures、ods_his_dhc_pe_qmtype、ods_his_dhc_pe_qualitymanager、ods_his_dhc_pe_reportexportpdf、ods_his_dhc_pe_room、ods_his_dhc_pe_serviceaction、ods_his_dhc_pe_worktype、ods_his_dhcpecardmonthreport、ods_his_dhcpenetsetsitemtype、ods_his_dhcperoomroomplace
-- 列注释语句：1038 条（范围内 1038 + 范围外保留 0）
-- 归并来源：data/sheets/体检(PE).csv（2026-12-02 人工审定回填全量重建）；范围外已做表原语句逐字保留
-- ============================================================

-- ---------- ods_his_dhc_pe_apstatuschange ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_dhc_pe_apstatuschange
  MODIFY COLUMN apsc_rowid varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN apsc_status varchar(270) NULL COMMENT '档案状态',
  MODIFY COLUMN apsc_updatedate date NULL COMMENT '更新日期',
  MODIFY COLUMN apsc_updatetime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN apsc_updateuser_dr varchar(450) NULL COMMENT '更新人指针',
  MODIFY COLUMN apsc_remark varchar(2700) NULL COMMENT '备注（全新建卡）',
  MODIFY COLUMN apsc_parref int(11) NULL COMMENT '父级引用',
  MODIFY COLUMN apsc_childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN apsc_1 varchar(270) NULL COMMENT '预留字段1 (ALL NULL)',
  MODIFY COLUMN apsc_2 varchar(270) NULL COMMENT '预留字段2 (ALL NULL)';

-- ---------- ods_his_dhc_pe_contract ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 9 条
ALTER TABLE ods_his_dhc_pe_contract
  MODIFY COLUMN C_RowId bigint(20) NOT NULL COMMENT '主键（全1）',
  MODIFY COLUMN C_No varchar(450) NULL COMMENT '合同编号（全01）',
  MODIFY COLUMN C_Name varchar(1800) NULL COMMENT '合同名称（全测试）',
  MODIFY COLUMN C_CreateUser_DR int(11) NULL COMMENT '创建人指针（全12314）',
  MODIFY COLUMN C_CreateDate date NULL COMMENT '创建日期（全2021-05-13）',
  MODIFY COLUMN C_CreateTime datetime NULL COMMENT '创建时间（全1970-01-01 10:17:54）',
  MODIFY COLUMN C_DepartCode_DR int(11) NULL COMMENT '科室指针（全88）',
  MODIFY COLUMN C_Remark varchar(4500) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN C_SignDate date NULL COMMENT '签订日期 (ALL NULL)';

-- ---------- ods_his_dhc_pe_crmorder ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhc_pe_crmorder
  MODIFY COLUMN crmo_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN crmo_oeori_dr varchar(300) NULL COMMENT '医嘱来源指针',
  MODIFY COLUMN crmo_crmori varchar(72) NULL COMMENT '客户关系来源',
  MODIFY COLUMN crmo_iadm_dr int(11) NULL COMMENT '个人体检指针',
  MODIFY COLUMN crmo_billstatus varchar(48) NULL COMMENT '账单状态',
  MODIFY COLUMN crmo_arpbl_dr varchar(300) NULL COMMENT '收费账单 (ALL NULL)指针',
  MODIFY COLUMN crmo_addorditem varchar(90) NULL COMMENT '加项 (ALL NULL)',
  MODIFY COLUMN crmo_factamount int(11) NULL COMMENT '实际金额 (ALL NULL)';

-- ---------- ods_his_dhc_pe_edalias ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_dhc_pe_edalias
  MODIFY COLUMN EDA_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN EDA_ED_DR int(11) NULL COMMENT '诊断项目指针',
  MODIFY COLUMN EDA_Text varchar(270) NULL COMMENT '别名';

-- ---------- ods_his_dhc_pe_edclass ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_dhc_pe_edclass
  MODIFY COLUMN EDC_RowId bigint(20) NOT NULL COMMENT '主键（全42）',
  MODIFY COLUMN EDC_Code varchar(90) NULL COMMENT '分级代码（全1级）',
  MODIFY COLUMN EDC_Desc varchar(450) NULL COMMENT '分级描述（全前驱病变）';

-- ---------- ods_his_dhc_pe_editem ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_dhc_pe_editem
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN EDI_ItemMast_ID varchar(450) NULL COMMENT '项目主数据ID（全11548||1）',
  MODIFY COLUMN EDI_NeedFlag varchar(9) NULL COMMENT '必检标志（全N）',
  MODIFY COLUMN EDI_SetsFlag varchar(9) NULL COMMENT '套餐标志（全N）',
  MODIFY COLUMN EDI_OMETypeDR int(11) NULL COMMENT '职业暴露类型指针（全1）',
  MODIFY COLUMN EDI_Active varchar(9) NULL COMMENT '是否启用（全N）',
  MODIFY COLUMN EDIParref int(11) NULL COMMENT '父级引用',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN EDI_ExpInfo varchar(90) NULL COMMENT '异常信息 (ALL NULL)',
  MODIFY COLUMN EDI_Remark varchar(1800) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_pe_expertdiagnosis ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhc_pe_expertdiagnosis
  MODIFY COLUMN ED_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN ED_DiagnoseConclusion varchar(3600) NULL COMMENT '诊断结论',
  MODIFY COLUMN ED_UserUpdate_DR int(11) NULL COMMENT '更新人 (ALL NULL)指针',
  MODIFY COLUMN ED_DateUpdate date NULL COMMENT '更新日期',
  MODIFY COLUMN ED_Illness varchar(27) NULL COMMENT '是否疾病',
  MODIFY COLUMN ED_CommonIllness varchar(27) NULL COMMENT '是否常见疾病',
  MODIFY COLUMN ED_Code varchar(144) NULL COMMENT '诊断编码',
  MODIFY COLUMN ED_Station_DR int(11) NULL COMMENT '体检科室指针',
  MODIFY COLUMN ED_HighRisk varchar(27) NULL COMMENT '是否高危',
  MODIFY COLUMN ED_Sort varchar(144) NULL COMMENT '排序号',
  MODIFY COLUMN ED_StationLocID varchar(2286) NULL COMMENT '科室地点ID (Almost NULL)',
  MODIFY COLUMN ED_Detail varchar(4500) NULL COMMENT '诊断详解与建议';

-- ---------- ods_his_dhc_pe_generalsummarize ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_dhc_pe_generalsummarize
  MODIFY COLUMN gs_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN gs_iadm_dr int(11) NULL COMMENT '个人体检指针',
  MODIFY COLUMN gs_updatedate date NULL COMMENT '更新日期',
  MODIFY COLUMN gs_updateuser_dr varchar(450) NULL COMMENT '更新人指针',
  MODIFY COLUMN gs_updatetime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN gs_audituser_dr varchar(450) NULL COMMENT '审核人指针',
  MODIFY COLUMN gs_auditdate date NULL COMMENT '审核日期',
  MODIFY COLUMN gs_audittime datetime NULL COMMENT '审核时间',
  MODIFY COLUMN gs_paadm varchar(450) NULL COMMENT '体检档案ID',
  MODIFY COLUMN gs_summarize string NULL COMMENT '总结 (ALL NULL)';

-- ---------- ods_his_dhc_pe_gsresult ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 9 条
ALTER TABLE ods_his_dhc_pe_gsresult
  MODIFY COLUMN gsr_rowid varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN gsr_ssr_dr varchar(2286) NULL COMMENT '分科结果指针',
  MODIFY COLUMN gsr_updateuser_dr varchar(450) NULL COMMENT '更新人指针',
  MODIFY COLUMN gsr_updatedate date NULL COMMENT '更新日期',
  MODIFY COLUMN gsr_updatetime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN gsr_ssprint varchar(27) NULL COMMENT '分科打印标志（全Y）',
  MODIFY COLUMN gsr_parref int(11) NULL COMMENT '父级引用',
  MODIFY COLUMN gsr_childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN gsr_remark varchar(2700) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_pe_idrelate ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_dhc_pe_idrelate
  MODIFY COLUMN IDR_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN IDR_ED_DR int(11) NULL COMMENT '诊断指针',
  MODIFY COLUMN IDR_ILLS_DR int(11) NULL COMMENT '疾病标准指针';

-- ---------- ods_his_dhc_pe_ieprice ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhc_pe_ieprice
  MODIFY COLUMN P_RowID varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN P_Price double NULL COMMENT '价格',
  MODIFY COLUMN P_BeginDate date NULL COMMENT '生效开始日期',
  MODIFY COLUMN P_EndDate date NULL COMMENT '生效结束日期',
  MODIFY COLUMN P_Loc_DR varchar(450) NULL COMMENT '体检地点指针',
  MODIFY COLUMN P_SetsFlag varchar(27) NULL COMMENT '套餐标志（全N）',
  MODIFY COLUMN P_CreateUser_DR varchar(450) NULL COMMENT '创建人指针',
  MODIFY COLUMN P_CreateDate date NULL COMMENT '创建日期',
  MODIFY COLUMN P_CreateTime datetime NULL COMMENT '创建时间',
  MODIFY COLUMN P_Parref int(11) NULL COMMENT '父级引用',
  MODIFY COLUMN P_ChildSub double NULL COMMENT '子序号',
  MODIFY COLUMN P_1 varchar(270) NULL COMMENT '预留字段1 (ALL NULL)';

-- ---------- ods_his_dhc_pe_iesenditem ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 13 条
ALTER TABLE ods_his_dhc_pe_iesenditem
  MODIFY COLUMN SI_RowID varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN SI_CostFeeMin double NULL COMMENT '成本费用下限',
  MODIFY COLUMN SI_CostFeeMax double NULL COMMENT '成本费用上限（全0）',
  MODIFY COLUMN SI_BeginDate date NULL COMMENT '生效开始日期',
  MODIFY COLUMN SI_EndDate date NULL COMMENT '生效结束日期',
  MODIFY COLUMN SI_Loc_DR varchar(450) NULL COMMENT '体检地点指针',
  MODIFY COLUMN SI_GroupFlag varchar(27) NULL COMMENT '分组标志（全N）',
  MODIFY COLUMN SI_CreateUser_DR varchar(450) NULL COMMENT '创建人指针',
  MODIFY COLUMN SI_CreateDate date NULL COMMENT '创建日期',
  MODIFY COLUMN SI_CreateTime datetime NULL COMMENT '创建时间',
  MODIFY COLUMN SI_Parref int(11) NULL COMMENT '父级引用',
  MODIFY COLUMN SI_ChildSub double NULL COMMENT '子序号',
  MODIFY COLUMN SI_1 varchar(270) NULL COMMENT '预留字段1 (ALL NULL)';

-- ---------- ods_his_dhc_pe_illnessstandard ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhc_pe_illnessstandard
  MODIFY COLUMN ILLS_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN ILLS_Sex varchar(18) NULL COMMENT '适用性别',
  MODIFY COLUMN ILLS_Code varchar(90) NULL COMMENT '疾病编码',
  MODIFY COLUMN ILLS_Desc varchar(450) NULL COMMENT '疾病名称',
  MODIFY COLUMN ILLS_Detail string NULL COMMENT '疾病解释与建议',
  MODIFY COLUMN ILLS_UserUpdate_DR varchar(450) NULL COMMENT '更新人 (ALL NULL)指针',
  MODIFY COLUMN ILLS_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN ILLS_Illness varchar(27) NULL COMMENT '是否疾病',
  MODIFY COLUMN ILLS_CommonIllness varchar(27) NULL COMMENT '是否常见疾病',
  MODIFY COLUMN ILLS_ToReport varchar(18) NULL COMMENT '是否上转报告',
  MODIFY COLUMN ILLS_Loc_DR varchar(450) NULL COMMENT '体检地点 (ALL NULL)指针',
  MODIFY COLUMN ILLS_Type varchar(450) NULL COMMENT '类型（全1）';

-- ---------- ods_his_dhc_pe_itemextend ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_dhc_pe_itemextend
  MODIFY COLUMN IE_RowID bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN IE_ARCIM_DR varchar(450) NULL COMMENT '收费项目指针',
  MODIFY COLUMN IE_CreateUser_DR varchar(450) NULL COMMENT '创建人指针',
  MODIFY COLUMN IE_CreateDate date NULL COMMENT '创建日期',
  MODIFY COLUMN IE_CreateTime datetime NULL COMMENT '创建时间';

-- ---------- ods_his_dhc_pe_odstandard ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhc_pe_odstandard
  MODIFY COLUMN ODS_RowId varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN ODS_Sex varchar(54) NULL COMMENT '适用性别',
  MODIFY COLUMN ODS_AgeMin int(11) NULL COMMENT '年龄下限（全0） (Almost NULL)',
  MODIFY COLUMN ODS_AgeMax int(11) NULL COMMENT '年龄上限（全100） (Almost NULL)',
  MODIFY COLUMN ODS_TextVal varchar(2700) NULL COMMENT '文本判断值',
  MODIFY COLUMN ODS_Unit varchar(270) NULL COMMENT '单位 (Almost NULL)',
  MODIFY COLUMN ODS_Min int(11) NULL COMMENT '下限 (Almost NULL)',
  MODIFY COLUMN ODS_Max int(11) NULL COMMENT '上限 (Almost NULL)',
  MODIFY COLUMN ODS_NatureValue varchar(27) NULL COMMENT '性质判断值',
  MODIFY COLUMN ODS_Template varchar(1800) NULL COMMENT '模板',
  MODIFY COLUMN ODS_ParRef varchar(2286) NULL COMMENT '父级引用',
  MODIFY COLUMN ODS_ChildSub varchar(144) NULL COMMENT '子序号';

-- ---------- ods_his_dhc_pe_orderdetailrelate ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_pe_orderdetailrelate
  MODIFY COLUMN ODR_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN ODR_ARCIM_DR varchar(450) NULL COMMENT '收费项目指针',
  MODIFY COLUMN ODR_OD_DR varchar(2286) NULL COMMENT '医嘱指针',
  MODIFY COLUMN ODR_Sequence int(11) NULL COMMENT '排序号',
  MODIFY COLUMN ODR_Required varchar(27) NULL COMMENT '必选标志',
  MODIFY COLUMN ODR_Parent_DR int(11) NULL COMMENT '父级指针',
  MODIFY COLUMN ODR_Cascade int(11) NULL COMMENT '级联标志（全1） (Almost NULL)';

-- ---------- ods_his_dhc_pe_ordsetsex ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhc_pe_ordsetsex
  MODIFY COLUMN OSE_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN OSE_OrdSets_DR varchar(450) NULL COMMENT '套餐指针',
  MODIFY COLUMN OSE_Break varchar(27) NULL COMMENT '是否拆分',
  MODIFY COLUMN OSE_Sex_DR varchar(450) NULL COMMENT '性别指针',
  MODIFY COLUMN OSE_Price double NULL COMMENT '价格',
  MODIFY COLUMN OSE_Deit varchar(27) NULL COMMENT '是否删除',
  MODIFY COLUMN OSE_VIPlevel varchar(450) NULL COMMENT 'VIP等级',
  MODIFY COLUMN OSE_PGBase_DR varchar(450) NULL COMMENT '分组基准指针（全UN）',
  MODIFY COLUMN OSE_OrdSetType varchar(450) NULL COMMENT '套餐类型',
  MODIFY COLUMN OSE_Loc varchar(450) NULL COMMENT '地点 (ALL NULL)',
  MODIFY COLUMN OSE_DateBegin date NULL COMMENT '开始日期 (ALL NULL)',
  MODIFY COLUMN OSE_DateEnd date NULL COMMENT '结束日期 (ALL NULL)';

-- ---------- ods_his_dhc_pe_papbrelate ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_pe_papbrelate
  MODIFY COLUMN papb_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN papb_pa_dr int(11) NULL COMMENT '患者指针',
  MODIFY COLUMN papb_pb_dr int(11) NULL COMMENT '账单指针',
  MODIFY COLUMN papb_pbtype varchar(54) NULL COMMENT '账单类型',
  MODIFY COLUMN papb_updateuser_dr varchar(450) NULL COMMENT '更新人指针',
  MODIFY COLUMN papb_updatedate date NULL COMMENT '更新日期',
  MODIFY COLUMN papb_updatetime datetime NULL COMMENT '更新时间';

-- ---------- ods_his_dhc_pe_pregtordent ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_dhc_pe_pregtordent
  MODIFY COLUMN PGTOE_RowId varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN PGTOE_OrderSets_DR varchar(450) NULL COMMENT '套餐指针',
  MODIFY COLUMN PGTOE_UpdateUser_DR varchar(450) NULL COMMENT '更新人指针',
  MODIFY COLUMN PGTOE_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PGTOE_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN PGTOE_FactAmount decimal(15, 2) NULL COMMENT '实际金额',
  MODIFY COLUMN PGTOE_AccountAmount decimal(15, 2) NULL COMMENT '记账金额',
  MODIFY COLUMN PGTOE_ItemStat varchar(45) NULL COMMENT '项目状态',
  MODIFY COLUMN PGTOE_ParRef varchar(2286) NULL COMMENT '父级引用',
  MODIFY COLUMN PGTOE_ChildSub int(11) NULL COMMENT '子序号（全1）';

-- ---------- ods_his_dhc_pe_preiordent ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhc_pe_preiordent
  MODIFY COLUMN PIOE_RowId varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN PIOE_OrderSets_DR varchar(450) NULL COMMENT '套餐指针',
  MODIFY COLUMN PIOE_GTOE_DR varchar(2286) NULL COMMENT '团检医嘱 (Almost NULL)指针',
  MODIFY COLUMN PIOE_UpdateUser_DR varchar(450) NULL COMMENT '更新人指针',
  MODIFY COLUMN PIOE_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PIOE_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN PIOE_FactAmount decimal(15, 2) NULL COMMENT '实际金额 (Almost NULL)',
  MODIFY COLUMN PIOE_AccountAmount decimal(15, 2) NULL COMMENT '记账金额',
  MODIFY COLUMN PIOE_Type varchar(72) NULL COMMENT '医嘱类型',
  MODIFY COLUMN PIOE_ItemStat varchar(45) NULL COMMENT '项目状态',
  MODIFY COLUMN PIOE_ChildSub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN PIOE_ParRef int(11) NULL COMMENT '父级引用';

-- ---------- ods_his_dhc_pe_preiordentfee ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 11 条
ALTER TABLE ods_his_dhc_pe_preiordentfee
  MODIFY COLUMN PIOEF_RowId varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN PIOEF_FactAmount decimal(15, 2) NULL COMMENT '实际金额',
  MODIFY COLUMN PIOEF_PAudit_DR int(11) NULL COMMENT '审核指针',
  MODIFY COLUMN PIOEF_UpdateUser_DR varchar(450) NULL COMMENT '更新人指针',
  MODIFY COLUMN PIOEF_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PIOEF_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN PIOEF_ParRef varchar(2286) NULL COMMENT '父级引用',
  MODIFY COLUMN PIOEF_ChildSub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN PIOEF_AddOrdItem varchar(27) NULL COMMENT '加项标志 (ALL NULL)',
  MODIFY COLUMN PIOEF_PrivilegeMode varchar(135) NULL COMMENT '优惠方式 (ALL NULL)',
  MODIFY COLUMN PIOEF_Privilege varchar(135) NULL COMMENT '优惠金额 (ALL NULL)';

-- ---------- ods_his_dhc_pe_preiorditemfee ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 11 条
ALTER TABLE ods_his_dhc_pe_preiorditemfee
  MODIFY COLUMN PIOIF_RowId varchar(1524) NOT NULL COMMENT '主键',
  MODIFY COLUMN PIOIF_FactAmount decimal(15, 2) NULL COMMENT '实际金额',
  MODIFY COLUMN PIOIF_PAudit_DR int(11) NULL COMMENT '审核指针',
  MODIFY COLUMN PIOIF_UpdateUser_DR varchar(300) NULL COMMENT '更新人指针',
  MODIFY COLUMN PIOIF_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PIOIF_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN PIOIF_ParRef string NULL COMMENT '父级引用',
  MODIFY COLUMN PIOIF_ChildSub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN PIOIF_AddOrdItem varchar(18) NULL COMMENT '加项标志 (ALL NULL)',
  MODIFY COLUMN PIOIF_PrivilegeMode varchar(90) NULL COMMENT '优惠方式 (ALL NULL)',
  MODIFY COLUMN PIOIF_Privilege varchar(90) NULL COMMENT '优惠金额 (ALL NULL)';

-- ---------- ods_his_dhc_pe_pretimemanager ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhc_pe_pretimemanager
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN PTM_StartTime datetime NULL COMMENT '开始时间',
  MODIFY COLUMN PTM_EndTime datetime NULL COMMENT '结束时间',
  MODIFY COLUMN PTM_Num_Male int(11) NULL COMMENT '预约男性人数',
  MODIFY COLUMN PTM_Num_Female int(11) NULL COMMENT '预约女性人数',
  MODIFY COLUMN PTMParRef int(11) NULL COMMENT '父级引用',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN PTM_Num int(11) NULL COMMENT '预约人数 (ALL NULL)';

-- ---------- ods_his_dhc_pe_pretimetemplate ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhc_pe_pretimetemplate
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN PTT_StartTime datetime NULL COMMENT '开始时间',
  MODIFY COLUMN PTT_EndTime datetime NULL COMMENT '结束时间',
  MODIFY COLUMN PTT_Num_Male int(11) NULL COMMENT '预约男性人数',
  MODIFY COLUMN PTT_Num_Female int(11) NULL COMMENT '预约女性人数',
  MODIFY COLUMN PTTParRef int(11) NULL COMMENT '父级引用',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN PTT_Num int(11) NULL COMMENT '预约人数 (ALL NULL)';

-- ---------- ods_his_dhc_pe_reportprintrecords ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_pe_reportprintrecords
  MODIFY COLUMN RPR_RowID varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN RPR_PrintUser_DR varchar(450) NULL COMMENT '打印人指针',
  MODIFY COLUMN RPR_PrintDate date NULL COMMENT '打印日期',
  MODIFY COLUMN RPR_PrintTime datetime NULL COMMENT '打印时间',
  MODIFY COLUMN RPR_ParRef int(11) NULL COMMENT '父级引用',
  MODIFY COLUMN RPR_ChildSub double NULL COMMENT '子序号';

-- ---------- ods_his_dhc_pe_ssdiagnosis ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_dhc_pe_ssdiagnosis
  MODIFY COLUMN SSD_RowId varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN SSD_ED_DR int(11) NULL COMMENT '总检诊断指针',
  MODIFY COLUMN SSD_UpdateUser_DR varchar(450) NULL COMMENT '更新人指针',
  MODIFY COLUMN SSD_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN SSD_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN SSD_Submit varchar(27) NULL COMMENT '是否提交（全N）',
  MODIFY COLUMN SSD_Advice string NULL COMMENT '健康指导建议',
  MODIFY COLUMN SSD_ParRef int(11) NULL COMMENT '父级引用',
  MODIFY COLUMN SSD_ChildSub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN SSD_DiagnoseConclusion varchar(1800) NULL COMMENT '诊断结论 (ALL NULL)';

-- ---------- ods_his_dhc_pe_ssresult ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 9 条
ALTER TABLE ods_his_dhc_pe_ssresult
  MODIFY COLUMN SSR_RowId varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN SSR_RLT_DR int(11) NULL COMMENT '结果类型指针',
  MODIFY COLUMN SSR_UpdateUser_DR varchar(450) NULL COMMENT '更新人指针',
  MODIFY COLUMN SSR_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN SSR_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN SSR_Submit varchar(27) NULL COMMENT '是否提交 (ALL NULL)',
  MODIFY COLUMN SSR_ParRef int(11) NULL COMMENT '父级引用',
  MODIFY COLUMN SSR_ChildSub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN SSR_Remark varchar(1800) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_pe_station ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_dhc_pe_station
  MODIFY COLUMN st_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN st_code varchar(24) NULL COMMENT '科室编码',
  MODIFY COLUMN st_desc varchar(240) NULL COMMENT '科室名称',
  MODIFY COLUMN st_place varchar(300) NULL COMMENT '科室位置',
  MODIFY COLUMN st_sequence int(11) NULL COMMENT '排序号',
  MODIFY COLUMN st_active varchar(18) NULL COMMENT '是否启用',
  MODIFY COLUMN st_autoaudit varchar(300) NULL COMMENT '自动审核标志',
  MODIFY COLUMN st_layouttype varchar(300) NULL COMMENT '布局类型',
  MODIFY COLUMN st_buttontype varchar(300) NULL COMMENT '按钮类型',
  MODIFY COLUMN st_reportsequence varchar(300) NULL COMMENT '报告排序号';

-- ---------- ods_his_dhc_pe_stationloc ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_dhc_pe_stationloc
  MODIFY COLUMN STL_RowId varchar(1524) NOT NULL COMMENT '主键',
  MODIFY COLUMN STL_LocDesc varchar(300) NULL COMMENT '科室名称',
  MODIFY COLUMN STL_LocSort int(11) NULL COMMENT '序号',
  MODIFY COLUMN STL_ParRef int(11) NULL COMMENT '父引用ID（全7）',
  MODIFY COLUMN STL_ChildSub varchar(96) NULL COMMENT '子序号';

-- ---------- ods_his_dhc_pe_stationorder ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_dhc_pe_stationorder
  MODIFY COLUMN STORD_RowId varchar(1524) NOT NULL COMMENT '主键',
  MODIFY COLUMN STORD_ARCIM_DR varchar(300) NULL COMMENT '收费项目指针',
  MODIFY COLUMN STORD_Diet varchar(72) NULL COMMENT '是否餐前',
  MODIFY COLUMN STORD_ARCOS_DR varchar(300) NULL COMMENT '套餐 (ALL NULL)指针',
  MODIFY COLUMN STORD_ReportFormat varchar(60) NULL COMMENT '报告格式',
  MODIFY COLUMN STORD_AutoReturn varchar(18) NULL COMMENT '自动回传标志',
  MODIFY COLUMN STORD_Sort varchar(300) NULL COMMENT '排序号 (Almost NULL)',
  MODIFY COLUMN STORD_ParRef int(11) NULL COMMENT '父级引用',
  MODIFY COLUMN STORD_ChildSub varchar(96) NULL COMMENT '子序号',
  MODIFY COLUMN STORD_Notice varchar(1200) NULL COMMENT '注意事项 (ALL NULL)';

-- ---------- ods_his_dhc_pe_stationsummarize ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_dhc_pe_stationsummarize
  MODIFY COLUMN SS_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN SS_IADM_DR int(11) NULL COMMENT '个人体检指针',
  MODIFY COLUMN SS_ST_DR int(11) NULL COMMENT '科室指针',
  MODIFY COLUMN SS_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN SS_UpdateUser_DR int(11) NULL COMMENT '更新人指针',
  MODIFY COLUMN SS_AduitUser_DR int(11) NULL COMMENT '审核人指针',
  MODIFY COLUMN SS_AduitDate date NULL COMMENT '审核日期',
  MODIFY COLUMN SS_Status varchar(108) NULL COMMENT '审核状态',
  MODIFY COLUMN SS_PAADM varchar(450) NULL COMMENT '体检档案ID',
  MODIFY COLUMN SS_Summarize string NULL COMMENT '科室小结 (ALL NULL)';

-- ---------- ods_his_dhcpecardmonthreportdetail ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhcpecardmonthreportdetail
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN CMRDAPDR int(11) NULL COMMENT '体检档案指针',
  MODIFY COLUMN CMRDPreAmount varchar(450) NULL COMMENT '期初金额（全0）',
  MODIFY COLUMN CMRDAddAmount varchar(450) NULL COMMENT '增加金额（全0）',
  MODIFY COLUMN CMRDLesAmount varchar(450) NULL COMMENT '减少金额（全0）',
  MODIFY COLUMN CMRDBackAmount varchar(450) NULL COMMENT '退卡金额（全0）',
  MODIFY COLUMN CMRDOutAmount varchar(450) NULL COMMENT '注销金额（全0）',
  MODIFY COLUMN CMRDCurAmount varchar(450) NULL COMMENT '期末金额',
  MODIFY COLUMN CMRDMoveOutAmount varchar(450) NULL COMMENT '转出金额',
  MODIFY COLUMN CMRDMoveInAmount varchar(450) NULL COMMENT '转入金额',
  MODIFY COLUMN ParentRef int(11) NULL COMMENT '父级引用（全1）',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号';

-- ---------- ods_his_dhcpenetsetsitemdetail ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhcpenetsetsitemdetail
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN NSID_Desc varchar(2700) NULL COMMENT '项目名称',
  MODIFY COLUMN NSID_Sort int(11) NULL COMMENT '排序号',
  MODIFY COLUMN NSID_Intent varchar(2700) NULL COMMENT '项目说明',
  MODIFY COLUMN NSIDParRef varchar(2286) NULL COMMENT '父级引用',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号';

-- ---------- ods_his_dhc_pe_advancepayment ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 16 条
ALTER TABLE ods_his_dhc_pe_advancepayment
  MODIFY COLUMN AP_Hospital_DR varchar(270) NULL COMMENT '医院指针→ods_his_ct_hospital.hosp_rowid（全2）',
  MODIFY COLUMN AP_RowID bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN AP_RegNo varchar(270) NULL COMMENT '登记号（姓名）',
  MODIFY COLUMN AP_CardNo varchar(270) NULL COMMENT '卡号',
  MODIFY COLUMN AP_Type varchar(99) NULL COMMENT '类型',
  MODIFY COLUMN AP_Amount double NULL COMMENT '剩余金额',
  MODIFY COLUMN AP_Status varchar(270) NULL COMMENT '状态',
  MODIFY COLUMN AP_UpdateDate date NULL COMMENT '建立日期',
  MODIFY COLUMN AP_UpdateTime datetime NULL COMMENT '建立时间',
  MODIFY COLUMN AP_UpdateUser_DR varchar(450) NULL COMMENT '建卡人指针',
  MODIFY COLUMN AP_Remark varchar(2700) NULL COMMENT '备注',
  MODIFY COLUMN AP_1 varchar(270) NULL COMMENT '预留字段1',
  MODIFY COLUMN AP_BeginDate date NULL COMMENT '开始日期',
  MODIFY COLUMN AP_EndDate date NULL COMMENT '结束日期',
  MODIFY COLUMN AP_PassWord varchar(270) NULL COMMENT '密码 (ALL NULL)',
  MODIFY COLUMN Ap_2 varchar(270) NULL COMMENT '预留字段2 (ALL NULL)';

-- ---------- ods_his_dhc_pe_apamountchange ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 21 条
ALTER TABLE ods_his_dhc_pe_apamountchange
  MODIFY COLUMN apac_paymode_dr varchar(450) NULL COMMENT '支付方式指针→ods_his_ct_paymode.CTPM_RowId',
  MODIFY COLUMN apac_hospital_dr varchar(270) NULL COMMENT '医院指针→ods_his_ct_hospital.hosp_rowid（全2）',
  MODIFY COLUMN apac_rowid varchar(2286) NOT NULL COMMENT '主键（复合）',
  MODIFY COLUMN apac_type varchar(270) NULL COMMENT '类型',
  MODIFY COLUMN apac_amount int(11) NULL COMMENT '发生金额',
  MODIFY COLUMN apac_remainamount int(11) NULL COMMENT '剩余金额',
  MODIFY COLUMN apac_sourceno varchar(270) NULL COMMENT '来源单号（复合）',
  MODIFY COLUMN apac_updatedate date NULL COMMENT '发生日期',
  MODIFY COLUMN apac_updatetime datetime NULL COMMENT '发生时间',
  MODIFY COLUMN apac_updateuser_dr varchar(450) NULL COMMENT '操作员指针',
  MODIFY COLUMN apac_remark varchar(2700) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN apac_report_dr int(11) NULL COMMENT '日结 (Almost NULL)指针',
  MODIFY COLUMN apac_1 varchar(270) NULL COMMENT '标志1',
  MODIFY COLUMN apac_2 varchar(270) NULL COMMENT '标志2',
  MODIFY COLUMN apac_3 varchar(270) NULL COMMENT '标志3',
  MODIFY COLUMN apac_rpdate date NULL COMMENT '日结日期 (Almost NULL)',
  MODIFY COLUMN apac_rptime datetime NULL COMMENT '日结时间 (Almost NULL)',
  MODIFY COLUMN apac_rpuser varchar(279) NULL COMMENT '日结人 (Almost NULL)指针',
  MODIFY COLUMN apac_parref int(11) NULL COMMENT '父记录ID',
  MODIFY COLUMN apac_childsub int(11) NULL COMMENT '子记录序号',
  MODIFY COLUMN apac_4 varchar(270) NULL COMMENT '标志4 (ALL NULL)';

-- ---------- ods_his_dhc_pe_gbaseinfo ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 20 条
ALTER TABLE ods_his_dhc_pe_gbaseinfo
  MODIFY COLUMN GBI_PAPMI_DR varchar(450) NULL COMMENT '患者主索引指针→ods_his_pa_patmas.PAPMI_RowId',
  MODIFY COLUMN GBI_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN GBI_Code varchar(144) NULL COMMENT '单位编码',
  MODIFY COLUMN GBI_Desc varchar(450) NULL COMMENT '单位名称',
  MODIFY COLUMN GBI_Principal varchar(900) NULL COMMENT '负责人',
  MODIFY COLUMN GBI_Linkman1 varchar(450) NULL COMMENT '联系人1',
  MODIFY COLUMN GBI_Linkman2 varchar(90) NULL COMMENT '联系人2 (Almost NULL)',
  MODIFY COLUMN GBI_Tel1 varchar(180) NULL COMMENT '联系电话1',
  MODIFY COLUMN GBI_Tel2 varchar(180) NULL COMMENT '联系电话2 (Almost NULL)',
  MODIFY COLUMN GBI_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN GBI_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN GBI_UpdateUser_DR varchar(450) NULL COMMENT '更新人指针',
  MODIFY COLUMN GBI_CRMNo varchar(180) NULL COMMENT 'CRM编号',
  MODIFY COLUMN GBI_Address varchar(900) NULL COMMENT '地址 (ALL NULL)',
  MODIFY COLUMN GBI_PostalCode varchar(54) NULL COMMENT '邮政编码 (ALL NULL)',
  MODIFY COLUMN GBI_Bank varchar(450) NULL COMMENT '开户银行 (ALL NULL)',
  MODIFY COLUMN GBI_Account varchar(270) NULL COMMENT '银行账号 (ALL NULL)',
  MODIFY COLUMN GBI_FAX varchar(180) NULL COMMENT '传真 (ALL NULL)',
  MODIFY COLUMN GBI_Rebate int(11) NULL COMMENT '返点 (ALL NULL)',
  MODIFY COLUMN GBI_Email varchar(270) NULL COMMENT '电子邮件 (ALL NULL)';

-- ---------- ods_his_dhc_pe_invprt ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 28 条
ALTER TABLE ods_his_dhc_pe_invprt
  MODIFY COLUMN prt_arrcp_dr varchar(150) NULL COMMENT '收款凭证指针→ods_his_ar_receipts.arrcp_rowid',
  MODIFY COLUMN prt_hospital_dr varchar(90) NULL COMMENT '医院指针→ods_his_ct_hospital.hosp_rowid（全2）',
  MODIFY COLUMN prt_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN prt_invno varchar(90) NULL COMMENT '发票号',
  MODIFY COLUMN prt_paadm_dr varchar(150) NULL COMMENT '个人登记指针',
  MODIFY COLUMN prt_pb_dr int(11) NULL COMMENT '账单指针',
  MODIFY COLUMN prt_deposit decimal(18, 4) NULL COMMENT '预交金（全0.0000）',
  MODIFY COLUMN prt_acount decimal(18, 4) NULL COMMENT '收费/退费金额',
  MODIFY COLUMN prt_flag varchar(18) NULL COMMENT '标志位',
  MODIFY COLUMN prt_refinv_dr int(11) NULL COMMENT '关联发票指针',
  MODIFY COLUMN prt_user_dr varchar(150) NULL COMMENT '操作员指针',
  MODIFY COLUMN prt_date date NULL COMMENT '日期',
  MODIFY COLUMN prt_time datetime NULL COMMENT '时间',
  MODIFY COLUMN prt_report_dr int(11) NULL COMMENT '日结指针',
  MODIFY COLUMN prt_rpuser_dr varchar(150) NULL COMMENT '日结人指针',
  MODIFY COLUMN prt_rpdate date NULL COMMENT '日结日期',
  MODIFY COLUMN prt_rptime datetime NULL COMMENT '日结时间',
  MODIFY COLUMN prt_note1 varchar(90) NULL COMMENT '备注1（全0）',
  MODIFY COLUMN prt_rpflag varchar(9) NULL COMMENT '日结标志',
  MODIFY COLUMN prt_verflag varchar(9) NULL COMMENT '审核标志（全N）',
  MODIFY COLUMN prt_yktflag varchar(9) NULL COMMENT '一卡通标志',
  MODIFY COLUMN prt_papmi_dr varchar(150) NULL COMMENT '患者主索引 (ALL NULL)指针',
  MODIFY COLUMN prt_veruser_dr varchar(150) NULL COMMENT '审核人 (ALL NULL)指针',
  MODIFY COLUMN prt_verdate date NULL COMMENT '审核日期 (ALL NULL)',
  MODIFY COLUMN prt_vertime datetime NULL COMMENT '审核时间 (ALL NULL)',
  MODIFY COLUMN prt_invtitle varchar(90) NULL COMMENT '发票抬头 (ALL NULL)',
  MODIFY COLUMN prt_note2 varchar(90) NULL COMMENT '备注2 (ALL NULL)',
  MODIFY COLUMN prt_note3 varchar(90) NULL COMMENT '备注3 (ALL NULL)';

-- ---------- ods_his_dhc_pe_gadm ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 21 条
ALTER TABLE ods_his_dhc_pe_gadm
  MODIFY COLUMN GADM_RowId varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN GADM_GBI_DR int(11) NULL COMMENT '团体客户指针',
  MODIFY COLUMN GADM_CRMGADM varchar(180) NULL COMMENT '对应预约团体ADM号',
  MODIFY COLUMN GADM_DelegateADM_DR varchar(450) NULL COMMENT '团体代表ADM指针',
  MODIFY COLUMN GADM_AdmDate date NULL COMMENT '体检日期',
  MODIFY COLUMN GADM_AdmTime datetime NULL COMMENT '体检时间',
  MODIFY COLUMN GADM_Status varchar(135) NULL COMMENT '状态',
  MODIFY COLUMN GADM_AsCharged varchar(27) NULL COMMENT '视同收费',
  MODIFY COLUMN GADM_AddOrdItem varchar(27) NULL COMMENT '是否公费加项',
  MODIFY COLUMN GADM_AddOrdItemLimit varchar(27) NULL COMMENT '加项金额限制',
  MODIFY COLUMN GADM_AddOrdItemAmount decimal(15, 2) NULL COMMENT '允许加项金额（全600.00） (Almost NULL)',
  MODIFY COLUMN GADM_AddPhcItem varchar(27) NULL COMMENT '允许加药',
  MODIFY COLUMN GADM_AddPhcItemLimit varchar(27) NULL COMMENT '加药金额限制（全N）',
  MODIFY COLUMN GADM_DisChargedMode varchar(99) NULL COMMENT '结算方式',
  MODIFY COLUMN GADM_Remark varchar(2700) NULL COMMENT '备注',
  MODIFY COLUMN GADM_UpdateUser_DR varchar(450) NULL COMMENT '更新人 (Almost NULL)指针',
  MODIFY COLUMN GADM_UpdateDate date NULL COMMENT '更新日期 (Almost NULL)',
  MODIFY COLUMN GADM_AddPhcItemAmount decimal(15, 2) NULL COMMENT '允许加药金额 (ALL NULL)',
  MODIFY COLUMN GADM_GReportSend varchar(90) NULL COMMENT '团体报告发送 (ALL NULL)',
  MODIFY COLUMN GADM_IReportSend varchar(45) NULL COMMENT '个人报告发送 (ALL NULL)',
  MODIFY COLUMN GADM_UpdateTime datetime NULL COMMENT '更新时间 (ALL NULL)';

-- ---------- ods_his_dhc_pe_gsdiagnosis ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 14 条
ALTER TABLE ods_his_dhc_pe_gsdiagnosis
  MODIFY COLUMN GSD_RowId varchar(2286) NOT NULL COMMENT '主键（复合）',
  MODIFY COLUMN GSD_ED_DR int(11) NULL COMMENT '诊断指针',
  MODIFY COLUMN GSD_SSD_DR varchar(2286) NULL COMMENT '诊断 (Almost NULL)指针（复合）',
  MODIFY COLUMN GSD_ReportPrint varchar(27) NULL COMMENT '报告打印标志（全Y）',
  MODIFY COLUMN GSD_UpdateUser_DR varchar(450) NULL COMMENT '更新人指针',
  MODIFY COLUMN GSD_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN GSD_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN GSD_GenType varchar(54) NULL COMMENT '诊断来源',
  MODIFY COLUMN GSD_Advice string NULL COMMENT '总检建议',
  MODIFY COLUMN GSD_Sort int(11) NULL COMMENT '顺序',
  MODIFY COLUMN GSD_Status varchar(450) NULL COMMENT '状态',
  MODIFY COLUMN GSD_ParRef int(11) NULL COMMENT '父记录ID',
  MODIFY COLUMN GSD_ChildSub int(11) NULL COMMENT '子记录序号',
  MODIFY COLUMN GSD_DiagnoseConclusion varchar(4500) NULL COMMENT '诊断结论 (ALL NULL)';

-- ---------- ods_his_dhc_pe_gteam ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 18 条
ALTER TABLE ods_his_dhc_pe_gteam
  MODIFY COLUMN GT_RowId varchar(2286) NOT NULL COMMENT '主键（复合）',
  MODIFY COLUMN GT_Desc varchar(270) NULL COMMENT '分组名称',
  MODIFY COLUMN GT_CRMTeam varchar(180) NULL COMMENT 'CRM分组号（复合）',
  MODIFY COLUMN GT_AddOrdItem varchar(27) NULL COMMENT '是否公费加项',
  MODIFY COLUMN GT_AddOrdItemLimit varchar(27) NULL COMMENT '加项金额限制',
  MODIFY COLUMN GT_AddOrdItemAmount int(11) NULL COMMENT '允许加项金额 (Almost NULL)',
  MODIFY COLUMN GT_AddPhcItem varchar(27) NULL COMMENT '允许加药',
  MODIFY COLUMN GT_AddPhcItemLimit varchar(27) NULL COMMENT '加药金额限制（全N）',
  MODIFY COLUMN GT_Sex varchar(9) NULL COMMENT '性别',
  MODIFY COLUMN GT_UpperLimit int(11) NULL COMMENT '年龄上限',
  MODIFY COLUMN GT_LowerLimit int(11) NULL COMMENT '年龄下限',
  MODIFY COLUMN GT_Married varchar(18) NULL COMMENT '婚姻状况',
  MODIFY COLUMN GT_parref varchar(2286) NULL COMMENT '父记录ID（团体ADM）',
  MODIFY COLUMN GT_childSub int(11) NULL COMMENT '子记录序号',
  MODIFY COLUMN GT_AddPhcItemAmount int(11) NULL COMMENT '允许加药金额 (ALL NULL)',
  MODIFY COLUMN GT_UpdateUser_DR varchar(450) NULL COMMENT '操作员 (ALL NULL)指针',
  MODIFY COLUMN GT_UpdateDate date NULL COMMENT '更新日期 (ALL NULL)',
  MODIFY COLUMN GT_UpdateTime datetime NULL COMMENT '更新时间 (ALL NULL)';

-- ---------- ods_his_dhc_pe_iadm ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 22 条
ALTER TABLE ods_his_dhc_pe_iadm
  MODIFY COLUMN IADM_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN IADM_PAADM_DR varchar(450) NULL COMMENT 'MedTrak ADM指针',
  MODIFY COLUMN IADM_GADM_DR int(11) NULL COMMENT '对应团体ADM指针',
  MODIFY COLUMN IADM_GTeam_DR varchar(2286) NULL COMMENT '对应组ADM指针（复合）',
  MODIFY COLUMN IADM_CRMADM int(11) NULL COMMENT '对应预约个人ADM号',
  MODIFY COLUMN IADM_AdmDate date NULL COMMENT '体检日期',
  MODIFY COLUMN IADM_AdmTime datetime NULL COMMENT '体检时间',
  MODIFY COLUMN IADM_AsCharged varchar(27) NULL COMMENT '视同收费',
  MODIFY COLUMN IADM_Status varchar(135) NULL COMMENT '状态',
  MODIFY COLUMN IADM_AddOrdItem varchar(27) NULL COMMENT '是否公费加项',
  MODIFY COLUMN IADM_AddOrdItemLimit varchar(27) NULL COMMENT '加项金额限制',
  MODIFY COLUMN IADM_AddPhcItem varchar(27) NULL COMMENT '允许加药',
  MODIFY COLUMN IADM_AddPhcItemLimit varchar(27) NULL COMMENT '加药金额限制（全N）',
  MODIFY COLUMN IADM_DisChargedMode varchar(99) NULL COMMENT '结算方式',
  MODIFY COLUMN IADM_UpdateUser_DR varchar(450) NULL COMMENT '更新人指针',
  MODIFY COLUMN IADM_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN IADM_AddOrdItemAmount int(11) NULL COMMENT '允许加项金额 (ALL NULL)',
  MODIFY COLUMN IADM_AddPhcItemAmount int(11) NULL COMMENT '允许加药金额 (ALL NULL)',
  MODIFY COLUMN IADM_IReportSend varchar(90) NULL COMMENT '个人报告发送 (ALL NULL)',
  MODIFY COLUMN IADM_Diet varchar(27) NULL COMMENT '饮食 (ALL NULL)',
  MODIFY COLUMN IADM_Remark varchar(900) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN IADM_UpdateTime datetime NULL COMMENT '更新时间 (ALL NULL)';

-- ---------- ods_his_dhc_pe_orderdetail ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 14 条
ALTER TABLE ods_his_dhc_pe_orderdetail
  MODIFY COLUMN OD_RowId varchar(1500) NOT NULL COMMENT '主键（复合）',
  MODIFY COLUMN OD_Desc varchar(300) NULL COMMENT '项目名称',
  MODIFY COLUMN OD_Type varchar(48) NULL COMMENT '项目类型',
  MODIFY COLUMN OD_Expression varchar(300) NULL COMMENT '表达式 (Almost NULL)',
  MODIFY COLUMN OD_Unit varchar(180) NULL COMMENT '单位',
  MODIFY COLUMN OD_Summary varchar(60) NULL COMMENT '是否进入小结',
  MODIFY COLUMN OD_Advice varchar(18) NULL COMMENT '是否有建议项',
  MODIFY COLUMN OD_Explain varchar(300) NULL COMMENT '说明 (Almost NULL)',
  MODIFY COLUMN OD_Sequence int(11) NULL COMMENT '顺序号',
  MODIFY COLUMN OD_Sex varchar(36) NULL COMMENT '性别',
  MODIFY COLUMN OD_LabtrakCode varchar(300) NULL COMMENT '检验项目编码',
  MODIFY COLUMN OD_Code varchar(300) NULL COMMENT '项目编号',
  MODIFY COLUMN OD_ParRef int(11) NULL COMMENT '父记录ID',
  MODIFY COLUMN OD_ChildSub int(11) NULL COMMENT '子记录序号';

-- ---------- ods_his_dhc_pe_preaudit ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 24 条
ALTER TABLE ods_his_dhc_pe_preaudit
  MODIFY COLUMN PA_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN PA_ADMType varchar(9) NULL COMMENT 'ADM类型',
  MODIFY COLUMN PA_CRMADM varchar(180) NULL COMMENT 'CRM ADM号',
  MODIFY COLUMN PA_GIADM varchar(180) NULL COMMENT '到达后ADM号',
  MODIFY COLUMN PA_Rebate decimal(15, 2) NULL COMMENT '折扣率',
  MODIFY COLUMN PA_AccountAmount decimal(15, 2) NULL COMMENT '应收金额',
  MODIFY COLUMN PA_DiscountedAmount decimal(15, 2) NULL COMMENT '打折后金额',
  MODIFY COLUMN PA_SaleAmount decimal(15, 2) NULL COMMENT '销售金额',
  MODIFY COLUMN PA_FactAmount decimal(15, 2) NULL COMMENT '最终金额',
  MODIFY COLUMN PA_AuditedStatus varchar(135) NULL COMMENT '审核状态',
  MODIFY COLUMN PA_AuditUser_DR varchar(450) NULL COMMENT '审核人 (Almost NULL)指针',
  MODIFY COLUMN PA_AuditDate date NULL COMMENT '审核日期 (Almost NULL)',
  MODIFY COLUMN PA_AuditTime datetime NULL COMMENT '审核时间 (Almost NULL)',
  MODIFY COLUMN PA_ChargedStatus varchar(135) NULL COMMENT '收费状态',
  MODIFY COLUMN PA_CancelUser_DR varchar(450) NULL COMMENT '取消审核人 (Almost NULL)指针',
  MODIFY COLUMN PA_CancelDate date NULL COMMENT '取消审核日期 (Almost NULL)',
  MODIFY COLUMN PA_CancelTime datetime NULL COMMENT '取消审核时间 (Almost NULL)',
  MODIFY COLUMN PA_PrivilegeMode varchar(126) NULL COMMENT '优惠形式',
  MODIFY COLUMN PA_Type varchar(72) NULL COMMENT '类型',
  MODIFY COLUMN PA_Status varchar(45) NULL COMMENT '状态',
  MODIFY COLUMN PA_CRMTeam varchar(180) NULL COMMENT '分组ID（复合）',
  MODIFY COLUMN PA_ContractNo varchar(270) NULL COMMENT '合同编号 (ALL NULL)',
  MODIFY COLUMN PA_Remark varchar(900) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN PA_GTeam varchar(180) NULL COMMENT '团体分组（复合） (ALL NULL)';

-- ---------- ods_his_dhc_pe_pregadm ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 26 条
ALTER TABLE ods_his_dhc_pe_pregadm
  MODIFY COLUMN PGADM_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN PGADM_PGBI_DR int(11) NULL COMMENT '预团体客户指针',
  MODIFY COLUMN PGADM_BookDateBegin date NULL COMMENT '预约体检开始日期',
  MODIFY COLUMN PGADM_BookDateEnd date NULL COMMENT '预约体检结束日期',
  MODIFY COLUMN PGADM_BookTime datetime NULL COMMENT '预约体检时间',
  MODIFY COLUMN PGADM_Status varchar(135) NULL COMMENT '状态',
  MODIFY COLUMN PGADM_AsCharged varchar(27) NULL COMMENT '视同收费',
  MODIFY COLUMN PGADM_AddOrdItem varchar(27) NULL COMMENT '公费加项',
  MODIFY COLUMN PGADM_AddOrdItemLimit varchar(27) NULL COMMENT '加项金额限制',
  MODIFY COLUMN PGADM_AddOrdItemAmount int(11) NULL COMMENT '允许加项金额 (Almost NULL)',
  MODIFY COLUMN PGADM_AddPhcItem varchar(27) NULL COMMENT '允许加药',
  MODIFY COLUMN PGADM_AddPhcItemLimit varchar(27) NULL COMMENT '加药金额限制（全N）',
  MODIFY COLUMN PGADM_GReportSend varchar(90) NULL COMMENT '团体报告发送',
  MODIFY COLUMN PGADM_IReportSend varchar(45) NULL COMMENT '个人报告发送',
  MODIFY COLUMN PGADM_DisChargedMode varchar(99) NULL COMMENT '结算方式',
  MODIFY COLUMN PGADM_Remark varchar(2700) NULL COMMENT '备注',
  MODIFY COLUMN PGADM_UpdateUser_DR int(11) NULL COMMENT '更新人指针',
  MODIFY COLUMN PGADM_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PGADM_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN PGADM_DepCode_DR varchar(450) NULL COMMENT '体检科室指针（全88）',
  MODIFY COLUMN PGADM_HPCode varchar(450) NULL COMMENT '单位预约代码',
  MODIFY COLUMN PGADM_PEDeskClerk_DR int(11) NULL COMMENT '预约接待人员 (ALL NULL)指针',
  MODIFY COLUMN PGADM_AddPhcItemAmount int(11) NULL COMMENT '允许加药金额 (ALL NULL)',
  MODIFY COLUMN PGADM_DelayDate date NULL COMMENT '延迟日期 (ALL NULL)',
  MODIFY COLUMN PGADM_Sales_DR int(11) NULL COMMENT '业务员 (ALL NULL)指针',
  MODIFY COLUMN PGADM_Contract_DR int(11) NULL COMMENT '合同 (ALL NULL)指针';

-- ---------- ods_his_dhc_pe_pregbaseinfo ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 15 条
ALTER TABLE ods_his_dhc_pe_pregbaseinfo
  MODIFY COLUMN PGBI_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN PGBI_Code varchar(144) NULL COMMENT '单位编码',
  MODIFY COLUMN PGBI_Desc varchar(450) NULL COMMENT '单位名称',
  MODIFY COLUMN PGBI_Linkman1 varchar(450) NULL COMMENT '联系人1',
  MODIFY COLUMN PGBI_Tel1 varchar(180) NULL COMMENT '联系电话1',
  MODIFY COLUMN PGBI_Tel2 varchar(180) NULL COMMENT '联系电话2 (Almost NULL)',
  MODIFY COLUMN PGBI_Linkman2 varchar(90) NULL COMMENT '联系人2 (Almost NULL)',
  MODIFY COLUMN PGBI_PAPMINo varchar(108) NULL COMMENT '就诊卡号',
  MODIFY COLUMN PGBI_Address varchar(900) NULL COMMENT '地址 (ALL NULL)',
  MODIFY COLUMN PGBI_Postalcode varchar(54) NULL COMMENT '邮政编码 (ALL NULL)',
  MODIFY COLUMN PGBI_Bank varchar(450) NULL COMMENT '开户银行 (ALL NULL)',
  MODIFY COLUMN PGBI_Account varchar(270) NULL COMMENT '银行账号 (ALL NULL)',
  MODIFY COLUMN PGBI_Email varchar(270) NULL COMMENT '电子邮件 (ALL NULL)',
  MODIFY COLUMN PGBI_FAX varchar(180) NULL COMMENT '传真 (ALL NULL)',
  MODIFY COLUMN PGBI_Rebate int(11) NULL COMMENT '折扣率 (ALL NULL)';

-- ---------- ods_his_dhc_pe_pregteam ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 22 条
ALTER TABLE ods_his_dhc_pe_pregteam
  MODIFY COLUMN PGT_RowId varchar(2286) NOT NULL COMMENT '主键（复合）',
  MODIFY COLUMN PGT_Desc varchar(270) NULL COMMENT '分组名称',
  MODIFY COLUMN PGT_BookDateBegin date NULL COMMENT '预约开始日期',
  MODIFY COLUMN PGT_BookDateEnd date NULL COMMENT '预约结束日期',
  MODIFY COLUMN PGT_BookTime datetime NULL COMMENT '预约时间',
  MODIFY COLUMN PGT_AddOrdItem varchar(27) NULL COMMENT '公费加项',
  MODIFY COLUMN PGT_AddOrdItemLimit varchar(27) NULL COMMENT '加项金额限制',
  MODIFY COLUMN PGT_AddOrdItemAmount int(11) NULL COMMENT '允许加项金额 (Almost NULL)',
  MODIFY COLUMN PGT_AddPhcItem varchar(27) NULL COMMENT '允许加药',
  MODIFY COLUMN PGT_AddPhcItemLimit varchar(27) NULL COMMENT '加药金额限制（全N）',
  MODIFY COLUMN PGT_Sex varchar(9) NULL COMMENT '性别',
  MODIFY COLUMN PGT_UpperLimit int(11) NULL COMMENT '年龄上限',
  MODIFY COLUMN PGT_LowerLimit int(11) NULL COMMENT '年龄下限',
  MODIFY COLUMN PGT_Married varchar(18) NULL COMMENT '婚姻状况',
  MODIFY COLUMN PGT_UpdateUser_DR varchar(450) NULL COMMENT '操作员指针',
  MODIFY COLUMN PGT_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PGT_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN PGT_DisChargedMode varchar(99) NULL COMMENT '结算方式',
  MODIFY COLUMN PGT_ChildSub varchar(2286) NULL COMMENT '子记录序号',
  MODIFY COLUMN PGT_ParRef int(11) NULL COMMENT '父记录ID（团体ADM）',
  MODIFY COLUMN PGT_PEDeskClerk_DR varchar(450) NULL COMMENT '预约接待人员 (ALL NULL)指针',
  MODIFY COLUMN PGT_AddPhcItemAmount int(11) NULL COMMENT '允许加药金额 (ALL NULL)';

-- ---------- ods_his_dhc_pe_pregtorditem ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 17 条
ALTER TABLE ods_his_dhc_pe_pregtorditem
  MODIFY COLUMN PGTOI_RowId varchar(2286) NOT NULL COMMENT '主键（复合）',
  MODIFY COLUMN PGTOI_ItmMast_DR varchar(450) NULL COMMENT '医嘱指针（复合）',
  MODIFY COLUMN PGTOI_OrdEnt_DR varchar(2286) NULL COMMENT '医嘱套 (Almost NULL)指针（复合）',
  MODIFY COLUMN PGTOI_FactAmount decimal(15, 2) NULL COMMENT '项目销售金额',
  MODIFY COLUMN PGTOI_PrivilegeMode varchar(135) NULL COMMENT '优惠形式',
  MODIFY COLUMN PGTOI_Privilege varchar(135) NULL COMMENT '优惠内容',
  MODIFY COLUMN PGTOI_AsCharged varchar(27) NULL COMMENT '视同收费',
  MODIFY COLUMN PGTOI_UpdateUser_DR varchar(450) NULL COMMENT '操作员指针',
  MODIFY COLUMN PGTOI_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PGTOI_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN PGTOI_AccountAmount decimal(15, 2) NULL COMMENT '应收金额',
  MODIFY COLUMN PGTOI_PAudit_DR int(11) NULL COMMENT '审核指针',
  MODIFY COLUMN PGTOI_ItemStat varchar(45) NULL COMMENT '项目状态',
  MODIFY COLUMN PGTOI_ItemRecLoc_DR varchar(450) NULL COMMENT '接收科室指针',
  MODIFY COLUMN PGTOI_ParRef varchar(2286) NULL COMMENT '父记录ID（复合）',
  MODIFY COLUMN PGTOI_ChildSub int(11) NULL COMMENT '子记录序号',
  MODIFY COLUMN PGTOI_ARCOS_DR varchar(450) NULL COMMENT '医嘱套 (ALL NULL)指针';

-- ---------- ods_his_dhc_pe_preiadm ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 29 条
ALTER TABLE ods_his_dhc_pe_preiadm
  MODIFY COLUMN PIADM_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN PIADM_PIBI_DR int(11) NULL COMMENT '预登记个人信息指针',
  MODIFY COLUMN PIADM_PGADM_DR int(11) NULL COMMENT '对应团体ADM指针',
  MODIFY COLUMN PIADM_PGTeam_DR varchar(2286) NULL COMMENT '对应组ADM指针（复合）',
  MODIFY COLUMN PIADM_BookDateBegin date NULL COMMENT '预约开始日期',
  MODIFY COLUMN PIADM_BookDateEnd date NULL COMMENT '预约结束日期',
  MODIFY COLUMN PIADM_BookTime datetime NULL COMMENT '预约时间',
  MODIFY COLUMN PIADM_Status varchar(135) NULL COMMENT '状态',
  MODIFY COLUMN PIADM_AsCharged varchar(27) NULL COMMENT '视同收费',
  MODIFY COLUMN PIADM_AddOrdItem varchar(27) NULL COMMENT '公费加项',
  MODIFY COLUMN PIADM_AddOrdItemLimit varchar(27) NULL COMMENT '加项金额限制',
  MODIFY COLUMN PIADM_AddOrdItemAmount decimal(15, 2) NULL COMMENT '允许加项金额',
  MODIFY COLUMN PIADM_AddPhcItem varchar(27) NULL COMMENT '允许加药',
  MODIFY COLUMN PIADM_AddPhcItemLimit varchar(27) NULL COMMENT '加药金额限制（全N）',
  MODIFY COLUMN PIADM_IReportSend varchar(90) NULL COMMENT '报告发送',
  MODIFY COLUMN PIADM_DisChargedMode varchar(99) NULL COMMENT '结算方式',
  MODIFY COLUMN PIADM_Vip varchar(18) NULL COMMENT 'VIP等级',
  MODIFY COLUMN PIADM_UpdateUser_DR int(11) NULL COMMENT '更新人指针',
  MODIFY COLUMN PIADM_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PIADM_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN PIADM_Type varchar(900) NULL COMMENT '体检类型 (Almost NULL)',
  MODIFY COLUMN PIADM_DepCode_DR varchar(450) NULL COMMENT '就诊科室指针',
  MODIFY COLUMN PIADM_HPNo varchar(135) NULL COMMENT '体检号',
  MODIFY COLUMN PIADM_ReCheckFlag varchar(135) NULL COMMENT '复查标志',
  MODIFY COLUMN PIADM_PEDeskClerk_DR int(11) NULL COMMENT '预约接待人员 (ALL NULL)指针',
  MODIFY COLUMN PIADM_AddPhcItemAmount decimal(15, 2) NULL COMMENT '允许加药金额 (ALL NULL)',
  MODIFY COLUMN PIADM_DelayDate date NULL COMMENT '延迟日期 (ALL NULL)',
  MODIFY COLUMN PIADM_Remark varchar(2700) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN PIADM_Sales_DR int(11) NULL COMMENT '业务员 (ALL NULL)指针';

-- ---------- ods_his_dhc_pe_preibaseinfo ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 21 条
ALTER TABLE ods_his_dhc_pe_preibaseinfo
  MODIFY COLUMN PIBI_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN PIBI_DOB date NULL COMMENT '出生日期',
  MODIFY COLUMN PIBI_IDCard varchar(180) NULL COMMENT '身份证号',
  MODIFY COLUMN PIBI_PAPMINo varchar(135) NULL COMMENT '登记号',
  MODIFY COLUMN PIBI_Name varchar(360) NULL COMMENT '姓名',
  MODIFY COLUMN PIBI_Sex_DR varchar(450) NULL COMMENT '性别指针',
  MODIFY COLUMN PIBI_PatType_DR varchar(450) NULL COMMENT '受检人类型指针',
  MODIFY COLUMN PIBI_Tel1 varchar(180) NULL COMMENT '电话号码1',
  MODIFY COLUMN PIBI_Tel2 varchar(180) NULL COMMENT '电话号码2',
  MODIFY COLUMN PIBI_MobilePhone varchar(180) NULL COMMENT '移动电话',
  MODIFY COLUMN PIBI_Position varchar(450) NULL COMMENT '职位',
  MODIFY COLUMN PIBI_Company varchar(450) NULL COMMENT '公司（实为地址）',
  MODIFY COLUMN PIBI_Address varchar(540) NULL COMMENT '联系地址',
  MODIFY COLUMN PIBI_Nation_DR varchar(450) NULL COMMENT '民族 (Almost NULL)指针',
  MODIFY COLUMN PIBI_Married_DR varchar(450) NULL COMMENT '婚姻状况指针',
  MODIFY COLUMN PIBI_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PIBI_UpdateUser_DR varchar(450) NULL COMMENT '更新人指针',
  MODIFY COLUMN PIBI_Vocation varchar(270) NULL COMMENT '职业 (ALL NULL)',
  MODIFY COLUMN PIBI_Postalcode varchar(54) NULL COMMENT '邮政编码 (ALL NULL)',
  MODIFY COLUMN PIBI_Email varchar(450) NULL COMMENT '电子邮件 (ALL NULL)',
  MODIFY COLUMN PIBI_Blood_DR varchar(450) NULL COMMENT '血型 (ALL NULL)指针';

-- ---------- ods_his_dhc_pe_preiorditem ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 20 条
ALTER TABLE ods_his_dhc_pe_preiorditem
  MODIFY COLUMN pioi_rowid varchar(2286) NOT NULL COMMENT '主键（复合）',
  MODIFY COLUMN pioi_itmmast_dr varchar(450) NULL COMMENT '医嘱指针（复合）',
  MODIFY COLUMN pioi_ordent_dr varchar(2286) NULL COMMENT '医嘱套 (Almost NULL)指针（复合）',
  MODIFY COLUMN pioi_gtoi_dr varchar(2286) NULL COMMENT '团体分组项目指针（复合）',
  MODIFY COLUMN pioi_factamount decimal(15, 2) NULL COMMENT '销售金额',
  MODIFY COLUMN pioi_ascharged varchar(27) NULL COMMENT '视同收费',
  MODIFY COLUMN pioi_updateuser_dr varchar(450) NULL COMMENT '操作员指针',
  MODIFY COLUMN pioi_updatedate date NULL COMMENT '更新日期',
  MODIFY COLUMN pioi_updatetime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN pioi_accountamount decimal(15, 2) NULL COMMENT '应收金额',
  MODIFY COLUMN pioi_type varchar(72) NULL COMMENT '类型',
  MODIFY COLUMN pioi_itemstat varchar(45) NULL COMMENT '项目状态',
  MODIFY COLUMN pioi_itemrecloc_dr varchar(450) NULL COMMENT '接收科室指针',
  MODIFY COLUMN pioi_parref int(11) NULL COMMENT '父记录ID',
  MODIFY COLUMN pioi_childsub int(11) NULL COMMENT '子记录序号',
  MODIFY COLUMN pioi_arcos_dr varchar(450) NULL COMMENT '医嘱套 (ALL NULL)指针',
  MODIFY COLUMN pioi_addorditem varchar(27) NULL COMMENT '项目费用类别 (ALL NULL)',
  MODIFY COLUMN pioi_privilegemode varchar(135) NULL COMMENT '优惠形式 (ALL NULL)',
  MODIFY COLUMN pioi_privilege varchar(135) NULL COMMENT '优惠内容 (ALL NULL)',
  MODIFY COLUMN pioi_paudit_dr int(11) NULL COMMENT '审核 (ALL NULL)指针';

-- ---------- ods_his_dhc_pe_report ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 17 条
ALTER TABLE ods_his_dhc_pe_report
  MODIFY COLUMN RPT_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN RPT_IADM_DR int(11) NULL COMMENT '个人ADM指针',
  MODIFY COLUMN RPT_Status varchar(72) NULL COMMENT '报告状态',
  MODIFY COLUMN RPT_AduitUser_DR varchar(450) NULL COMMENT '审核人指针',
  MODIFY COLUMN RPT_AduitDate date NULL COMMENT '审核日期',
  MODIFY COLUMN RPT_PrintUser_DR varchar(450) NULL COMMENT '打印人指针',
  MODIFY COLUMN RPT_PrintDate date NULL COMMENT '打印日期',
  MODIFY COLUMN RPT_SendUser_DR varchar(450) NULL COMMENT '发送人指针',
  MODIFY COLUMN RPT_SendDate date NULL COMMENT '发送日期',
  MODIFY COLUMN RPT_GADM_DR int(11) NULL COMMENT '团体ADM (Almost NULL)指针',
  MODIFY COLUMN RPT_CompleteDate date NULL COMMENT '完成日期',
  MODIFY COLUMN RPT_CompleteUser_DR varchar(450) NULL COMMENT '完成者指针',
  MODIFY COLUMN RPT_PrintTime date NULL COMMENT '打印时间',
  MODIFY COLUMN RPT_CompleteTime datetime NULL COMMENT '完成时间',
  MODIFY COLUMN RPT_SendTime datetime NULL COMMENT '发送时间',
  MODIFY COLUMN RPT_PrintFormat varchar(270) NULL COMMENT '打印格式 (ALL NULL)',
  MODIFY COLUMN RPT_AduitTime datetime NULL COMMENT '审核时间 (ALL NULL)';

-- ---------- ods_his_dhc_pe_result ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 16 条
ALTER TABLE ods_his_dhc_pe_result
  MODIFY COLUMN rlt_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN rlt_adm_dr varchar(450) NULL COMMENT '体检人员ADM指针',
  MODIFY COLUMN rlt_arcim_dr varchar(450) NULL COMMENT '大项指针（复合）',
  MODIFY COLUMN rlt_od_dr varchar(2286) NULL COMMENT '细项指针（复合）',
  MODIFY COLUMN rlt_result string NULL COMMENT '检查结果',
  MODIFY COLUMN rlt_user_dr varchar(450) NULL COMMENT '检查医师指针',
  MODIFY COLUMN rlt_updatedate date NULL COMMENT '更新日期',
  MODIFY COLUMN rlt_normal int(11) NULL COMMENT '是否正常',
  MODIFY COLUMN rlt_oeori_dr varchar(450) NULL COMMENT '医嘱项指针（复合）',
  MODIFY COLUMN rlt_updatetime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN rlt_highriskflag varchar(27) NULL COMMENT '高危标志',
  MODIFY COLUMN rlt_followupflag varchar(27) NULL COMMENT '随访标记',
  MODIFY COLUMN rlt_showsort varchar(450) NULL COMMENT '显示顺序',
  MODIFY COLUMN rlt_recorduser_dr varchar(450) NULL COMMENT '保存医生指针',
  MODIFY COLUMN rlt_advice varchar(4500) NULL COMMENT '建议 (ALL NULL)',
  MODIFY COLUMN rlt_templatedesc varchar(2700) NULL COMMENT '模板描述 (ALL NULL)';

-- ---------- ods_his_dhc_pe_invfocusprt ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 15 条
ALTER TABLE ods_his_dhc_pe_invfocusprt
  MODIFY COLUMN IFP_Hospital_DR varchar(270) NULL COMMENT '医院指针→ods_his_ct_hospital.hosp_rowid（全2）',
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN IFP_INV_DR varchar(450) NULL COMMENT '发票指针',
  MODIFY COLUMN IFP_INVNo varchar(450) NULL COMMENT '发票号',
  MODIFY COLUMN IFP_USER_DR int(11) NULL COMMENT '打印发票人指针',
  MODIFY COLUMN IFP_Date date NULL COMMENT '打印日期',
  MODIFY COLUMN IFP_Time datetime NULL COMMENT '打印时间',
  MODIFY COLUMN IFP_ReportFlag varchar(9) NULL COMMENT '是否日结标志（全Y）',
  MODIFY COLUMN IFP_Report_DR int(11) NULL COMMENT '日结指针',
  MODIFY COLUMN IFP_INSUFlag varchar(9) NULL COMMENT '医保标志（全N）',
  MODIFY COLUMN IFP_Invoice_DR int(11) NULL COMMENT '门诊发票指针',
  MODIFY COLUMN IFP_INVType varchar(9) NULL COMMENT '发票类型（全N）',
  MODIFY COLUMN IFP_RPDate date NULL COMMENT '日结日期',
  MODIFY COLUMN IFP_RPTime datetime NULL COMMENT '日结时间',
  MODIFY COLUMN IFP_RPUser varchar(279) NULL COMMENT '日结人指针';

-- ---------- ods_his_dhc_pe_express ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 13 条
ALTER TABLE ods_his_dhc_pe_express
  MODIFY COLUMN E_Sex varchar(450) NULL COMMENT '适用性别',
  MODIFY COLUMN E_AgeRange varchar(450) NULL COMMENT '适用年龄区间',
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN E_Type varchar(450) NULL COMMENT '表达式类型（全ED）',
  MODIFY COLUMN E_SourceID int(11) NULL COMMENT '来源项目ID',
  MODIFY COLUMN E_PreBracket varchar(450) NULL COMMENT '前置括号',
  MODIFY COLUMN E_ItemDR varchar(2286) NULL COMMENT '体检项目指针',
  MODIFY COLUMN E_Operator varchar(450) NULL COMMENT '比较运算符',
  MODIFY COLUMN E_ODStandardDR varchar(2286) NULL COMMENT '判断标准 (ALL NULL)指针',
  MODIFY COLUMN E_Reference varchar(450) NULL COMMENT '参考值',
  MODIFY COLUMN E_AfterBracket varchar(450) NULL COMMENT '后置括号',
  MODIFY COLUMN E_Relation varchar(450) NULL COMMENT '逻辑关系',
  MODIFY COLUMN E_NoBloodFlag varchar(450) NULL COMMENT '免抽血标志';

-- ---------- ods_his_dhc_pe_netordsets ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 13 条
ALTER TABLE ods_his_dhc_pe_netordsets
  MODIFY COLUMN NOS_Sex varchar(450) NULL COMMENT '适用性别',
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN NOS_HisSetsID varchar(450) NULL COMMENT 'HIS套餐ID',
  MODIFY COLUMN NOS_Desc varchar(450) NULL COMMENT '套餐名称',
  MODIFY COLUMN NOS_Price double NULL COMMENT '套餐价格',
  MODIFY COLUMN NOS_VIPLevel varchar(450) NULL COMMENT 'VIP等级',
  MODIFY COLUMN NOS_Remak varchar(900) NULL COMMENT '备注 (Almost NULL)',
  MODIFY COLUMN NOS_Sort varchar(450) NULL COMMENT '排序号',
  MODIFY COLUMN NOS_LocID varchar(450) NULL COMMENT '体检地点ID',
  MODIFY COLUMN NOS_GIFlag varchar(450) NULL COMMENT '网络标识（全I）',
  MODIFY COLUMN NOS_Active varchar(450) NULL COMMENT '是否启用',
  MODIFY COLUMN NOS_Note1 varchar(900) NULL COMMENT '备注1 (ALL NULL)',
  MODIFY COLUMN NOS_Note2 varchar(900) NULL COMMENT '备注2 (ALL NULL)';

-- ---------- ods_his_dhc_pe_netprerecord ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 26 条
ALTER TABLE ods_his_dhc_pe_netprerecord
  MODIFY COLUMN NPR_IDCard varchar(180) NULL COMMENT '身份证号',
  MODIFY COLUMN NPR_Dob date NULL COMMENT '出生日期',
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN NPR_RegNo varchar(108) NULL COMMENT 'HIS登记号',
  MODIFY COLUMN NPR_Name varchar(450) NULL COMMENT '姓名',
  MODIFY COLUMN NPR_Sex_DR int(11) NULL COMMENT '性别指针',
  MODIFY COLUMN NPR_Age int(11) NULL COMMENT '年龄',
  MODIFY COLUMN NPR_Status varchar(9) NULL COMMENT '状态',
  MODIFY COLUMN NPR_Sets_DR varchar(450) NULL COMMENT '套餐指针',
  MODIFY COLUMN NPR_PreDate date NULL COMMENT '预约检查日期',
  MODIFY COLUMN NPR_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN NPR_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN NPR_UpdateUser_DR int(11) NULL COMMENT '更新人指针',
  MODIFY COLUMN NPR_PreIADM varchar(450) NULL COMMENT '体检预约指针',
  MODIFY COLUMN NPR_PayFlag varchar(9) NULL COMMENT '预约方式标志',
  MODIFY COLUMN NPR_LevelDesc varchar(450) NULL COMMENT '套餐类型描述（全普通）',
  MODIFY COLUMN NPR_LocID varchar(450) NULL COMMENT '体检科室ID',
  MODIFY COLUMN NPR_PreTime datetime NULL COMMENT '检查时间',
  MODIFY COLUMN NPR_TelphoneNo varchar(450) NULL COMMENT '联系电话',
  MODIFY COLUMN NPR_PreTimeManger_DR varchar(2286) NULL COMMENT '时间管理指针（复合）',
  MODIFY COLUMN NPR_CardType varchar(180) NULL COMMENT '证件类型',
  MODIFY COLUMN NPR_DatePmType varchar(450) NULL COMMENT '日期类型',
  MODIFY COLUMN NPR_PreDateFlag varchar(9) NULL COMMENT '预约时间修改标志',
  MODIFY COLUMN NPR_PreWay varchar(90) NULL COMMENT '预约途径（全WeChat）',
  MODIFY COLUMN NPR_Oevaluation_DR int(11) NULL COMMENT '调查问卷记录 (ALL NULL)指针',
  MODIFY COLUMN NPR_PreHomeTIme_DR varchar(2286) NULL COMMENT '到家时间 (ALL NULL)指针（复合）';

-- ---------- ods_his_dhc_pe_admrecordmanager ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_pe_admrecordmanager
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN arm_adm_dr int(11) NULL COMMENT '体检档案指针',
  MODIFY COLUMN arm_date date NULL COMMENT '操作日期',
  MODIFY COLUMN arm_remark varchar(450) NULL COMMENT '备注',
  MODIFY COLUMN arm_time datetime NULL COMMENT '操作时间',
  MODIFY COLUMN arm_type varchar(450) NULL COMMENT '操作类型',
  MODIFY COLUMN arm_user varchar(450) NULL COMMENT '操作人ID';

-- ---------- ods_his_dhc_pe_area ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_pe_area
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN A_Code varchar(450) NULL COMMENT '区域编码',
  MODIFY COLUMN A_Desc varchar(450) NULL COMMENT '区域名称',
  MODIFY COLUMN A_Loc_DR varchar(450) NULL COMMENT '体检地点指针（全88）',
  MODIFY COLUMN A_Sort varchar(450) NULL COMMENT '排序号',
  MODIFY COLUMN A_AreaFlag varchar(450) NULL COMMENT '区域标志（全0）',
  MODIFY COLUMN A_PEType varchar(450) NULL COMMENT '体检类型 (ALL NULL)';

-- ---------- ods_his_dhc_pe_conclusion ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhc_pe_conclusion
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN C_Code varchar(180) NULL COMMENT '结论编码',
  MODIFY COLUMN C_Desc varchar(180) NULL COMMENT '结论名称',
  MODIFY COLUMN C_Active varchar(9) NULL COMMENT '是否启用',
  MODIFY COLUMN C_VIPLevel int(11) NULL COMMENT 'VIP等级',
  MODIFY COLUMN C_ExpInfo varchar(90) NULL COMMENT '异常信息',
  MODIFY COLUMN C_Severity int(11) NULL COMMENT '严重程度',
  MODIFY COLUMN C_Remark varchar(1800) NULL COMMENT '备注';

-- ---------- ods_his_dhc_pe_curdateadminfo ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_dhc_pe_curdateadminfo
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN CDA_Date date NULL COMMENT '到达日期',
  MODIFY COLUMN CDA_Time datetime NULL COMMENT '到达时间',
  MODIFY COLUMN CDA_PAAdm int(11) NULL COMMENT '就诊号';

-- ---------- ods_his_dhc_pe_diagnosticcriteria ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_pe_diagnosticcriteria
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN DC_Code varchar(180) NULL COMMENT '诊断标准编码',
  MODIFY COLUMN DC_Desc varchar(1800) NULL COMMENT '诊断标准名称',
  MODIFY COLUMN DC_Active varchar(9) NULL COMMENT '是否启用（全Y）',
  MODIFY COLUMN DC_ExpInfo varchar(1800) NULL COMMENT '异常信息 (ALL NULL)',
  MODIFY COLUMN DC_Remark varchar(1800) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_pe_edkey ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_dhc_pe_edkey
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN EDK_Desc varchar(450) NULL COMMENT '部位描述',
  MODIFY COLUMN EDK_Color varchar(450) NULL COMMENT '颜色';

-- ---------- ods_his_dhc_pe_endanger ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_pe_endanger
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN ED_Code varchar(180) NULL COMMENT '危害因素编码',
  MODIFY COLUMN ED_Desc varchar(180) NULL COMMENT '危害因素名称',
  MODIFY COLUMN ED_Active varchar(9) NULL COMMENT '是否启用（全Y）',
  MODIFY COLUMN ED_EDTypeDR int(11) NULL COMMENT '危害类型指针',
  MODIFY COLUMN ED_ExpInfo varchar(90) NULL COMMENT '异常信息',
  MODIFY COLUMN ED_Remark varchar(1800) NULL COMMENT '备注（全测试）';

-- ---------- ods_his_dhc_pe_endangertype ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_pe_endangertype
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN EDT_Code varchar(180) NULL COMMENT '危害类型编码',
  MODIFY COLUMN EDT_Desc varchar(180) NULL COMMENT '危害类型名称',
  MODIFY COLUMN EDT_Active varchar(9) NULL COMMENT '是否启用（全Y）',
  MODIFY COLUMN EDT_VIPLevel int(11) NULL COMMENT 'VIP等级',
  MODIFY COLUMN EDT_ExpInfo varchar(90) NULL COMMENT '异常信息 (ALL NULL)',
  MODIFY COLUMN EDT_Remark varchar(1800) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_pe_gadmrecordmanager ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_pe_gadmrecordmanager
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN grm_adm_dr int(11) NULL COMMENT '团检档案指针',
  MODIFY COLUMN grm_user varchar(450) NULL COMMENT '操作人ID',
  MODIFY COLUMN grm_date date NULL COMMENT '操作日期',
  MODIFY COLUMN grm_time datetime NULL COMMENT '操作时间',
  MODIFY COLUMN grm_type varchar(450) NULL COMMENT '操作类型',
  MODIFY COLUMN grm_remark varchar(450) NULL COMMENT '备注';

-- ---------- ods_his_dhc_pe_gsdmodifiedrecords ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 13 条
ALTER TABLE ods_his_dhc_pe_gsdmodifiedrecords
  MODIFY COLUMN id varchar(450) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN gsdmr_ed_dr int(11) NULL COMMENT '总检诊断指针',
  MODIFY COLUMN gsdmr_ssd_dr varchar(2286) NULL COMMENT '分科诊断 (ALL NULL)指针',
  MODIFY COLUMN gsdmr_type varchar(72) NULL COMMENT '修改类型',
  MODIFY COLUMN gsdmr_updateuser_dr varchar(450) NULL COMMENT '修改人指针',
  MODIFY COLUMN gsdmr_updatedate date NULL COMMENT '修改日期',
  MODIFY COLUMN gsdmr_updatetime datetime NULL COMMENT '修改时间',
  MODIFY COLUMN gsdmr_gentype varchar(54) NULL COMMENT '生成类型',
  MODIFY COLUMN gsdmr_advice string NULL COMMENT '健康指导建议',
  MODIFY COLUMN gsdmr_sort double NULL COMMENT '排序号',
  MODIFY COLUMN gsdmr_gsd_parref double NULL COMMENT '总检父级引用',
  MODIFY COLUMN gsdmr_gsd_sub double NULL COMMENT '总检子序号',
  MODIFY COLUMN gsdmr_diagnoseconclusion varchar(1800) NULL COMMENT '诊断结论 (ALL NULL)';

-- ---------- ods_his_dhc_pe_gsdunitrecord ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 9 条
ALTER TABLE ods_his_dhc_pe_gsdunitrecord
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN ur_gsd_dr int(11) NULL COMMENT '总检单元指针',
  MODIFY COLUMN ur_holdsource varchar(450) NULL COMMENT '暂存来源',
  MODIFY COLUMN ur_cancelsource varchar(450) NULL COMMENT '取消来源',
  MODIFY COLUMN ur_holdsourceconclusion varchar(4500) NULL COMMENT '暂存结论',
  MODIFY COLUMN ur_holdsourcedetail string NULL COMMENT '暂存处理建议',
  MODIFY COLUMN ur_user_dr int(11) NULL COMMENT '操作人指针',
  MODIFY COLUMN ur_date date NULL COMMENT '操作日期',
  MODIFY COLUMN ur_time datetime NULL COMMENT '操作时间';

-- ---------- ods_his_dhc_pe_industry ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_pe_industry
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN I_Code varchar(180) NULL COMMENT '行业编码',
  MODIFY COLUMN I_Desc varchar(180) NULL COMMENT '行业名称',
  MODIFY COLUMN I_Active varchar(9) NULL COMMENT '是否启用（全Y）',
  MODIFY COLUMN I_ExpInfo varchar(90) NULL COMMENT '异常信息 (ALL NULL)',
  MODIFY COLUMN I_Remark varchar(1800) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_pe_itemdetailrecord ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_pe_itemdetailrecord
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN idr_oeori_dr varchar(2286) NULL COMMENT '医嘱来源指针',
  MODIFY COLUMN idr_type varchar(9) NULL COMMENT '操作类型',
  MODIFY COLUMN idr_date date NULL COMMENT '操作日期',
  MODIFY COLUMN idr_time datetime NULL COMMENT '操作时间',
  MODIFY COLUMN idr_user_dr int(11) NULL COMMENT '操作人指针';

-- ---------- ods_his_dhc_pe_modifydaterecord ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhc_pe_modifydaterecord
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN MDR_PreIADM_DR int(11) NULL COMMENT '个人体检指针',
  MODIFY COLUMN MDR_CheckDate date NULL COMMENT '检查日期',
  MODIFY COLUMN MDR_UpdateDate date NULL COMMENT '改期日期',
  MODIFY COLUMN MDR_UpdateUser_DR int(11) NULL COMMENT '更新人指针',
  MODIFY COLUMN NPR_PreTimeManger_DR varchar(2286) NULL COMMENT '预约时间指针',
  MODIFY COLUMN MDR_NetPreRecord_DR int(11) NULL COMMENT '网络预约指针',
  MODIFY COLUMN NPR_PreHomeTime_DR varchar(2286) NULL COMMENT '居家时间 (ALL NULL)指针';

-- ---------- ods_his_dhc_pe_modifyrecord ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhc_pe_modifyrecord
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN MR_SourceDR varchar(450) NULL COMMENT '来源记录ID',
  MODIFY COLUMN MR_SourceType varchar(450) NULL COMMENT '来源类型（全IBaseInfo）',
  MODIFY COLUMN MR_UserDR int(11) NULL COMMENT '操作人指针',
  MODIFY COLUMN MR_Date date NULL COMMENT '操作日期',
  MODIFY COLUMN MR_Time datetime NULL COMMENT '操作时间',
  MODIFY COLUMN MR_OldInfo string NULL COMMENT '修改前信息',
  MODIFY COLUMN MR_NewInfo string NULL COMMENT '修改后信息';

-- ---------- ods_his_dhc_pe_netitemtype ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_dhc_pe_netitemtype
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN NIT_Desc varchar(450) NULL COMMENT '分类描述',
  MODIFY COLUMN NIT_UseFlag varchar(9) NULL COMMENT '使用标志（全Y）';

-- ---------- ods_his_dhc_pe_netpreitemrecord ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_dhc_pe_netpreitemrecord
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN NPIR_PreIOrd_DR varchar(2286) NULL COMMENT '预约单指针',
  MODIFY COLUMN NPIRParRef int(11) NULL COMMENT '父引用ID',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN NPIR_item_DR varchar(2286) NULL COMMENT '项目 (ALL NULL)指针';

-- ---------- ods_his_dhc_pe_newmessagetemplet ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_pe_newmessagetemplet
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN NMT_Type varchar(450) NULL COMMENT '短信类型',
  MODIFY COLUMN NMT_Default varchar(450) NULL COMMENT '默认标志',
  MODIFY COLUMN NMT_Templet string NULL COMMENT '短信模板内容',
  MODIFY COLUMN NMT_Active varchar(450) NULL COMMENT '是否启用',
  MODIFY COLUMN NMT_VIPLevel varchar(450) NULL COMMENT 'VIP等级';

-- ---------- ods_his_dhc_pe_newsendmessage ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 26 条
ALTER TABLE ods_his_dhc_pe_newsendmessage
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN NSM_Content varchar(4500) NULL COMMENT '短信内容',
  MODIFY COLUMN NSM_CreateDate date NULL COMMENT '创建日期',
  MODIFY COLUMN NSM_CreateTime datetime NULL COMMENT '创建时间',
  MODIFY COLUMN NSM_CreateUser_DR int(11) NULL COMMENT '创建人指针',
  MODIFY COLUMN NSM_ExpectSendDate date NULL COMMENT '期望发送日期',
  MODIFY COLUMN NSM_Mobile varchar(450) NULL COMMENT '移动电话',
  MODIFY COLUMN NSM_RegNo varchar(450) NULL COMMENT '登记号',
  MODIFY COLUMN NSM_Relate_DR int(11) NULL COMMENT '关联ID指针（全0）',
  MODIFY COLUMN NSM_Status varchar(450) NULL COMMENT '短信状态（全0）',
  MODIFY COLUMN NSM_Type varchar(450) NULL COMMENT '业务系统类型',
  MODIFY COLUMN NSM_Name varchar(450) NULL COMMENT '姓名',
  MODIFY COLUMN NSM_Sex varchar(450) NULL COMMENT '性别',
  MODIFY COLUMN NSM_SourceID varchar(450) NULL COMMENT '业务数据对应ID',
  MODIFY COLUMN NSM_Loc_DR datetime NULL COMMENT '位置字段（实为时间）指针',
  MODIFY COLUMN NSM_SendDate date NULL COMMENT '发送日期 (ALL NULL)',
  MODIFY COLUMN NSM_SendTime datetime NULL COMMENT '发送时间 (ALL NULL)',
  MODIFY COLUMN NSM_SendUser_DR int(11) NULL COMMENT '发送人 (ALL NULL)指针',
  MODIFY COLUMN NSM_Bid varchar(450) NULL COMMENT '接口登录名 (ALL NULL)',
  MODIFY COLUMN NSM_SendLevel int(11) NULL COMMENT '发送级别 (ALL NULL)',
  MODIFY COLUMN NSM_SmsID varchar(450) NULL COMMENT '短信ID (ALL NULL)',
  MODIFY COLUMN NSM_ReportDate date NULL COMMENT '报告日期 (ALL NULL)',
  MODIFY COLUMN NSM_ReportTime datetime NULL COMMENT '报告时间 (ALL NULL)',
  MODIFY COLUMN NSM_UpdateDate date NULL COMMENT '更新日期 (ALL NULL)',
  MODIFY COLUMN NSM_UpdateTime datetime NULL COMMENT '更新时间 (ALL NULL)',
  MODIFY COLUMN NSM_UpdateUser_DR int(11) NULL COMMENT '更新人 (ALL NULL)指针';

-- ---------- ods_his_dhc_pe_omeillness ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_pe_omeillness
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN IT_Code varchar(180) NULL COMMENT '疾病编码',
  MODIFY COLUMN IT_Desc varchar(180) NULL COMMENT '疾病名称',
  MODIFY COLUMN IT_Active varchar(9) NULL COMMENT '是否启用',
  MODIFY COLUMN IT_ConclusionDR int(11) NULL COMMENT '结论指针',
  MODIFY COLUMN IT_ExpInfo varchar(90) NULL COMMENT '异常信息 (ALL NULL)',
  MODIFY COLUMN IT_Remark varchar(1800) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_pe_ometype ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_pe_ometype
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN OMET_Code varchar(180) NULL COMMENT '类型编码',
  MODIFY COLUMN OMET_Desc varchar(180) NULL COMMENT '类型名称',
  MODIFY COLUMN OMET_Active varchar(9) NULL COMMENT '是否启用（全Y）',
  MODIFY COLUMN OMET_VIPLevel int(11) NULL COMMENT 'VIP等级',
  MODIFY COLUMN OMET_Remark varchar(1800) NULL COMMENT '备注（全测试）',
  MODIFY COLUMN OMET_ExpInfo varchar(90) NULL COMMENT '异常信息 (ALL NULL)';

-- ---------- ods_his_dhc_pe_positiverecord ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhc_pe_positiverecord
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN P_Code varchar(450) NULL COMMENT '阳性项编码',
  MODIFY COLUMN P_Name varchar(450) NULL COMMENT '阳性项名称',
  MODIFY COLUMN P_MSequence varchar(450) NULL COMMENT '男性排序号',
  MODIFY COLUMN P_FSequence varchar(450) NULL COMMENT '女性排序号',
  MODIFY COLUMN PR_Type varchar(450) NULL COMMENT '记录类型',
  MODIFY COLUMN PR_User_DR int(11) NULL COMMENT '操作人指针',
  MODIFY COLUMN PR_UseRange varchar(450) NULL COMMENT '使用范围';

-- ---------- ods_his_dhc_pe_preiadmreplace ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhc_pe_preiadmreplace
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN PR_PreIADM_DR int(11) NULL COMMENT '个人体检指针',
  MODIFY COLUMN PR_OldIBI_DR int(11) NULL COMMENT '原体检人指针',
  MODIFY COLUMN PR_NewIBI_DR int(11) NULL COMMENT '新体检人指针',
  MODIFY COLUMN PR_Remark varchar(1350) NULL COMMENT '备注',
  MODIFY COLUMN PR_User_DR int(11) NULL COMMENT '操作人指针',
  MODIFY COLUMN PR_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PR_UpdateTime datetime NULL COMMENT '更新时间';

-- ---------- ods_his_dhc_pe_premanager ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhc_pe_premanager
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN PM_Date date NULL COMMENT '预约日期',
  MODIFY COLUMN PM_GADM_DR varchar(450) NULL COMMENT '团检 (ALL NULL)指针',
  MODIFY COLUMN PM_Loc_DR int(11) NULL COMMENT '体检地点指针（全88）',
  MODIFY COLUMN PM_VIPLevel int(11) NULL COMMENT 'VIP等级',
  MODIFY COLUMN PM_Type varchar(9) NULL COMMENT '预约类型',
  MODIFY COLUMN PM_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PM_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN PM_UpdateUser_DR int(11) NULL COMMENT '更新人指针',
  MODIFY COLUMN PM_Num_Male int(11) NULL COMMENT '预约男性人数',
  MODIFY COLUMN PM_Num_Female int(11) NULL COMMENT '预约女性人数',
  MODIFY COLUMN PM_Num int(11) NULL COMMENT '预约人数 (ALL NULL)';

-- ---------- ods_his_dhc_pe_pretemplate ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 11 条
ALTER TABLE ods_his_dhc_pe_pretemplate
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN PT_Loc_DR int(11) NULL COMMENT '体检地点指针（全88）',
  MODIFY COLUMN PT_WeekNum int(11) NULL COMMENT '周次',
  MODIFY COLUMN PT_VIPLevel int(11) NULL COMMENT 'VIP等级',
  MODIFY COLUMN PT_Type varchar(9) NULL COMMENT '预约类型',
  MODIFY COLUMN PT_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PT_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN PT_UpdateUser_DR int(11) NULL COMMENT '更新人指针（全12314）',
  MODIFY COLUMN PT_Num_Male int(11) NULL COMMENT '预约男性人数（全150）',
  MODIFY COLUMN PT_Num_Female int(11) NULL COMMENT '预约女性人数（全150）',
  MODIFY COLUMN PT_Num int(11) NULL COMMENT '预约人数 (ALL NULL)';

-- ---------- ods_his_dhc_pe_protectivemeasures ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_pe_protectivemeasures
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN PM_Code varchar(180) NULL COMMENT '防护措施编码',
  MODIFY COLUMN PM_Desc varchar(180) NULL COMMENT '防护措施名称',
  MODIFY COLUMN PM_Active varchar(9) NULL COMMENT '是否启用（全Y）',
  MODIFY COLUMN PM_ExpInfo varchar(90) NULL COMMENT '异常信息 (ALL NULL)',
  MODIFY COLUMN PM_Remark varchar(1800) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_pe_qmtype ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_pe_qmtype
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN QMT_Code varchar(450) NULL COMMENT '质量问题编码',
  MODIFY COLUMN QMT_Desc varchar(450) NULL COMMENT '质量问题名称',
  MODIFY COLUMN QMT_ActiveFlag varchar(450) NULL COMMENT '是否启用（全Y）',
  MODIFY COLUMN QMT_Remark varchar(450) NULL COMMENT '备注（全无）',
  MODIFY COLUMN QMT_ExpStr varchar(450) NULL COMMENT '异常结构标识';

-- ---------- ods_his_dhc_pe_qualitymanager ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 14 条
ALTER TABLE ods_his_dhc_pe_qualitymanager
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN QM_PAADM_DR int(11) NULL COMMENT '就诊指针',
  MODIFY COLUMN QM_Type_DR int(11) NULL COMMENT '错误类型指针',
  MODIFY COLUMN QM_ErrDetail varchar(4500) NULL COMMENT '错误内容',
  MODIFY COLUMN QM_ErrUser_DR int(11) NULL COMMENT '错误人指针',
  MODIFY COLUMN QM_CreateUser_DR int(11) NULL COMMENT '发现错误人指针',
  MODIFY COLUMN QM_CreateDate date NULL COMMENT '发现错误日期',
  MODIFY COLUMN QM_CreateTime datetime NULL COMMENT '发现错误时间',
  MODIFY COLUMN QM_Status varchar(9) NULL COMMENT '状态',
  MODIFY COLUMN QM_UpdateUser_DR int(11) NULL COMMENT '更新人指针',
  MODIFY COLUMN QM_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN QM_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN QM_Order_DR varchar(2286) NULL COMMENT '医嘱指针（复合）',
  MODIFY COLUMN QM_Remark varchar(4500) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_pe_reportexportpdf ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 17 条
ALTER TABLE ods_his_dhc_pe_reportexportpdf
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN REP_PAADMID int(11) NULL COMMENT '就诊ID指针',
  MODIFY COLUMN REP_Status varchar(450) NULL COMMENT '状态',
  MODIFY COLUMN REP_AuditUser_DR int(11) NULL COMMENT '报告审核人指针',
  MODIFY COLUMN REP_AuditDate date NULL COMMENT '报告审核日期',
  MODIFY COLUMN REP_AuditTime datetime NULL COMMENT '报告审核时间',
  MODIFY COLUMN REP_CancelUser_DR int(11) NULL COMMENT '取消审核人指针',
  MODIFY COLUMN REP_CancelDate date NULL COMMENT '取消审核日期',
  MODIFY COLUMN REP_CancelTime datetime NULL COMMENT '取消审核时间',
  MODIFY COLUMN REP_ExportDate date NULL COMMENT '导出日期',
  MODIFY COLUMN REPExportTime datetime NULL COMMENT '导出时间',
  MODIFY COLUMN REP_ExportFileName varchar(450) NULL COMMENT '导出文件名称',
  MODIFY COLUMN REP_Businessno varchar(450) NULL COMMENT '业务编号 (ALL NULL)',
  MODIFY COLUMN REP_Filedata varchar(2295) NULL COMMENT '文件数据 (ALL NULL)',
  MODIFY COLUMN REP_Filetypecode varchar(450) NULL COMMENT '文件类型编码 (ALL NULL)',
  MODIFY COLUMN REP_Filetypename varchar(450) NULL COMMENT '文件类型名称 (ALL NULL)',
  MODIFY COLUMN REP_Datarank varchar(450) NULL COMMENT '数据级别 (ALL NULL)';

-- ---------- ods_his_dhc_pe_room ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 19 条
ALTER TABLE ods_his_dhc_pe_room
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '记录ID（复合）',
  MODIFY COLUMN R_Code varchar(450) NULL COMMENT '科室编码',
  MODIFY COLUMN R_Desc varchar(450) NULL COMMENT '科室名称',
  MODIFY COLUMN R_Sex varchar(450) NULL COMMENT '性别',
  MODIFY COLUMN R_Sort varchar(450) NULL COMMENT '序号',
  MODIFY COLUMN R_Station_DR varchar(450) NULL COMMENT '站点指针',
  MODIFY COLUMN R_DietFlag varchar(450) NULL COMMENT '就餐标志',
  MODIFY COLUMN R_EmictionFlag varchar(450) NULL COMMENT '憋尿标志',
  MODIFY COLUMN R_Remark varchar(450) NULL COMMENT '备注（全 ）',
  MODIFY COLUMN R_Minute varchar(450) NULL COMMENT '时间（分钟）',
  MODIFY COLUMN R_ActiveFlag varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN R_ShowNum varchar(450) NULL COMMENT '显示人数（全3）',
  MODIFY COLUMN R_BindFlag varchar(450) NULL COMMENT '绑定标志（全N）',
  MODIFY COLUMN RParref int(11) NULL COMMENT '父记录ID',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子记录序号',
  MODIFY COLUMN R_Diet varchar(450) NULL COMMENT '就餐标志 (ALL NULL)',
  MODIFY COLUMN R_SpecimenDR varchar(450) NULL COMMENT '标本 (ALL NULL)指针',
  MODIFY COLUMN R_Doctor varchar(450) NULL COMMENT '医生 (ALL NULL)指针',
  MODIFY COLUMN R_PEType varchar(450) NULL COMMENT '体检类型 (ALL NULL)';

-- ---------- ods_his_dhc_pe_serviceaction ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_dhc_pe_serviceaction
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN ActionCode varchar(450) NULL COMMENT '接口代码',
  MODIFY COLUMN ActionName varchar(450) NULL COMMENT '接口名称',
  MODIFY COLUMN ClassName varchar(450) NULL COMMENT '类名',
  MODIFY COLUMN MethodName varchar(450) NULL COMMENT '方法名';

-- ---------- ods_his_dhc_pe_worktype ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_pe_worktype
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN WT_Code varchar(180) NULL COMMENT '工种编码',
  MODIFY COLUMN WT_Desc varchar(180) NULL COMMENT '工种名称',
  MODIFY COLUMN WT_Active varchar(9) NULL COMMENT '是否启用（全Y）',
  MODIFY COLUMN WT_ExpInfo varchar(90) NULL COMMENT '异常信息 (ALL NULL)',
  MODIFY COLUMN WT_Remark varchar(1800) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhcpecardmonthreport ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 14 条
ALTER TABLE ods_his_dhcpecardmonthreport
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID（全1）',
  MODIFY COLUMN CMRUserDR int(11) NULL COMMENT '操作人指针（全12244）',
  MODIFY COLUMN CMRDate date NULL COMMENT '记账日期（全2020-11-17）',
  MODIFY COLUMN CMRTime datetime NULL COMMENT '记账时间（全1970-01-01 11:34:33）',
  MODIFY COLUMN CMRPreAmount varchar(450) NULL COMMENT '期初金额（全0）',
  MODIFY COLUMN CMRAddAmount varchar(450) NULL COMMENT '增加金额（全0）',
  MODIFY COLUMN CMRLesAmount varchar(450) NULL COMMENT '减少金额（全0）',
  MODIFY COLUMN CMROutAmount varchar(450) NULL COMMENT '支出金额（全0）',
  MODIFY COLUMN CMRCurAmount varchar(450) NULL COMMENT '期末金额（全1181766.44）',
  MODIFY COLUMN CMRMoveOutAmount varchar(450) NULL COMMENT '转出金额（全0.04）',
  MODIFY COLUMN CMRMoveInAmount varchar(450) NULL COMMENT '转入金额（全0.04）',
  MODIFY COLUMN CMRDBackAmount varchar(450) NULL COMMENT '退卡金额（全0）',
  MODIFY COLUMN CMRDOutAmount varchar(450) NULL COMMENT '注销金额 (ALL NULL)',
  MODIFY COLUMN CMRBackAmount varchar(450) NULL COMMENT '退款金额 (ALL NULL)';

-- ---------- ods_his_dhcpenetsetsitemtype ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_dhcpenetsetsitemtype
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN NSIT_ItemTypeID int(11) NULL COMMENT '项目分类ID',
  MODIFY COLUMN NSIT_Sort int(11) NULL COMMENT '序号',
  MODIFY COLUMN NSITParRef int(11) NULL COMMENT '父引用ID',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号';

-- ---------- ods_his_dhcperoomroomplace ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_dhcperoomroomplace
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN RRP_RoomPlace varchar(450) NULL COMMENT '诊室位置',
  MODIFY COLUMN parrefRoom varchar(2286) NULL COMMENT '诊室父引用（全1||1）',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号';
