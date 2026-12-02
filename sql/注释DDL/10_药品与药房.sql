-- ============================================================
-- 药品与药房 · 注释 DDL
-- 说明：本文件是该分类下注释 DDL 的归位载体，后续增量按
--       docs/03_SQL编写标准.md 追加到本文件。
-- 包含表（32）：ods_his_phc_dispensingtime、ods_his_phc_freq、ods_his_phc_generic、ods_his_dhc_phacollected、ods_his_dhc_phacollectitm、ods_his_dhc_phacollectitmlb、ods_his_dhc_phareturn、ods_his_dhc_phareturnitm、ods_his_dhc_phareturnitmlb、ods_his_dhc_phccat、ods_his_dhc_phcgeneric、ods_his_dhc_phchemical、ods_his_dhc_phcpivacat、ods_his_dhc_phdisitem、ods_his_dhc_phdisitmclb、ods_his_dhc_phdispen、ods_his_dhc_phloc、ods_his_dhc_phretitm、ods_his_dhc_phreturn、ods_his_ph_manufacturer、ods_his_phain_statcat、ods_his_phain_statdetail、ods_his_phain_stattype、ods_his_phc_drgform、ods_his_phc_drgformext、ods_his_phc_drgformprop、ods_his_phc_drgmast、ods_his_phc_duration、ods_his_phc_form、ods_his_phc_formdoseequiv、ods_his_phc_instruc、ods_his_phc_poison
-- 列注释语句：471 条（范围内 471 + 范围外保留 0）
-- 归并来源：data/sheets/药品与药房.csv（2026-12-02 人工审定回填全量重建）；范围外已做表原语句逐字保留
-- ============================================================

-- ---------- ods_his_phc_dispensingtime ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_phc_dispensingtime
  MODIFY COLUMN phcdt_rowid varchar(762) NOT NULL COMMENT 'RowID',
  MODIFY COLUMN phcdt_time datetime NULL COMMENT '分发时间',
  MODIFY COLUMN phcdt_phcfr_parref int(11) NULL COMMENT '频次父指针→ods_his_phc_freq.phcfr_rowid',
  MODIFY COLUMN phcdt_childsub decimal(18, 4) NULL COMMENT '子序号';

-- ---------- ods_his_phc_freq ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 13 条
ALTER TABLE ods_his_phc_freq
  MODIFY COLUMN phcfr_code varchar(45) NULL COMMENT '代码',
  MODIFY COLUMN phcfr_desc1 varchar(660) NULL COMMENT '本地语言描述',
  MODIFY COLUMN phcfr_desc2 varchar(660) NULL COMMENT '外语描述',
  MODIFY COLUMN phcfr_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN phcfr_factor decimal(18, 4) NULL COMMENT '频次系数',
  MODIFY COLUMN phcfr_days decimal(18, 4) NULL COMMENT '天数',
  MODIFY COLUMN phcfr_activeflag varchar(9) NULL COMMENT '启用标志',
  MODIFY COLUMN phcfr_clinictype string NULL COMMENT '临床类型',
  MODIFY COLUMN phcfr_nodelayexecute varchar(9) NULL COMMENT '不延迟执行标志',
  MODIFY COLUMN phcfr_weekflag varchar(150) NULL COMMENT '周标志',
  MODIFY COLUMN phcfr_nodelayexecute2 varchar(9) NULL COMMENT '不延迟执行标志2（全N）',
  MODIFY COLUMN phcfr_weekfactor varchar(150) NULL COMMENT '周系数',
  MODIFY COLUMN phcfr_intervaltime varchar(150) NULL COMMENT '间隔时间';

-- ---------- ods_his_phc_generic ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_phc_generic
  MODIFY COLUMN phcge_datefrom date NULL COMMENT '生效日期',
  MODIFY COLUMN phcge_dateto date NULL COMMENT '截止日期 (Almost NULL)（全2025-03-12）',
  MODIFY COLUMN phcge_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN phcge_code varchar(300) NULL COMMENT '通用名代码',
  MODIFY COLUMN phcge_name varchar(660) NULL COMMENT '通用名名称',
  MODIFY COLUMN phcge_type varchar(6) NULL COMMENT '类型 (ALL NULL)',
  MODIFY COLUMN phcge_phccl_dr int(11) NULL COMMENT '分类 (ALL NULL)指针',
  MODIFY COLUMN phcge_daysaftermedsinteractive decimal(18, 4) NULL COMMENT '药物相互作用天数 (ALL NULL)';

