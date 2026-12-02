-- ============================================================
-- 急诊与会诊 · 注释 DDL
-- 说明：本文件是该分类下注释 DDL 的归位载体，后续增量按
--       docs/03_SQL编写标准.md 追加到本文件。
-- 包含表（5）：ods_his_dhc_emconsdicitem、ods_his_dhc_emconsult、ods_his_dhc_emconsultitm、ods_his_dhc_empatchecklev、ods_his_dhc_empatchkadm
-- 列注释语句：125 条（范围内 125 + 范围外保留 0）
-- 归并来源：data/sheets/急诊与会诊.csv（2026-12-02 人工审定回填全量重建）；范围外已做表原语句逐字保留
-- ============================================================

-- ---------- ods_his_dhc_emconsdicitem ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_emconsdicitem
  MODIFY COLUMN ec_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN ec_hosp_dr int(11) NULL COMMENT '医院指针→ods_his_ct_hospital.hosp_rowid',
  MODIFY COLUMN ec_code varchar(270) NULL COMMENT '字典代码',
  MODIFY COLUMN ec_desc varchar(2700) NULL COMMENT '字典名称',
  MODIFY COLUMN ec_activeflag varchar(27) NULL COMMENT '启用标志',
  MODIFY COLUMN ec_type_dr int(11) NULL COMMENT '类型指针';

-- ---------- ods_his_dhc_emconsult ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 41 条
ALTER TABLE ods_his_dhc_emconsult
  MODIFY COLUMN ec_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN ec_adate date NULL COMMENT '申请日期 (Almost NULL)',
  MODIFY COLUMN ec_adm_dr int(11) NULL COMMENT '就诊指针',
  MODIFY COLUMN ec_aloc_dr int(11) NULL COMMENT '申请地点 (Almost NULL)指针',
  MODIFY COLUMN ec_atime datetime NULL COMMENT '申请时间 (Almost NULL)',
  MODIFY COLUMN ec_auser_dr int(11) NULL COMMENT '申请人 (Almost NULL)指针',
  MODIFY COLUMN ec_category varchar(3000) NULL COMMENT '会诊类别',
  MODIFY COLUMN ec_consphone varchar(150) NULL COMMENT '联系电话',
  MODIFY COLUMN ec_consuser varchar(150) NULL COMMENT '联系人',
  MODIFY COLUMN ec_emflag varchar(9) NULL COMMENT '急诊标志',
  MODIFY COLUMN ec_evadesc varchar(3000) NULL COMMENT '评价描述 (Almost NULL)',
  MODIFY COLUMN ec_evaflag varchar(150) NULL COMMENT '评价标志 (Almost NULL)',
  MODIFY COLUMN ec_moredepflag varchar(150) NULL COMMENT '多科室标志',
  MODIFY COLUMN ec_ndate date NULL COMMENT '会诊安排日期',
  MODIFY COLUMN ec_nplace varchar(3000) NULL COMMENT '会诊地点',
  MODIFY COLUMN ec_ntime datetime NULL COMMENT '会诊安排时间 (Almost NULL)',
  MODIFY COLUMN ec_outflag varchar(9) NULL COMMENT '外部标志',
  MODIFY COLUMN ec_printflag varchar(9) NULL COMMENT '打印标志（全Y）',
  MODIFY COLUMN ec_purpose string NULL COMMENT '会诊目的',
  MODIFY COLUMN ec_rdate date NULL COMMENT '回复日期',
  MODIFY COLUMN ec_rloc_dr int(11) NULL COMMENT '回复地点指针',
  MODIFY COLUMN ec_rstatus varchar(3000) NULL COMMENT '回复状态',
  MODIFY COLUMN ec_rtime datetime NULL COMMENT '回复时间',
  MODIFY COLUMN ec_ruser_dr int(11) NULL COMMENT '回复人指针',
  MODIFY COLUMN ec_trepro string NULL COMMENT '治疗过程',
  MODIFY COLUMN ec_type varchar(3000) NULL COMMENT '会诊类型',
  MODIFY COLUMN ec_cdate date NULL COMMENT '会诊日期 (ALL NULL)',
  MODIFY COLUMN ec_consentanti varchar(150) NULL COMMENT '会诊同意 (ALL NULL)',
  MODIFY COLUMN ec_ctime datetime NULL COMMENT '会诊时间 (ALL NULL)',
  MODIFY COLUMN ec_curquestion string NULL COMMENT '当前问题 (ALL NULL)',
  MODIFY COLUMN ec_cuser_dr int(11) NULL COMMENT '会诊人 (ALL NULL)指针',
  MODIFY COLUMN ec_doclev varchar(3000) NULL COMMENT '医生级别 (ALL NULL)',
  MODIFY COLUMN ec_docname varchar(150) NULL COMMENT '医生姓名 (ALL NULL)',
  MODIFY COLUMN ec_medcaltangle varchar(150) NULL COMMENT '医疗纠纷 (ALL NULL)',
  MODIFY COLUMN ec_opintion string NULL COMMENT '会诊意见 (ALL NULL)',
  MODIFY COLUMN ec_ordwriteflag varchar(150) NULL COMMENT '医嘱写入标志 (ALL NULL)',
  MODIFY COLUMN ec_remark varchar(3000) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN ec_shareflag varchar(150) NULL COMMENT '共享标志 (ALL NULL)',
  MODIFY COLUMN ec_tremeasures varchar(3000) NULL COMMENT '治疗措施 (ALL NULL)',
  MODIFY COLUMN ec_unit varchar(150) NULL COMMENT '会诊单元 (ALL NULL)',
  MODIFY COLUMN ec_unitdept varchar(150) NULL COMMENT '会诊单元科室 (ALL NULL)';