-- ---------- ods_his_dhc_phacollected ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 46 条
ALTER TABLE ods_his_dhc_phacollected
  MODIFY COLUMN dhc_phacollect_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN dhc_phaloc_dr int(11) NULL COMMENT '发药科室指针',
  MODIFY COLUMN dhc_phacollectdate date NULL COMMENT '发药日期',
  MODIFY COLUMN dhc_phacollecttime datetime NULL COMMENT '发药时间',
  MODIFY COLUMN dhc_phaward_dr int(11) NULL COMMENT '病区指针',
  MODIFY COLUMN dhc_phaoperator int(11) NULL COMMENT '发药人（操作者）',
  MODIFY COLUMN dhc_phacollectstatus varchar(90) NULL COMMENT '发药状态',
  MODIFY COLUMN dhc_phaprintdate date NULL COMMENT '打印日期',
  MODIFY COLUMN dhc_phaprinttime datetime NULL COMMENT '打印时间',
  MODIFY COLUMN dhc_phacounts decimal(18, 4) NULL COMMENT '药品项个数 (Almost NULL)',
  MODIFY COLUMN dhc_phadatefrom date NULL COMMENT '发药起始日期',
  MODIFY COLUMN dhc_phadateto date NULL COMMENT '发药截止日期',
  MODIFY COLUMN dhc_phaordtype varchar(90) NULL COMMENT '药品发药类别',
  MODIFY COLUMN dhc_phacollectuser int(11) NULL COMMENT '发药护士',
  MODIFY COLUMN dhc_phadispno varchar(90) NULL COMMENT '发药单号',
  MODIFY COLUMN dhc_phaprintflag varchar(90) NULL COMMENT '打印标志 (Almost NULL)',
  MODIFY COLUMN dhc_phaauditflag varchar(9) NULL COMMENT '审核标志（全N）',
  MODIFY COLUMN dhc_phaprescno varchar(90) NULL COMMENT '处方号 (Almost NULL)',
  MODIFY COLUMN dhc_sendautoflag varchar(90) NULL COMMENT '自动发送标志 (ALL NULL)',
  MODIFY COLUMN dhc_phasenduser varchar(90) NULL COMMENT '送药人 (ALL NULL)',
  MODIFY COLUMN dhc_phaoperatedate date NULL COMMENT '操作日期 (ALL NULL)',
  MODIFY COLUMN dhc_phaoperatetime datetime NULL COMMENT '操作时间 (ALL NULL)',
  MODIFY COLUMN dhc_phastkflag varchar(150) NULL COMMENT '库存标志 (ALL NULL)',
  MODIFY COLUMN dhc_phaurgentflag varchar(150) NULL COMMENT '紧急标志 (ALL NULL)',
  MODIFY COLUMN dhc_phadeliveryman_dr int(11) NULL COMMENT '配送人 (ALL NULL)指针',
  MODIFY COLUMN dhc_phasendmednum int(11) NULL COMMENT '送药数量 (ALL NULL)',
  MODIFY COLUMN dhc_phaauditor int(11) NULL COMMENT '审核人 (ALL NULL)',
  MODIFY COLUMN dhc_phaauditdate date NULL COMMENT '审核日期 (ALL NULL)',
  MODIFY COLUMN dhc_phaaudittime datetime NULL COMMENT '审核时间 (ALL NULL)',
  MODIFY COLUMN dhc_phawardgroup_dr int(11) NULL COMMENT '病区组 (ALL NULL)指针',
  MODIFY COLUMN dhc_phacheckdate date NULL COMMENT '核对日期 (ALL NULL)',
  MODIFY COLUMN dhc_phachecktime datetime NULL COMMENT '核对时间 (ALL NULL)',
  MODIFY COLUMN dhc_phachecker int(11) NULL COMMENT '核对人 (ALL NULL)',
  MODIFY COLUMN dhc_phaothdispdate date NULL COMMENT '其他发药日期 (ALL NULL)',
  MODIFY COLUMN dhc_phaothdisptime datetime NULL COMMENT '其他发药时间 (ALL NULL)',
  MODIFY COLUMN dhc_phaothdispuser int(11) NULL COMMENT '其他发药人 (ALL NULL)',
  MODIFY COLUMN dhc_phadatasource varchar(150) NULL COMMENT '数据来源 (ALL NULL)',
  MODIFY COLUMN dhc_phamachno varchar(150) NULL COMMENT '机器号 (ALL NULL)',
  MODIFY COLUMN dhc_phaprintno varchar(150) NULL COMMENT '打印号 (ALL NULL)',
  MODIFY COLUMN dhc_phatimefrom datetime NULL COMMENT '开始时间 (ALL NULL)',
  MODIFY COLUMN dhc_phatimeto datetime NULL COMMENT '结束时间 (ALL NULL)',
  MODIFY COLUMN dhc_phaagreeretflag varchar(9) NULL COMMENT '同意退药标志 (ALL NULL)',
  MODIFY COLUMN dhc_phaagreeretuser_dr int(11) NULL COMMENT '同意退药人 (ALL NULL)指针',
  MODIFY COLUMN dhc_phaagreeretdate date NULL COMMENT '同意退药日期 (ALL NULL)',
  MODIFY COLUMN dhc_phaagreerettime datetime NULL COMMENT '同意退药时间 (ALL NULL)',
  MODIFY COLUMN dhc_phaagreeretremark varchar(240) NULL COMMENT '同意退药备注 (ALL NULL)';

-- ---------- ods_his_dhc_phacollectitm ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 26 条
ALTER TABLE ods_his_dhc_phacollectitm
  MODIFY COLUMN phaci_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN phaci_phac_parref bigint(20) NULL COMMENT '发药父引用',
  MODIFY COLUMN phaci_adm_dr int(11) NULL COMMENT '就诊指针',
  MODIFY COLUMN phaci_prescno varchar(90) NULL COMMENT '处方号',
  MODIFY COLUMN phaci_oedis_dr varchar(762) NULL COMMENT '发药明细指针',
  MODIFY COLUMN phaci_bed varchar(90) NULL COMMENT '床号',
  MODIFY COLUMN phaci_admloc_dr int(11) NULL COMMENT '就诊地点指针',
  MODIFY COLUMN phaci_dodis_dr varchar(750) NULL COMMENT '发药打包指针',
  MODIFY COLUMN phaci_datedosing date NULL COMMENT '分发日期',
  MODIFY COLUMN phaci_inci_dr int(11) NULL COMMENT '库存项目 (ALL NULL)指针',
  MODIFY COLUMN phaci_qty decimal(18, 4) NULL COMMENT '数量 (ALL NULL)',
  MODIFY COLUMN phaci_childsub bigint(20) NULL COMMENT '子序号 (ALL NULL)',
  MODIFY COLUMN phaci_price decimal(18, 4) NULL COMMENT '药品单价 (ALL NULL)',
  MODIFY COLUMN phaci_ordstatus varchar(48) NULL COMMENT '医嘱状态 (ALL NULL)',
  MODIFY COLUMN phaci_resqty decimal(18, 4) NULL COMMENT '预留数量 (ALL NULL)',
  MODIFY COLUMN phaci_pno decimal(18, 4) NULL COMMENT '项目号 (ALL NULL)',
  MODIFY COLUMN phaci_spamt decimal(18, 4) NULL COMMENT '售价金额 (ALL NULL)',
  MODIFY COLUMN phaci_rp decimal(18, 4) NULL COMMENT '进价 (ALL NULL)',
  MODIFY COLUMN phaci_rpamt decimal(18, 4) NULL COMMENT '进价金额 (ALL NULL)',
  MODIFY COLUMN phaci_batno varchar(45) NULL COMMENT '批号 (ALL NULL)',
  MODIFY COLUMN phaci_realqty decimal(18, 4) NULL COMMENT '实发数量 (ALL NULL)',
  MODIFY COLUMN phaci_real_dodis_dr varchar(750) NULL COMMENT '实发打包 (ALL NULL)指针',
  MODIFY COLUMN phaci_chkflag varchar(9) NULL COMMENT '复核标志 (ALL NULL)',
  MODIFY COLUMN phaci_chkuser_dr int(11) NULL COMMENT '复核人 (ALL NULL)指针',
  MODIFY COLUMN phaci_chkdate date NULL COMMENT '复核日期 (ALL NULL)',
  MODIFY COLUMN phaci_chktime datetime NULL COMMENT '复核时间 (ALL NULL)';

-- ---------- ods_his_dhc_phacollectitmlb ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 11 条
ALTER TABLE ods_his_dhc_phacollectitmlb
  MODIFY COLUMN phacil_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN phacil_qty decimal(18, 4) NULL COMMENT '数量',
  MODIFY COLUMN phacil_rp decimal(18, 4) NULL COMMENT '进价',
  MODIFY COLUMN phacil_rpamt decimal(18, 4) NULL COMMENT '进价金额',
  MODIFY COLUMN phacil_sp decimal(18, 4) NULL COMMENT '售价',
  MODIFY COLUMN phacil_spamt decimal(18, 4) NULL COMMENT '售价金额',
  MODIFY COLUMN phacil_resqty decimal(18, 4) NULL COMMENT '冲减数量',
  MODIFY COLUMN phacil_phaci_parref varchar(762) NULL COMMENT '发药明细父引用',
  MODIFY COLUMN phacil_childsub bigint(20) NULL COMMENT '子序号 (ALL NULL)',
  MODIFY COLUMN phacil_inclb_dr varchar(762) NULL COMMENT '库存批次指针',
  MODIFY COLUMN phacil_dspb_dr varchar(762) NULL COMMENT '打包指针';

-- ---------- ods_his_dhc_phareturn ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhc_phareturn
  MODIFY COLUMN phar_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN phar_ssusr_dr int(11) NULL COMMENT '操作员指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN phar_date date NULL COMMENT '退药日期',
  MODIFY COLUMN phar_time datetime NULL COMMENT '退药时间',
  MODIFY COLUMN phar_retrq_dr varchar(1200) NULL COMMENT '退药申请指针',
  MODIFY COLUMN phar_recloc_dr int(11) NULL COMMENT '接收地点指针',
  MODIFY COLUMN phar_deptloc_dr int(11) NULL COMMENT '科室地点指针',
  MODIFY COLUMN phar_retno varchar(90) NULL COMMENT '退药单号',
  MODIFY COLUMN phar_ackstatus varchar(9) NULL COMMENT '确认状态（全Y）',
  MODIFY COLUMN phar_ackdate date NULL COMMENT '确认日期',
  MODIFY COLUMN phar_acktime datetime NULL COMMENT '确认时间',
  MODIFY COLUMN phar_ackuser int(11) NULL COMMENT '确认人';

-- ---------- ods_his_dhc_phareturnitm ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 17 条
ALTER TABLE ods_his_dhc_phareturnitm
  MODIFY COLUMN phari_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN phari_inci_dr int(11) NULL COMMENT '库存项目指针→ods_his_inc_itm.inci_rowid',
  MODIFY COLUMN phari_phar_parref bigint(20) NULL COMMENT '退药父引用',
  MODIFY COLUMN phari_oedis_dr varchar(762) NULL COMMENT '发药明细指针',
  MODIFY COLUMN phari_price decimal(18, 4) NULL COMMENT '单价',
  MODIFY COLUMN phari_qty decimal(18, 4) NULL COMMENT '数量',
  MODIFY COLUMN phari_reason_dr int(11) NULL COMMENT '退药原因指针',
  MODIFY COLUMN phari_reservedqty decimal(18, 4) NULL COMMENT '预留数量',
  MODIFY COLUMN phari_amount decimal(18, 4) NULL COMMENT '金额',
  MODIFY COLUMN phari_paadm_dr int(11) NULL COMMENT '就诊指针',
  MODIFY COLUMN phari_admloc_dr int(11) NULL COMMENT '就诊地点指针',
  MODIFY COLUMN phari_datedosing date NULL COMMENT '分发日期',
  MODIFY COLUMN phari_dodis_dr int(11) NULL COMMENT '发药打包指针',
  MODIFY COLUMN phari_childsub bigint(20) NULL COMMENT '子序号 (ALL NULL)',
  MODIFY COLUMN phari_bed_dr varchar(762) NULL COMMENT '床号指针',
  MODIFY COLUMN phari_retrqi_dr varchar(762) NULL COMMENT '退药申请指针',
  MODIFY COLUMN phari_deptloc_dr int(11) NULL COMMENT '科室地点 (ALL NULL)指针';

-- ---------- ods_his_dhc_phareturnitmlb ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 11 条
ALTER TABLE ods_his_dhc_phareturnitmlb
  MODIFY COLUMN pharil_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN pharil_qty decimal(18, 4) NULL COMMENT '数量',
  MODIFY COLUMN pharil_rp decimal(18, 4) NULL COMMENT '进价',
  MODIFY COLUMN pharil_rpamt decimal(18, 4) NULL COMMENT '进价金额',
  MODIFY COLUMN pharil_sp decimal(18, 4) NULL COMMENT '售价',
  MODIFY COLUMN pharil_spamt decimal(18, 4) NULL COMMENT '售价金额',
  MODIFY COLUMN pharil_phari_parref varchar(762) NULL COMMENT '退药明细父引用',
  MODIFY COLUMN pharil_childsub bigint(20) NULL COMMENT '子序号 (ALL NULL)',
  MODIFY COLUMN pharil_inclb_dr varchar(762) NULL COMMENT '库存批次指针',
  MODIFY COLUMN pharil_dspb_dr varchar(762) NULL COMMENT '打包指针',
  MODIFY COLUMN pharil_phdic_dr varchar(762) NULL COMMENT '发药孙表指针';

-- ---------- ods_his_dhc_phccat ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_phccat
  MODIFY COLUMN PHCC_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN PHCC_Hosp_Dr int(11) NULL COMMENT '医院指针→ods_his_ct_hospital.hosp_rowid（全2）',
  MODIFY COLUMN PHCC_Code varchar(90) NULL COMMENT '分类代码',
  MODIFY COLUMN PHCC_Desc varchar(90) NULL COMMENT '分类描述',
  MODIFY COLUMN PHCC_ParCat_Dr int(11) NULL COMMENT '父分类指针',
  MODIFY COLUMN PHCC_Level int(11) NULL COMMENT '分类层级 (ALL NULL)';

-- ---------- ods_his_dhc_phcgeneric ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_phcgeneric
  MODIFY COLUMN PHCGE_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN PHCGE_PHCGE_DR int(11) NULL COMMENT '通用名指针',
  MODIFY COLUMN PHCGE_PHCM_Dr int(11) NULL COMMENT '化学药指针',
  MODIFY COLUMN PHCGE_PHCF_Dr int(11) NULL COMMENT '剂型指针',
  MODIFY COLUMN PHCGE_PHCC_DR int(11) NULL COMMENT '药学分类指针',
  MODIFY COLUMN PHCGE_RecAdt_Flag varchar(9) NULL COMMENT '接收标志 (ALL NULL)',
  MODIFY COLUMN PHCGE_INCSC_DR int(11) NULL COMMENT '库存分类 (ALL NULL)指针';

-- ---------- ods_his_dhc_phchemical ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_dhc_phchemical
  MODIFY COLUMN PHCM_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN PHCM_Code varchar(90) NULL COMMENT '化学药代码',
  MODIFY COLUMN PHCM_Desc varchar(180) NULL COMMENT '化学药描述',
  MODIFY COLUMN PHCM_PHCC_Dr int(11) NULL COMMENT '药学分类指针';

-- ---------- ods_his_dhc_phcpivacat ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_dhc_phcpivacat
  MODIFY COLUMN PHCPivaCat_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN PHCPivaCat_Code varchar(45) NULL COMMENT '配液分类代码',
  MODIFY COLUMN PHCPivaCat_Desc varchar(660) NULL COMMENT '配液分类描述',
  MODIFY COLUMN PHCPivaCat_Attention varchar(900) NULL COMMENT '输注注意事项 (ALL NULL)';