-- ---------- ods_his_dhc_emconsultitm ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 18 条
ALTER TABLE ods_his_dhc_emconsultitm
  MODIFY COLUMN ec_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN ec_cloc_dr int(11) NULL COMMENT '会诊地点指针',
  MODIFY COLUMN ec_ndoc_dr varchar(765) NULL COMMENT '会诊医生指针',
  MODIFY COLUMN ec_cdoc_dr varchar(765) NULL COMMENT '申请医生指针',
  MODIFY COLUMN ec_opinion string NULL COMMENT '会诊意见',
  MODIFY COLUMN ec_exestatus varchar(9) NULL COMMENT '执行状态',
  MODIFY COLUMN ec_cdate date NULL COMMENT '会诊日期',
  MODIFY COLUMN ec_ctime datetime NULL COMMENT '会诊时间',
  MODIFY COLUMN ec_roeori_dr varchar(762) NULL COMMENT '回复医嘱指针',
  MODIFY COLUMN ec_coeori_dr varchar(762) NULL COMMENT '申请医嘱指针',
  MODIFY COLUMN ec_prvtp_dr int(11) NULL COMMENT '人员类型指针',
  MODIFY COLUMN ec_parref_dr int(11) NULL COMMENT '父引用指针',
  MODIFY COLUMN ec_childsub decimal(18, 4) NULL COMMENT '子序号',
  MODIFY COLUMN ec_unit varchar(297) NULL COMMENT '会诊单元 (ALL NULL)',
  MODIFY COLUMN ec_grp_dr int(11) NULL COMMENT '会诊组 (ALL NULL)指针',
  MODIFY COLUMN ec_submar_dr int(11) NULL COMMENT '子标记 (ALL NULL)指针',
  MODIFY COLUMN ec_evaflag varchar(150) NULL COMMENT '评价标志 (ALL NULL)',
  MODIFY COLUMN ec_evadesc varchar(3000) NULL COMMENT '评价描述 (ALL NULL)';