-- ---------- ods_his_dhc_phdisitem ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 16 条
ALTER TABLE ods_his_dhc_phdisitem
  MODIFY COLUMN phdi_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN phdi_phd_parref bigint(20) NULL COMMENT '发药父引用',
  MODIFY COLUMN phdi_oeori_dr varchar(762) NULL COMMENT '医嘱明细指针',
  MODIFY COLUMN phdi_cfno varchar(90) NULL COMMENT '处方号（全0）',
  MODIFY COLUMN phdi_fyflag varchar(9) NULL COMMENT '发药标志（全1）',
  MODIFY COLUMN phdi_childsub bigint(20) NULL COMMENT '子序号 (ALL NULL)',
  MODIFY COLUMN phdi_papmi_dr int(11) NULL COMMENT '患者档案 (ALL NULL)指针',
  MODIFY COLUMN phdi_inclb_dr varchar(762) NULL COMMENT '库存批次 (ALL NULL)指针',
  MODIFY COLUMN phdi_qty decimal(18, 4) NULL COMMENT '数量 (ALL NULL)',
  MODIFY COLUMN phdi_payamount decimal(18, 4) NULL COMMENT '支付金额 (ALL NULL)',
  MODIFY COLUMN phdi_retqty decimal(18, 4) NULL COMMENT '退药数量 (ALL NULL)',
  MODIFY COLUMN phdi_ctloc_dr int(11) NULL COMMENT '地点 (ALL NULL)指针',
  MODIFY COLUMN phdi_unit_dr int(11) NULL COMMENT '单位 (ALL NULL)指针',
  MODIFY COLUMN phdi_price decimal(18, 4) NULL COMMENT '单价 (ALL NULL)',
  MODIFY COLUMN phdi_poisonmabianno varchar(90) NULL COMMENT '毒麻编号 (ALL NULL)',
  MODIFY COLUMN phdi_pyflag varchar(9) NULL COMMENT '配药完成标志 (ALL NULL)';

-- ---------- ods_his_dhc_phdisitmclb ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhc_phdisitmclb
  MODIFY COLUMN phdic_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN phdic_basqty decimal(18, 4) NULL COMMENT '基础数量',
  MODIFY COLUMN phdic_basretqty decimal(18, 4) NULL COMMENT '基础退药数量 (Almost NULL)',
  MODIFY COLUMN phdic_rp decimal(18, 4) NULL COMMENT '进价',
  MODIFY COLUMN phdic_rpamt decimal(18, 4) NULL COMMENT '进价金额',
  MODIFY COLUMN phdic_sp decimal(18, 4) NULL COMMENT '售价',
  MODIFY COLUMN phdic_spamt decimal(18, 4) NULL COMMENT '售价金额',
  MODIFY COLUMN phdic_phdi_parref varchar(762) NULL COMMENT '发药明细父引用',
  MODIFY COLUMN phdic_childsub bigint(20) NULL COMMENT '子序号 (ALL NULL)',
  MODIFY COLUMN phdic_inclb_dr varchar(762) NULL COMMENT '库存批次指针',
  MODIFY COLUMN phdic_status varchar(90) NULL COMMENT '状态 (ALL NULL)',
  MODIFY COLUMN phdic_dspb_dr varchar(762) NULL COMMENT '打包批次指针';

-- ---------- ods_his_dhc_phdispen ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 42 条
ALTER TABLE ods_his_dhc_phdispen
  MODIFY COLUMN phd_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN phd_papmi_dr int(11) NULL COMMENT '患者档案指针→ods_his_pa_patmas.PAPMI_RowId',
  MODIFY COLUMN phd_prtdate date NULL COMMENT '打印日期',
  MODIFY COLUMN phd_prt_dr varchar(57) NULL COMMENT '药房科室指针',
  MODIFY COLUMN phd_fydate date NULL COMMENT '发药日期',
  MODIFY COLUMN phd_fyflag varchar(9) NULL COMMENT '发药标志',
  MODIFY COLUMN phd_fytime datetime NULL COMMENT '发药时间',
  MODIFY COLUMN phd_phl_dr int(11) NULL COMMENT '药房指针',
  MODIFY COLUMN phd_php_fydr int(11) NULL COMMENT '发药药师指针',
  MODIFY COLUMN phd_php_pydr int(11) NULL COMMENT '配药药师指针',
  MODIFY COLUMN phd_phw_dr int(11) NULL COMMENT '病区指针',
  MODIFY COLUMN phd_pydate date NULL COMMENT '配药日期',
  MODIFY COLUMN phd_pyflag varchar(9) NULL COMMENT '配药标志（全1）',
  MODIFY COLUMN phd_pytime datetime NULL COMMENT '配药时间',
  MODIFY COLUMN phd_serialno decimal(18, 4) NULL COMMENT '流水号',
  MODIFY COLUMN phd_printflag varchar(9) NULL COMMENT '打印标志（全1）',
  MODIFY COLUMN phd_php_pydr2 int(11) NULL COMMENT '配药药师2 (Almost NULL)指针',
  MODIFY COLUMN phd_prescno varchar(90) NULL COMMENT '处方号',
  MODIFY COLUMN phd_pyeddate date NULL COMMENT '配药完成日期',
  MODIFY COLUMN phd_pyedtime datetime NULL COMMENT '配药完成时间',
  MODIFY COLUMN phd_month date NULL COMMENT '月份 (ALL NULL)',
  MODIFY COLUMN phd_cfflag varchar(9) NULL COMMENT '处方标志 (ALL NULL)',
  MODIFY COLUMN phd_nouse varchar(9) NULL COMMENT '未使用标志 (ALL NULL)',
  MODIFY COLUMN phd_php_cxdr int(11) NULL COMMENT '撤销药师 (ALL NULL)指针',
  MODIFY COLUMN phd_cxdate date NULL COMMENT '撤销日期 (ALL NULL)',
  MODIFY COLUMN phd_cxtime datetime NULL COMMENT '撤销时间 (ALL NULL)',
  MODIFY COLUMN phd_retflag varchar(9) NULL COMMENT '退药标志 (ALL NULL)',
  MODIFY COLUMN phd_mixflag varchar(9) NULL COMMENT '混合标志 (ALL NULL)',
  MODIFY COLUMN phd_paadm_dr int(11) NULL COMMENT '就诊 (ALL NULL)指针',
  MODIFY COLUMN phd_pattype varchar(9) NULL COMMENT '患者类型 (ALL NULL)',
  MODIFY COLUMN phd_owe_dr int(11) NULL COMMENT '欠费 (ALL NULL)指针',
  MODIFY COLUMN phd_pyckdate date NULL COMMENT '配药核对日期 (ALL NULL)',
  MODIFY COLUMN phd_pycktime datetime NULL COMMENT '配药核对时间 (ALL NULL)',
  MODIFY COLUMN phd_checkuser_dr int(11) NULL COMMENT '核对人 (ALL NULL)指针',
  MODIFY COLUMN phd_printnum int(11) NULL COMMENT '打印次数 (ALL NULL)',
  MODIFY COLUMN phd_getmedpername varchar(60) NULL COMMENT '取药人姓名 (ALL NULL)',
  MODIFY COLUMN phd_getmedpercardno varchar(120) NULL COMMENT '取药人证件号 (ALL NULL)',
  MODIFY COLUMN phd_phsendmednum int(11) NULL COMMENT '送药数量 (ALL NULL)',
  MODIFY COLUMN phd_datasource varchar(30) NULL COMMENT '数据来源 (ALL NULL)',
  MODIFY COLUMN phd_piet_dr int(11) NULL COMMENT '项目 (ALL NULL)指针',
  MODIFY COLUMN phd_fineherbflag varchar(12) NULL COMMENT '细药标志 (ALL NULL)',
  MODIFY COLUMN phd_status varchar(12) NULL COMMENT '状态 (ALL NULL)';

-- ---------- ods_his_dhc_phloc ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhc_phloc
  MODIFY COLUMN phl_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN phl_ctloc_dr int(11) NULL COMMENT '地点指针→ods_his_ct_loc.ctloc_rowid',
  MODIFY COLUMN phl_pyflag varchar(9) NULL COMMENT '配药标志',
  MODIFY COLUMN phl_fyflag varchar(9) NULL COMMENT '发药标志（全0）',
  MODIFY COLUMN phl_arithmet varchar(9) NULL COMMENT '运算方式',
  MODIFY COLUMN phl_tjflag varchar(9) NULL COMMENT '统计标志',
  MODIFY COLUMN phl_mixflag varchar(90) NULL COMMENT '混合标志',
  MODIFY COLUMN phl_auditflag varchar(9) NULL COMMENT '审核标志',
  MODIFY COLUMN phl_othlocretflag varchar(9) NULL COMMENT '其他地点退药标志（全N）',
  MODIFY COLUMN phl_autoauditflag varchar(9) NULL COMMENT '自动审核标志 (ALL NULL)',
  MODIFY COLUMN phl_reportflag varchar(9) NULL COMMENT '报到机标志 (ALL NULL)',
  MODIFY COLUMN phl_sendmsgflag varchar(9) NULL COMMENT '第三方发信息标志 (ALL NULL)';

-- ---------- ods_his_dhc_phretitm ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 16 条
ALTER TABLE ods_his_dhc_phretitm
  MODIFY COLUMN phrti_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN phrti_phret_parref bigint(20) NULL COMMENT '退药父引用',
  MODIFY COLUMN phrti_oeori_dr varchar(762) NULL COMMENT '医嘱明细指针',
  MODIFY COLUMN phrti_retqty decimal(18, 4) NULL COMMENT '退药数量',
  MODIFY COLUMN phrti_unit_dr int(11) NULL COMMENT '单位指针',
  MODIFY COLUMN phrti_amount decimal(18, 4) NULL COMMENT '金额',
  MODIFY COLUMN phrti_price decimal(18, 4) NULL COMMENT '单价',
  MODIFY COLUMN phrti_rp decimal(18, 4) NULL COMMENT '进价',
  MODIFY COLUMN phrti_rpamt decimal(18, 4) NULL COMMENT '进价金额',
  MODIFY COLUMN phrti_inv int(11) NULL COMMENT '发票ID',
  MODIFY COLUMN phrti_childsub bigint(20) NULL COMMENT '子序号 (ALL NULL)',
  MODIFY COLUMN phrti_frf_dr int(11) NULL COMMENT '退药原因 (ALL NULL)指针',
  MODIFY COLUMN phrti_phdi_dr varchar(762) NULL COMMENT '发药明细指针',
  MODIFY COLUMN phrti_phdic_dr varchar(762) NULL COMMENT '发药孙表指针',
  MODIFY COLUMN phrti_dspb_dr varchar(762) NULL COMMENT '退药打包指针',
  MODIFY COLUMN phrti_inclb_dr varchar(762) NULL COMMENT '科室库存批次指针';

-- ---------- ods_his_dhc_phreturn ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 18 条
ALTER TABLE ods_his_dhc_phreturn
  MODIFY COLUMN phret_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN phret_date date NULL COMMENT '退药日期',
  MODIFY COLUMN phret_time datetime NULL COMMENT '退药时间',
  MODIFY COLUMN phret_phl_dr int(11) NULL COMMENT '药房指针',
  MODIFY COLUMN phret_prt_dr varchar(57) NULL COMMENT '药房科室指针',
  MODIFY COLUMN phret_inv varchar(90) NULL COMMENT '发票号 (Almost NULL)',
  MODIFY COLUMN phret_phd_dr int(11) NULL COMMENT '发药指针',
  MODIFY COLUMN phret_php_dr int(11) NULL COMMENT '药师指针',
  MODIFY COLUMN phret_rfr_dr int(11) NULL COMMENT '退药原因指针',
  MODIFY COLUMN phret_newprt_dr varchar(57) NULL COMMENT '新药房科室指针',
  MODIFY COLUMN phret_req_dr varchar(90) NULL COMMENT '申请指针',
  MODIFY COLUMN phret_code varchar(90) NULL COMMENT '退药单号 (ALL NULL)',
  MODIFY COLUMN phret_month date NULL COMMENT '月份 (ALL NULL)',
  MODIFY COLUMN phret_total decimal(18, 4) NULL COMMENT '合计 (ALL NULL)',
  MODIFY COLUMN phret_tyclflag varchar(9) NULL COMMENT '退药处理标志 (ALL NULL)',
  MODIFY COLUMN phret_paadm_dr int(11) NULL COMMENT '就诊 (ALL NULL)指针',
  MODIFY COLUMN phret_type varchar(9) NULL COMMENT '退药类型 (ALL NULL)',
  MODIFY COLUMN phret_ctlocdoctor varchar(150) NULL COMMENT '药房医师 (ALL NULL)';

-- ---------- ods_his_ph_manufacturer ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_ph_manufacturer
  MODIFY COLUMN phmnf_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN phmnf_hospital_dr int(11) NULL COMMENT '医院 (Almost NULL)指针→ods_his_ct_hospital.hosp_rowid（全2）',
  MODIFY COLUMN phmnf_name varchar(660) NULL COMMENT '厂商名称',
  MODIFY COLUMN phmnf_address varchar(12288) NULL COMMENT '厂商地址 (Almost NULL)',
  MODIFY COLUMN phmnf_tel varchar(45) NULL COMMENT '联系电话（全17338662235） (Almost NULL)',
  MODIFY COLUMN phmnf_code varchar(660) NULL COMMENT '厂商代码',
  MODIFY COLUMN phmnf_shortname varchar(150) NULL COMMENT '厂商简称';

-- ---------- ods_his_phain_statcat ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_phain_statcat
  MODIFY COLUMN PINSC_RowID varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN PINSC_ChildSub int(11) NULL COMMENT '子序号（全1）',
  MODIFY COLUMN PINSC_Code varchar(150) NULL COMMENT '统计类别代码',
  MODIFY COLUMN PINSC_Desc varchar(150) NULL COMMENT '统计类别描述',
  MODIFY COLUMN PINSC_ST_Parref int(11) NULL COMMENT '统计父引用';

-- ---------- ods_his_phain_statdetail ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_phain_statdetail
  MODIFY COLUMN PINSD_RowID varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN PINSD_INCI_Dr int(11) NULL COMMENT '库存项目指针→ods_his_inc_itm.inci_rowid',
  MODIFY COLUMN PINSD_ChildSub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN PINSD_SC_Parref varchar(762) NULL COMMENT '统计类别父引用';