-- ---------- ods_his_dhc_empatchecklev ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 57 条
ALTER TABLE ods_his_dhc_empatchecklev
  MODIFY COLUMN pcl_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN pcl_papmi_dr int(11) NULL COMMENT '患者指针→ods_his_pa_patmas.PAPMI_RowId',
  MODIFY COLUMN pcl_reg_dr int(11) NULL COMMENT '急诊登记指针',
  MODIFY COLUMN pcl_creator_dr int(11) NULL COMMENT '分诊护士指针',
  MODIFY COLUMN pcl_createdate date NULL COMMENT '分诊日期',
  MODIFY COLUMN pcl_createtime datetime NULL COMMENT '分诊时间',
  MODIFY COLUMN pcl_reclevel varchar(90) NULL COMMENT '推荐分级',
  MODIFY COLUMN pcl_nurselevel varchar(90) NULL COMMENT '护士分级',
  MODIFY COLUMN pcl_nurrea_dr int(11) NULL COMMENT '分级原因指针',
  MODIFY COLUMN pcl_area varchar(90) NULL COMMENT '去向分区',
  MODIFY COLUMN pcl_loc_dr int(11) NULL COMMENT '分诊科室指针',
  MODIFY COLUMN pcl_againflag varchar(9) NULL COMMENT '重返标志',
  MODIFY COLUMN pcl_batchflag varchar(9) NULL COMMENT '成批就诊标志（全N）',
  MODIFY COLUMN pcl_his_dr int(11) NULL COMMENT '既往史指针（全2）',
  MODIFY COLUMN pcl_sou_dr int(11) NULL COMMENT '病人来源指针',
  MODIFY COLUMN pcl_admway_dr int(11) NULL COMMENT '来诊方式指针',
  MODIFY COLUMN pcl_aw_dr int(11) NULL COMMENT '意识状态指针',
  MODIFY COLUMN pcl_screenflag varchar(1500) NULL COMMENT '筛查标志（全N）',
  MODIFY COLUMN pcl_hisdrug varchar(9) NULL COMMENT '用药情况（全N）',
  MODIFY COLUMN pcl_material varchar(9) NULL COMMENT '辅助物（全N）',
  MODIFY COLUMN pcl_symdesc varchar(3000) NULL COMMENT '症状描述',
  MODIFY COLUMN pcl_combflag varchar(9) NULL COMMENT '复合伤标志（全N）',
  MODIFY COLUMN pcl_ecgflag varchar(9) NULL COMMENT '心电图标志（全N）',
  MODIFY COLUMN pcl_poisonflag varchar(9) NULL COMMENT '中毒标志（全N）',
  MODIFY COLUMN pcl_oxygenflag varchar(9) NULL COMMENT '吸氧标志（全N）',
  MODIFY COLUMN pcl_pataskflag varchar(9) NULL COMMENT '请假标志（全N）',
  MODIFY COLUMN pcl_other varchar(297) NULL COMMENT '其他',
  MODIFY COLUMN pcl_pattype_dr int(11) NULL COMMENT '特殊人群 (Almost NULL)指针',
  MODIFY COLUMN pcl_toloc_dr int(11) NULL COMMENT '目标科室指针（全0）',
  MODIFY COLUMN pcl_ward_dr int(11) NULL COMMENT '抢救病区指针',
  MODIFY COLUMN pcl_notes varchar(300) NULL COMMENT '备注',
  MODIFY COLUMN pcl_batchnum decimal(18, 4) NULL COMMENT '成批就诊人数 (ALL NULL)',
  MODIFY COLUMN pcl_hisdrugdesc varchar(1500) NULL COMMENT '用药情况描述 (ALL NULL)',
  MODIFY COLUMN pcl_materialdesc varchar(3000) NULL COMMENT '辅助物描述 (ALL NULL)',
  MODIFY COLUMN pcl_sign_dr varchar(90) NULL COMMENT '生命体征 (ALL NULL)指针',
  MODIFY COLUMN pcl_sym_dr varchar(3000) NULL COMMENT '症状 (ALL NULL)指针',
  MODIFY COLUMN pcl_painflag varchar(9) NULL COMMENT '疼痛标志 (ALL NULL)',
  MODIFY COLUMN pcl_painlev decimal(18, 4) NULL COMMENT '疼痛分级 (ALL NULL)',
  MODIFY COLUMN pcl_painrange varchar(90) NULL COMMENT '疼痛范围 (ALL NULL)',
  MODIFY COLUMN pcl_paindate date NULL COMMENT '疼痛日期 (ALL NULL)',
  MODIFY COLUMN pcl_paintime datetime NULL COMMENT '疼痛时间 (ALL NULL)',
  MODIFY COLUMN pcl_adm_dr int(11) NULL COMMENT '就诊 (ALL NULL)指针',
  MODIFY COLUMN pcl_wound varchar(150) NULL COMMENT '伤口 (ALL NULL)',
  MODIFY COLUMN pcl_part varchar(150) NULL COMMENT '部位 (ALL NULL)',
  MODIFY COLUMN pcl_partners_dr int(11) NULL COMMENT '陪送人员 (ALL NULL)指针',
  MODIFY COLUMN pcl_partnersinfo varchar(297) NULL COMMENT '陪送人员备注 (ALL NULL)',
  MODIFY COLUMN pcl_seqno decimal(18, 4) NULL COMMENT '序列号 (ALL NULL)',
  MODIFY COLUMN pcl_gcsflag varchar(9) NULL COMMENT '格拉斯哥评分标志 (ALL NULL)',
  MODIFY COLUMN pcl_aisflag varchar(9) NULL COMMENT '创伤评分标志 (ALL NULL)',
  MODIFY COLUMN pcl_mutipleflag varchar(9) NULL COMMENT '多发伤标志 (ALL NULL)',
  MODIFY COLUMN pcl_tootherhosp varchar(150) NULL COMMENT '转院名称 (ALL NULL)',
  MODIFY COLUMN pcl_grouphurt_dr int(11) NULL COMMENT '群伤管理 (ALL NULL)指针',
  MODIFY COLUMN pcl_diagflag varchar(9) NULL COMMENT '诊断证明标志 (ALL NULL)',
  MODIFY COLUMN pcl_dieflag varchar(9) NULL COMMENT '死亡证明标志 (ALL NULL)',
  MODIFY COLUMN pcl_obeyord varchar(297) NULL COMMENT '遵医嘱 (ALL NULL)',
  MODIFY COLUMN pcl_fallflag varchar(9) NULL COMMENT '坠跌评分标志 (ALL NULL)',
  MODIFY COLUMN pcl_conemflag varchar(150) NULL COMMENT '方便急诊标志 (ALL NULL)';

-- ---------- ods_his_dhc_empatchkadm ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_dhc_empatchkadm
  MODIFY COLUMN pca_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN pca_chk_dr int(11) NULL COMMENT '预检表指针',
  MODIFY COLUMN pca_adm_dr int(11) NULL COMMENT '就诊指针';