-- ---------- ods_his_phain_stattype ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_phain_stattype
  MODIFY COLUMN PINST_RowID bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN PINST_Code varchar(150) NULL COMMENT '统计类型代码',
  MODIFY COLUMN PINST_Desc varchar(150) NULL COMMENT '统计类型描述',
  MODIFY COLUMN PINST_Remarks varchar(150) NULL COMMENT '统计类型备注';

-- ---------- ods_his_phc_drgform ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 48 条
ALTER TABLE ods_his_phc_drgform
  MODIFY COLUMN PHCDF_RowId varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN PHCDF_CTUOM_DR int(11) NULL COMMENT '计量单位指针→ods_his_ct_uom.ctuom_rowid',
  MODIFY COLUMN PHCDF_PHCF_DR int(11) NULL COMMENT '剂型指针',
  MODIFY COLUMN PHCDF_PHCFR_DR int(11) NULL COMMENT '频次指针',
  MODIFY COLUMN PHCDF_PHCIN_DR int(11) NULL COMMENT '用法指针',
  MODIFY COLUMN PHCDF_PHCDU_DR int(11) NULL COMMENT '疗程 (Almost NULL)指针',
  MODIFY COLUMN PHCDF_BaseQty decimal(18, 4) NULL COMMENT '基础数量（全1.0000）',
  MODIFY COLUMN PHCDF_DeductPartially varchar(9) NULL COMMENT '部分扣减标志',
  MODIFY COLUMN PHCDF_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PHCDF_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN PHCDF_OfficialCode varchar(90) NULL COMMENT '官方编码（全||）',
  MODIFY COLUMN PHCDF_DateFrom date NULL COMMENT '生效开始日期',
  MODIFY COLUMN PHCDF_PHCD_ParRef int(11) NULL COMMENT '药学项主表引用',
  MODIFY COLUMN PHCDF_ChildSub decimal(18, 4) NULL COMMENT '子序号（全1.0000）',
  MODIFY COLUMN PHCDF_PHCPA_DR int(11) NULL COMMENT '包装 (ALL NULL)指针',
  MODIFY COLUMN PHCDF_PHCDO_DR int(11) NULL COMMENT '剂量 (ALL NULL)指针',
  MODIFY COLUMN PHCDF_PHCS_DR int(11) NULL COMMENT '含量强度 (ALL NULL)指针',
  MODIFY COLUMN PHCDF_PHCP_DR int(11) NULL COMMENT '药剂 (ALL NULL)指针',
  MODIFY COLUMN PHCDF_ATCBin varchar(30) NULL COMMENT 'ATC分类 (ALL NULL)',
  MODIFY COLUMN PHCDF_InPatDuration_DR int(11) NULL COMMENT '住院疗程 (ALL NULL)指针',
  MODIFY COLUMN PHCDF_Price1 decimal(18, 4) NULL COMMENT '价格1（MIMS） (ALL NULL)',
  MODIFY COLUMN PHCDF_Price2 decimal(18, 4) NULL COMMENT '价格2 (ALL NULL)',
  MODIFY COLUMN PHCDF_MIMSno varchar(90) NULL COMMENT 'MIMS编号 (ALL NULL)',
  MODIFY COLUMN PHCDF_UpdateUser int(11) NULL COMMENT '更新人 (ALL NULL)',
  MODIFY COLUMN PHCDF_MaxNumberRepeats decimal(18, 4) NULL COMMENT '最大重复次数 (ALL NULL)',
  MODIFY COLUMN PHCDF_DateTo date NULL COMMENT '生效结束日期 (ALL NULL)',
  MODIFY COLUMN PHCDF_GenRtForm_DR varchar(762) NULL COMMENT '通用剂型 (ALL NULL)指针',
  MODIFY COLUMN PHCDF_Route_DR int(11) NULL COMMENT '给药途径 (ALL NULL)指针',
  MODIFY COLUMN PHCDF_Formulary varchar(9) NULL COMMENT '处方集标志 (ALL NULL)',
  MODIFY COLUMN PHCDF_Preferred varchar(9) NULL COMMENT '首选标志 (ALL NULL)',
  MODIFY COLUMN PHCDF_AdminRoute_DR int(11) NULL COMMENT '给药途径 (ALL NULL)指针',
  MODIFY COLUMN PHCDF_RoundIndivAdmin varchar(9) NULL COMMENT '取整个体化给药 (ALL NULL)',
  MODIFY COLUMN PHCDF_IVExpiry decimal(18, 4) NULL COMMENT '静脉用药有效期 (ALL NULL)',
  MODIFY COLUMN PHCDF_Volume decimal(18, 4) NULL COMMENT '容量 (ALL NULL)',
  MODIFY COLUMN PHCDF_PBSQuan decimal(18, 4) NULL COMMENT 'PBS数量 (ALL NULL)',
  MODIFY COLUMN PHCDF_Poison_DR int(11) NULL COMMENT '毒麻药品 (ALL NULL)指针',
  MODIFY COLUMN PHCDF_RegionCodeFDB varchar(90) NULL COMMENT '区域码FDB (ALL NULL)',
  MODIFY COLUMN PHCDF_NeverCalculateQty varchar(9) NULL COMMENT '不计算数量标志 (ALL NULL)',
  MODIFY COLUMN PHCDF_ExternalData varchar(9) NULL COMMENT '外部数据 (ALL NULL)',
  MODIFY COLUMN PHCDF_Modified varchar(9) NULL COMMENT '修改标志 (ALL NULL)',
  MODIFY COLUMN PHCDF_ExtraDetails varchar(180) NULL COMMENT '附加明细 (ALL NULL)',
  MODIFY COLUMN PHCDF_AdvReaction string NULL COMMENT '不良反应信息 (ALL NULL)',
  MODIFY COLUMN PHCDF_ContraInd string NULL COMMENT '禁忌证信息 (ALL NULL)',
  MODIFY COLUMN PHCDF_Indication string NULL COMMENT '适应证信息 (ALL NULL)',
  MODIFY COLUMN PHCDF_Interaction string NULL COMMENT '相互作用 (ALL NULL)',
  MODIFY COLUMN PHCDF_Monograph string NULL COMMENT '专论 (ALL NULL)',
  MODIFY COLUMN PHCDF_Precaution string NULL COMMENT '特殊注意事项 (ALL NULL)',
  MODIFY COLUMN PHCDF_Warning string NULL COMMENT '警告 (ALL NULL)';

-- ---------- ods_his_phc_drgformext ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 62 条
ALTER TABLE ods_his_phc_drgformext
  MODIFY COLUMN PHCDF_RowId varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN PHCDF_WHODDDUom_Dr varchar(150) NULL COMMENT 'WHO原始DDD值单位指针→ods_his_ct_uom.ctuom_rowid',
  MODIFY COLUMN PHCDF_CalcuDose varchar(150) NULL COMMENT '按总剂量计算整包装（门诊一天量）',
  MODIFY COLUMN PHCDF_OPSkinTestYY varchar(150) NULL COMMENT '门诊皮试用原液',
  MODIFY COLUMN PHCDF_IPSkinTestYY varchar(150) NULL COMMENT '住院皮试用原液',
  MODIFY COLUMN PHCDF_DDD decimal(18, 4) NULL COMMENT '成人常用剂量（参考）',
  MODIFY COLUMN PHCDF_CHPhSpecInstr varchar(150) NULL COMMENT '草药默认备注 (Almost NULL)',
  MODIFY COLUMN PHCDF_AntibioticFlag varchar(9) NULL COMMENT '抗菌药标志',
  MODIFY COLUMN PHCDF_CriticalFlag varchar(9) NULL COMMENT '危重药标志（全N）',
  MODIFY COLUMN PHCDF_WHONET varchar(150) NULL COMMENT 'WHONET码',
  MODIFY COLUMN PHCDF_WHODDD varchar(150) NULL COMMENT 'WHO定义的原始DDD值',
  MODIFY COLUMN PHCDF_ProvinceComm varchar(150) NULL COMMENT '省属常用药物（全N）',
  MODIFY COLUMN PHCDF_PHCC_Dr int(11) NULL COMMENT '新药学分类指针',
  MODIFY COLUMN PHCDF_SingleUseFlag varchar(9) NULL COMMENT '单味使用标志（全N）',
  MODIFY COLUMN PHCDF_Tumble varchar(15) NULL COMMENT '易跌倒标志（全N）',
  MODIFY COLUMN PHCDF_Dope varchar(15) NULL COMMENT '兴奋剂（运动员禁用）（全N）',
  MODIFY COLUMN PHCDF_AllergyFlag varchar(9) NULL COMMENT '过敏标志（全N）',
  MODIFY COLUMN PHCDF_DietTaboo varchar(9) NULL COMMENT '饮食禁忌（全N）',
  MODIFY COLUMN PHCDF_FirstAid varchar(9) NULL COMMENT '急救药品（全N）',
  MODIFY COLUMN PHCDF_BasicDrug varchar(9) NULL COMMENT '国家基本药物标志',
  MODIFY COLUMN PHCDF_Drugbase2 varchar(9) NULL COMMENT '省基本药物（全N）',
  MODIFY COLUMN PHCDF_PDrugbase1 varchar(9) NULL COMMENT '市基本药物（全N）',
  MODIFY COLUMN PHCDF_PDrugbase2 varchar(9) NULL COMMENT '区县基本药物（全N）',
  MODIFY COLUMN PHCDF_Codex varchar(9) NULL COMMENT '中国药典标志',
  MODIFY COLUMN PHCDF_Test varchar(9) NULL COMMENT '临床验证用药标志',
  MODIFY COLUMN PHCDF_TpnFlag varchar(9) NULL COMMENT 'TPN标志',
  MODIFY COLUMN PHCDF_MonitorFlag varchar(90) NULL COMMENT '重点监控标记',
  MODIFY COLUMN PHCDF_CQZTFlag varchar(9) NULL COMMENT '长期嘱托',
  MODIFY COLUMN PHCDF_ONEFlag varchar(9) NULL COMMENT '临时嘱托',
  MODIFY COLUMN PHCDF_Spec varchar(150) NULL COMMENT '含量规格',
  MODIFY COLUMN PHCDF_MenstruumFlag varchar(30) NULL COMMENT '溶媒标志（全7iu:16mg） (Almost NULL)',
  MODIFY COLUMN PHCDF_CHNInjectFlag varchar(9) NULL COMMENT '中药注射剂标记',
  MODIFY COLUMN PHCDF_ParenNutriFlag varchar(9) NULL COMMENT '肠外营养药品（全N） (Almost NULL)',
  MODIFY COLUMN PHCDF_HormoneFlag varchar(9) NULL COMMENT '激素类药品',
  MODIFY COLUMN PHCDF_BloodFlag varchar(9) NULL COMMENT '血液制品',
  MODIFY COLUMN PHCDF_NACode varchar(90) NULL COMMENT '毒麻药品编号 (Almost NULL)',
  MODIFY COLUMN PHCDF_OMFlag varchar(9) NULL COMMENT '附加说明默认自备（全N）',
  MODIFY COLUMN PHCDF_AntiTumor varchar(9) NULL COMMENT '抗肿瘤标志',
  MODIFY COLUMN PHCDF_ChildSub bigint(20) NULL COMMENT '子序号（全1）',
  MODIFY COLUMN PHCDF_PHCD_ParRef int(11) NULL COMMENT '药品剂型父引用',
  MODIFY COLUMN PHCDF_AgeLimit varchar(150) NULL COMMENT '年龄限制 (ALL NULL)',
  MODIFY COLUMN PHCDF_InsuDoseZero varchar(150) NULL COMMENT '医保剂量上传为0 (ALL NULL)',
  MODIFY COLUMN PHCDF_ivgttSpeed varchar(150) NULL COMMENT '滴速 (ALL NULL)',
  MODIFY COLUMN PHCDF_GranulesFact varchar(150) NULL COMMENT '颗粒剂与饮片转换系数 (ALL NULL)',
  MODIFY COLUMN PHCDF_ATCCode varchar(150) NULL COMMENT 'ATC代码 (ALL NULL)',
  MODIFY COLUMN PHCDF_InsuCode varchar(150) NULL COMMENT '医保代码 (ALL NULL)',
  MODIFY COLUMN PHCDF_SCDI_Dr int(11) NULL COMMENT '主辅用药 (ALL NULL)指针',
  MODIFY COLUMN PHCDF_HighRisk varchar(150) NULL COMMENT '高危标志 (ALL NULL)',
  MODIFY COLUMN PHCDF_DefaultUomDr int(11) NULL COMMENT '默认等效单位 (ALL NULL)指针',
  MODIFY COLUMN PHCDF_OtherName varchar(150) NULL COMMENT '药品别名 (ALL NULL)',
  MODIFY COLUMN PHCDF_PivaCatDr int(11) NULL COMMENT '药品配液分类 (ALL NULL)指针',
  MODIFY COLUMN PHCDF_CYAddWaterQTY varchar(15) NULL COMMENT '草药煎药加水系数 (ALL NULL)',
  MODIFY COLUMN PHCDF_OTC varchar(90) NULL COMMENT '非处方标志 (ALL NULL)',
  MODIFY COLUMN PHCDF_ChronicMedFlag varchar(9) NULL COMMENT '慢病用药 (ALL NULL)',
  MODIFY COLUMN PHCDF_AdjuvDrg_Dr int(11) NULL COMMENT '辅助用药类型 (ALL NULL)指针',
  MODIFY COLUMN PHCDF_ChphGrade varchar(150) NULL COMMENT '草药等级 (ALL NULL)',
  MODIFY COLUMN PHCDF_PreExamFlag varchar(9) NULL COMMENT '院前检查用药 (ALL NULL)',
  MODIFY COLUMN PHCDF_NoBreakFlag varchar(9) NULL COMMENT '不可拆分标志 (ALL NULL)',
  MODIFY COLUMN PHCDF_OnlyShort varchar(9) NULL COMMENT '仅可开临时医嘱 (ALL NULL)',
  MODIFY COLUMN PHCDF_RareDrug varchar(9) NULL COMMENT '稀缺药标志 (ALL NULL)',
  MODIFY COLUMN PHCDF_TermPreg varchar(9) NULL COMMENT '孕期终止标志 (ALL NULL)',
  MODIFY COLUMN PHCDF_HemophiliaFlag varchar(9) NULL COMMENT '血友病标志 (ALL NULL)';

-- ---------- ods_his_phc_drgformprop ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_phc_drgformprop
  MODIFY COLUMN phcdfp_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN phcdfp_code varchar(150) NOT NULL COMMENT '属性代码',
  MODIFY COLUMN phcdfp_val varchar(150) NULL COMMENT '属性值',
  MODIFY COLUMN phcdfp_parref varchar(762) NOT NULL COMMENT '剂型父引用',
  MODIFY COLUMN phcdfp_childsub bigint(20) NULL COMMENT '子序号 (ALL NULL)',
  MODIFY COLUMN phcdfp_desc varchar(150) NULL COMMENT '属性名称 (ALL NULL)';

-- ---------- ods_his_phc_drgmast ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 20 条
ALTER TABLE ods_his_phc_drgmast
  MODIFY COLUMN PHCD_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN PHCD_PHMNF_DR int(11) NULL COMMENT '生产厂商指针→ods_his_dhc_manf_addioninfo.MANF_Rowid',
  MODIFY COLUMN PHCD_Code varchar(90) NULL COMMENT '药品代码',
  MODIFY COLUMN PHCD_Name varchar(360) NULL COMMENT '药品名称及规格',
  MODIFY COLUMN PHCD_PHCSC_DR varchar(762) NULL COMMENT '药理学子分类 (Almost NULL)指针（全7iu:16mg*1]临）',
  MODIFY COLUMN PHCD_PHCPO_DR int(11) NULL COMMENT '管制分类指针',
  MODIFY COLUMN PHCD_NotUseFlag varchar(9) NULL COMMENT '停用标志（全N）',
  MODIFY COLUMN PHCD_LabelName1 varchar(360) NULL COMMENT '中文标号 (Almost NULL)',
  MODIFY COLUMN PHCD_LabelName2 varchar(360) NULL COMMENT '外文标号（全||）',
  MODIFY COLUMN PHCD_UpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN PHCD_UpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN PHCD_UpdateUser int(11) NULL COMMENT '更新人（全12048） (Almost NULL)',
  MODIFY COLUMN PHCD_Generic_DR int(11) NULL COMMENT '通用名指针',
  MODIFY COLUMN PHCD_ProductName varchar(222) NULL COMMENT '产品全称 (ALL NULL)',
  MODIFY COLUMN PHCD_MinSubCat_DR varchar(762) NULL COMMENT '药理学小子分类 (ALL NULL)指针',
  MODIFY COLUMN PHCD_MIMSNo decimal(18, 4) NULL COMMENT 'MIMS编号 (ALL NULL)',
  MODIFY COLUMN PHCD_Stat varchar(3) NULL COMMENT '状态 (ALL NULL)',
  MODIFY COLUMN PHCD_Logo varchar(9) NULL COMMENT '药品标识图标 (ALL NULL)',
  MODIFY COLUMN PHCD_PHDIS_DR int(11) NULL COMMENT '发放 (ALL NULL)指针',
  MODIFY COLUMN PHCD_OfficialCode varchar(36) NULL COMMENT '官方编码 (ALL NULL)';

-- ---------- ods_his_phc_duration ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_phc_duration
  MODIFY COLUMN PHCDU_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN PHCDU_Code varchar(45) NULL COMMENT '疗程代码',
  MODIFY COLUMN PHCDU_Factor decimal(18, 4) NULL COMMENT '疗程系数',
  MODIFY COLUMN PHCDU_Desc1 varchar(660) NULL COMMENT '中文描述',
  MODIFY COLUMN PHCDU_Desc2 varchar(660) NULL COMMENT '外文描述',
  MODIFY COLUMN PHCDU_DateFrom date NULL COMMENT '生效开始日期',
  MODIFY COLUMN PHCDU_DateTo date NULL COMMENT '生效结束日期 (ALL NULL)';

-- ---------- ods_his_phc_form ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_phc_form
  MODIFY COLUMN phcf_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN phcf_code varchar(45) NULL COMMENT '剂型代码',
  MODIFY COLUMN phcf_desc varchar(660) NULL COMMENT '剂型描述',
  MODIFY COLUMN phcf_timsno varchar(18) NULL COMMENT 'TIMS编号 (ALL NULL)';

-- ---------- ods_his_phc_formdoseequiv ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_phc_formdoseequiv
  MODIFY COLUMN eq_rowid varchar(762) NOT NULL COMMENT '主键',
  MODIFY COLUMN eq_ctuom_dr int(11) NULL COMMENT '计量单位指针→ods_his_ct_uom.ctuom_rowid',
  MODIFY COLUMN eq_childsub varchar(255) NOT NULL COMMENT '子序号',
  MODIFY COLUMN eq_qty decimal(18, 4) NULL COMMENT '数量',
  MODIFY COLUMN eq_defaultdose decimal(18, 4) NULL COMMENT '默认剂量',
  MODIFY COLUMN eq_defaultflag varchar(9) NULL COMMENT '默认等效标志',
  MODIFY COLUMN eq_parref varchar(762) NOT NULL COMMENT '剂型父引用';

-- ---------- ods_his_phc_instruc ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_phc_instruc
  MODIFY COLUMN phcin_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN phcin_code varchar(45) NULL COMMENT '用法代码',
  MODIFY COLUMN phcin_desc1 varchar(660) NULL COMMENT '中文描述',
  MODIFY COLUMN phcin_desc2 varchar(660) NULL COMMENT '外文描述',
  MODIFY COLUMN phcin_activeflag varchar(9) NULL COMMENT '启用标志',
  MODIFY COLUMN phcin_clinictype string NULL COMMENT '临床类型 (Almost NULL)';

-- ---------- ods_his_phc_poison ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_phc_poison
  MODIFY COLUMN PHCPO_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN PHCPO_Code varchar(45) NULL COMMENT '毒麻代码',
  MODIFY COLUMN PHCPO_Desc varchar(660) NULL COMMENT '毒麻描述',
  MODIFY COLUMN PHCPO_OTCFlag varchar(9) NULL COMMENT '非处方标志（全N）',
  MODIFY COLUMN PHCPO_SaleRpt varchar(9) NULL COMMENT '销售记录上报标志（全N）',
  MODIFY COLUMN PHCPO_MHRpt varchar(9) NULL COMMENT '卫健委上报标志（全N）';
