-- 东华HIS全表字段注释补充汇总
-- 共 38 张表，176 个字段注释
-- (ALL NULL): 43 个，(Almost Null): 7 个
-- 生成时间: 2026-10-28

-- ods_his_apc_vendcat
ALTER TABLE ods_his_apc_vendcat
  MODIFY COLUMN apcvc_cocode_dr int(11) COMMENT '单位 (ALL NULL)',
  MODIFY COLUMN apcvc_code varchar(45) COMMENT '代码',
  MODIFY COLUMN apcvc_desc varchar(660) COMMENT '描述';

-- ods_his_arc_billgrp
ALTER TABLE ods_his_arc_billgrp
  MODIFY COLUMN arcbg_code varchar(45) COMMENT '代码',
  MODIFY COLUMN arcbg_abbrev varchar(360) COMMENT '缩写',
  MODIFY COLUMN arcbg_desc varchar(660) COMMENT '描述';

-- ods_his_arc_billsub
ALTER TABLE ods_his_arc_billsub
  MODIFY COLUMN arcsg_arcbg_parref int(11) COMMENT '父表RowID',
  MODIFY COLUMN arcsg_code varchar(45) COMMENT '描述',
  MODIFY COLUMN arcsg_desc varchar(660) COMMENT '代码',
  MODIFY COLUMN arcsg_abbrev varchar(360) COMMENT '缩写';

-- ods_his_arc_itemcat
ALTER TABLE ods_his_arc_itemcat
  MODIFY COLUMN arcic_code varchar(210) COMMENT '代码',
  MODIFY COLUMN arcic_desc varchar(660) COMMENT '描述',
  MODIFY COLUMN arcic_ordertype varchar(60) COMMENT '医嘱类型',
  MODIFY COLUMN arcic_ordcat_dr int(11) COMMENT '医嘱分类',
  MODIFY COLUMN arcic_execcateg_dr int(11) COMMENT '执行类型',
  MODIFY COLUMN arcic_template varchar(90) COMMENT 'Template (ALL NULL)',
  MODIFY COLUMN arcic_calcqtyflag varchar(9) COMMENT '计算数量',
  MODIFY COLUMN arcic_nurseworkbench varchar(9) COMMENT '在护士站显示 (ALL NULL)',
  MODIFY COLUMN arcic_textresulttype_dr int(11) COMMENT '文本结果类型 (ALL NULL)';

-- ods_his_arc_ordsets
ALTER TABLE ods_his_arc_ordsets
  MODIFY COLUMN arcos_code varchar(45) COMMENT '代码',
  MODIFY COLUMN arcos_activeflag varchar(9) COMMENT '激活',
  MODIFY COLUMN arcos_desc varchar(660) COMMENT '描述',
  MODIFY COLUMN arcos_effdate date COMMENT '生效日期',
  MODIFY COLUMN arcos_ordcat_dr int(11) COMMENT '医嘱大类',
  MODIFY COLUMN arcos_ordsubcat_dr int(11) COMMENT '医嘱子类',
  MODIFY COLUMN arcos_labtraktestset varchar(30) COMMENT 'LabTrak检测组套代码 (ALL NULL)',
  MODIFY COLUMN arcos_servicegroup_dr int(11) COMMENT '服务组 (ALL NULL)',
  MODIFY COLUMN arcos_defpriority_dr int(11) COMMENT '默认优先级 (ALL NULL)',
  MODIFY COLUMN arcos_billgroup_dr int(11) COMMENT '账单组 (ALL NULL)',
  MODIFY COLUMN arcos_billsub_dr varchar(762) COMMENT '账单子组 (ALL NULL)',
  MODIFY COLUMN arcos_durationdr int(11) COMMENT '疗程 (Almost Null)',
  MODIFY COLUMN arcos_frequencydr int(11) COMMENT '频次 (Almost Null)';

-- ods_his_ct_carprvtp
ALTER TABLE ods_his_ct_carprvtp
  MODIFY COLUMN ctcpt_code varchar(45) COMMENT '代码',
  MODIFY COLUMN ctcpt_desc varchar(660) COMMENT '描述',
  MODIFY COLUMN ctcpt_activeflag varchar(9) COMMENT '激活',
  MODIFY COLUMN ctcpt_internaltype varchar(30) COMMENT 'Internal Type',
  MODIFY COLUMN ctcpt_datefrom date COMMENT '生效日期',
  MODIFY COLUMN ctcpt_dateto date COMMENT '截止日期 (ALL NULL)',
  MODIFY COLUMN ctcpt_arcim_dr varchar(762) COMMENT 'Order Item (ALL NULL)';

-- ods_his_ct_healthcareprovider
ALTER TABLE ods_his_ct_healthcareprovider
  MODIFY COLUMN hcp_code varchar(135) COMMENT '编码',
  MODIFY COLUMN hcp_desc varchar(1980) COMMENT '名称';

-- ods_his_ct_paymode
ALTER TABLE ods_his_ct_paymode
  MODIFY COLUMN ctpm_code varchar(90) COMMENT '代码',
  MODIFY COLUMN ctpm_desc varchar(1320) COMMENT '描述',
  MODIFY COLUMN ctpm_notuseflag varchar(18) COMMENT '不可用标志',
  MODIFY COLUMN ctpm_grpcode varchar(78) COMMENT '支付协定 (ALL NULL)',
  MODIFY COLUMN ctpm_datefrom date COMMENT '生效日期',
  MODIFY COLUMN ctpm_dateto date COMMENT '截止日期 (ALL NULL)';

-- ods_his_ct_uom
ALTER TABLE ods_his_ct_uom
  MODIFY COLUMN ctuom_code varchar(300) COMMENT '代码',
  MODIFY COLUMN ctuom_desc varchar(660) COMMENT '描述',
  MODIFY COLUMN ctuom_foreigndesc varchar(90) COMMENT '国外的名称';

-- ods_his_ct_zip
ALTER TABLE ods_his_ct_zip
  MODIFY COLUMN ctzip_hcregion_dr int(11) COMMENT 'HC Region (ALL NULL)',
  MODIFY COLUMN ctzip_datefrom date COMMENT '生效日期',
  MODIFY COLUMN ctzip_dateto date COMMENT '截止日期 (ALL NULL)';

-- ods_his_dhcmrbed
ALTER TABLE ods_his_dhcmrbed
  MODIFY COLUMN mr_date date COMMENT '日期',
  MODIFY COLUMN mr_loc int(11) COMMENT '科室',
  MODIFY COLUMN mr_ward int(11) COMMENT '病区';

-- ods_his_inc_itm
ALTER TABLE ods_his_inc_itm
  MODIFY COLUMN inci_rowid bigint(20) COMMENT 'Row ID';

-- ods_his_inc_stkbin
ALTER TABLE ods_his_inc_stkbin
  MODIFY COLUMN incsb_code varchar(45) COMMENT '代码',
  MODIFY COLUMN incsb_desc varchar(660) COMMENT '描述';

-- ods_his_inc_stkcat
ALTER TABLE ods_his_inc_stkcat
  MODIFY COLUMN incsc_code varchar(45) COMMENT '代码',
  MODIFY COLUMN incsc_desc varchar(660) COMMENT '描述';

-- ods_his_mrc_diagnostype
ALTER TABLE ods_his_mrc_diagnostype
  MODIFY COLUMN dtyp_code varchar(45) COMMENT '代码',
  MODIFY COLUMN dtyp_desc varchar(660) COMMENT '描述';

-- ods_his_mrc_observationitem
ALTER TABLE ods_his_mrc_observationitem
  MODIFY COLUMN itm_code varchar(135) COMMENT '代码',
  MODIFY COLUMN itm_desc varchar(1980) COMMENT '描述',
  MODIFY COLUMN itm_inputtype varchar(90) COMMENT '输入类型 (ALL NULL)',
  MODIFY COLUMN itm_ctuom_dr int(11) COMMENT '测量单位 (ALL NULL)',
  MODIFY COLUMN itm_length double COMMENT '输入的长度 (ALL NULL)',
  MODIFY COLUMN itm_fluidbalancetype varchar(54) COMMENT '液体平衡类型 (ALL NULL)',
  MODIFY COLUMN itm_graphcolor varchar(270) COMMENT '颜色',
  MODIFY COLUMN itm_system varchar(27) COMMENT '查看图型 (ALL NULL)',
  MODIFY COLUMN itm_graphmarker double COMMENT '标记 (ALL NULL)',
  MODIFY COLUMN itm_graphpattern double COMMENT '图案模式 (ALL NULL)';

-- ods_his_oec_orderstatus
ALTER TABLE ods_his_oec_orderstatus
  MODIFY COLUMN ostat_desc varchar(660) COMMENT '描述';

-- ods_his_oec_ordertype
ALTER TABLE ods_his_oec_ordertype
  MODIFY COLUMN typ_code varchar(45) COMMENT '代码';

-- ods_his_oec_priority
ALTER TABLE ods_his_oec_priority
  MODIFY COLUMN oecpr_code varchar(45) COMMENT '代码',
  MODIFY COLUMN oecpr_desc varchar(660) COMMENT '描述',
  MODIFY COLUMN oecpr_priority varchar(90) COMMENT 'Priority';

-- ods_his_orc_anaestmethod
ALTER TABLE ods_his_orc_anaestmethod
  MODIFY COLUMN anmet_code varchar(135) COMMENT '代码',
  MODIFY COLUMN anmet_desc varchar(1980) COMMENT '描述',
  MODIFY COLUMN anmet_arcos_dr varchar(450) COMMENT '医嘱套 (ALL NULL)',
  MODIFY COLUMN anmet_datefrom date COMMENT '生效日期',
  MODIFY COLUMN anmet_type_dr int(11) COMMENT '类型';

-- ods_his_orc_operation
ALTER TABLE ods_his_orc_operation
  MODIFY COLUMN oper_code varchar(45) COMMENT '代码',
  MODIFY COLUMN oper_desc varchar(660) COMMENT '描述',
  MODIFY COLUMN oper_arcim_dr varchar(762) COMMENT '默认医嘱项目 (ALL NULL)',
  MODIFY COLUMN oper_dateactivefrom date COMMENT '执行日期从',
  MODIFY COLUMN oper_activedateto date COMMENT '执行日期到',
  MODIFY COLUMN oper_defaultcategory_dr int(11) COMMENT '手术种类 (ALL NULL)',
  MODIFY COLUMN oper_icd10 varchar(90) COMMENT 'ICD代码';

-- ods_his_pac_admreason
ALTER TABLE ods_his_pac_admreason
  MODIFY COLUMN rea_code varchar(45) COMMENT '代码',
  MODIFY COLUMN rea_desc varchar(660) COMMENT '描述',
  MODIFY COLUMN rea_datefrom date COMMENT '生效日期',
  MODIFY COLUMN rea_dateto date COMMENT '截止日期';

-- ods_his_pac_bed
ALTER TABLE ods_his_pac_bed
  MODIFY COLUMN bed_ward_parref int(11) COMMENT '父表RowID',
  MODIFY COLUMN bed_room_dr int(11) COMMENT '房间',
  MODIFY COLUMN bed_code varchar(45) COMMENT '床代码',
  MODIFY COLUMN bed_status_dr int(11) COMMENT '床位状态 (ALL NULL)',
  MODIFY COLUMN bed_bedtype_dr int(11) COMMENT '床类型',
  MODIFY COLUMN bed_rcflag varchar(9) COMMENT 'Archived Flag',
  MODIFY COLUMN bed_isolated varchar(9) COMMENT 'Isolated Flag (ALL NULL)',
  MODIFY COLUMN bed_billflag1 varchar(9) COMMENT 'BillFlag1 (ALL NULL)',
  MODIFY COLUMN bed_billflag2 varchar(9) COMMENT 'BillFlag2 (ALL NULL)',
  MODIFY COLUMN bed_billflag3 varchar(9) COMMENT 'BillFlag3 (ALL NULL)',
  MODIFY COLUMN bed_extno varchar(90) COMMENT 'Extension No (ALL NULL)',
  MODIFY COLUMN bed_snap varchar(9) COMMENT 'SNAP (ALL NULL)',
  MODIFY COLUMN bed_datefrom date COMMENT '开始日期',
  MODIFY COLUMN bed_dateto date COMMENT '截止日期';

-- ods_his_pac_bedtype
ALTER TABLE ods_his_pac_bedtype
  MODIFY COLUMN bedtp_code varchar(300) COMMENT '代码',
  MODIFY COLUMN bedtp_desc varchar(660) COMMENT '描述',
  MODIFY COLUMN bedtp_rcflag varchar(9) COMMENT '存档标志',
  MODIFY COLUMN bedtp_bedtypecode_dr varchar(762) COMMENT '医嘱项目',
  MODIFY COLUMN bedtp_icuflag varchar(9) COMMENT 'ICU床',
  MODIFY COLUMN bedtp_datefrom date COMMENT '生效日期';

-- ods_his_pac_episodesubtype
ALTER TABLE ods_his_pac_episodesubtype
  MODIFY COLUMN subt_code varchar(90) COMMENT '代码',
  MODIFY COLUMN subt_daysurgery varchar(18) COMMENT '描述',
  MODIFY COLUMN subt_datefrom date COMMENT '生效日期';

-- ods_his_pac_room
ALTER TABLE ods_his_pac_room
  MODIFY COLUMN room_code varchar(300) COMMENT '代码',
  MODIFY COLUMN room_desc varchar(660) COMMENT '描述',
  MODIFY COLUMN room_roomtype_dr int(11) COMMENT '房间类型',
  MODIFY COLUMN room_differentsexpatients varchar(45) COMMENT '不同性别的病人在同一房间',
  MODIFY COLUMN room_query varchar(90) COMMENT 'Query (Almost Null)',
  MODIFY COLUMN room_noofrows varchar(90) COMMENT '等待区显示人数 (Almost Null)',
  MODIFY COLUMN room_datefrom date COMMENT '生效日期',
  MODIFY COLUMN room_dateto date COMMENT '截止日期 (Almost Null)';

-- ods_his_pac_roomtype
ALTER TABLE ods_his_pac_roomtype
  MODIFY COLUMN roomt_code varchar(300) COMMENT '代码',
  MODIFY COLUMN roomt_desc varchar(660) COMMENT '描述',
  MODIFY COLUMN roomt_arcim_dr varchar(762) COMMENT '医嘱项 (ALL NULL)',
  MODIFY COLUMN roomt_datefrom date COMMENT '生效日期';

-- ods_his_pac_ward
ALTER TABLE ods_his_pac_ward
  MODIFY COLUMN ward_active varchar(9) COMMENT '激活';

-- ods_his_phc_dispensingtime
ALTER TABLE ods_his_phc_dispensingtime
  MODIFY COLUMN phcdt_phcfr_parref int(11) COMMENT 'Parent Reference',
  MODIFY COLUMN phcdt_rowid varchar(762) COMMENT 'RowID',
  MODIFY COLUMN phcdt_time datetime COMMENT '分发时间';

-- ods_his_phc_duration
ALTER TABLE ods_his_phc_duration
  MODIFY COLUMN phcdu_code varchar(45) COMMENT '代码',
  MODIFY COLUMN phcdu_desc1 varchar(660) COMMENT 'Local Language',
  MODIFY COLUMN phcdu_desc2 varchar(660) COMMENT 'Foreign Language';

-- ods_his_phc_freq
ALTER TABLE ods_his_phc_freq
  MODIFY COLUMN phcfr_code varchar(45) COMMENT '代码',
  MODIFY COLUMN phcfr_desc1 varchar(660) COMMENT '本地语言描述',
  MODIFY COLUMN phcfr_desc2 varchar(660) COMMENT '外语描述';

-- ods_his_phc_generic
ALTER TABLE ods_his_phc_generic
  MODIFY COLUMN phcge_datefrom date COMMENT '生效日期',
  MODIFY COLUMN phcge_dateto date COMMENT '截止日期 (Almost Null)';

-- ods_his_rb_resource
ALTER TABLE ods_his_rb_resource
  MODIFY COLUMN res_ctloc_dr int(11) COMMENT '科室',
  MODIFY COLUMN res_ctpcp_dr varchar(2295) COMMENT '医护人员',
  MODIFY COLUMN res_eq_dr int(11) COMMENT '资源 (ALL NULL)',
  MODIFY COLUMN res_desc varchar(360) COMMENT '描述',
  MODIFY COLUMN res_schedulerequired varchar(27) COMMENT '需要排班',
  MODIFY COLUMN res_mrrequest varchar(27) COMMENT '需要病历',
  MODIFY COLUMN res_operbookingmethod varchar(99) COMMENT '手术预约方法 (ALL NULL)',
  MODIFY COLUMN res_showinoperwb varchar(27) COMMENT '在手术工作站显示 (ALL NULL)',
  MODIFY COLUMN res_opertheatretype_dr int(11) COMMENT '手术室类型 (ALL NULL)',
  MODIFY COLUMN res_active varchar(27) COMMENT '激活 (ALL NULL)',
  MODIFY COLUMN res_dateto date COMMENT '资源截止日期 (ALL NULL)',
  MODIFY COLUMN res_admittingrights varchar(27) COMMENT 'Admitting Rights',
  MODIFY COLUMN res_ignorepubhol varchar(27) COMMENT 'IgnorePubHol (ALL NULL)',
  MODIFY COLUMN res_dateactivefrom date COMMENT '激活开始日期',
  MODIFY COLUMN res_dateactiveto date COMMENT '激活截止日期',
  MODIFY COLUMN res_cpclinicoptions varchar(189) COMMENT 'CP Clinic Options (ALL NULL)';

-- ods_his_rbc_appointmethod
ALTER TABLE ods_his_rbc_appointmethod
  MODIFY COLUMN aptm_code varchar(36) COMMENT '代码',
  MODIFY COLUMN aptm_desc varchar(270) COMMENT '描述',
  MODIFY COLUMN aptm_collectmoney varchar(27) COMMENT 'Collect Money',
  MODIFY COLUMN aptm_datefrom date COMMENT '生效日期';

-- ods_his_rbc_departmentgroup
ALTER TABLE ods_his_rbc_departmentgroup
  MODIFY COLUMN dep_code varchar(300) COMMENT '代码',
  MODIFY COLUMN dep_desc varchar(600) COMMENT '描述',
  MODIFY COLUMN dep_datefrom date COMMENT '生效日期',
  MODIFY COLUMN dep_dateto date COMMENT '截止日期 (ALL NULL)';

-- ods_his_rbc_reasonnotavail
ALTER TABLE ods_his_rbc_reasonnotavail
  MODIFY COLUMN rnav_code varchar(2295) COMMENT '代码',
  MODIFY COLUMN rnav_desc varchar(2295) COMMENT '描述',
  MODIFY COLUMN rnav_type varchar(90) COMMENT 'Type (ALL NULL)',
  MODIFY COLUMN rnav_datefrom date COMMENT '截止日期';

-- ods_his_rbc_sessiontype
ALTER TABLE ods_his_rbc_sessiontype
  MODIFY COLUMN sess_code varchar(2295) COMMENT '代码',
  MODIFY COLUMN sess_desc varchar(2295) COMMENT '描述',
  MODIFY COLUMN sess_enablebydefault varchar(27) COMMENT '默认允许',
  MODIFY COLUMN sess_datefrom date COMMENT '生效日期',
  MODIFY COLUMN sess_dateto date COMMENT '截止日期';

-- ods_his_ss_group
ALTER TABLE ods_his_ss_group
  MODIFY COLUMN ssgrp_desc varchar(270) COMMENT '描述',
  MODIFY COLUMN ssgrp_firstmenutype varchar(54) COMMENT 'First Menu Type (Almost Null)';

-- ===== 以下为增量补充：官方文档未注释但空值占比高的字段（纯尾注） =====

-- ods_his_arc_billgrp（纯尾注补充）
ALTER TABLE ods_his_arc_billgrp
  MODIFY COLUMN arcbg_timedependent varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcbg_materialsamedate varchar(51) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcbg_materialdiffdate varchar(48) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcbg_servicesamedate varchar(39) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcbg_servicediffdate varchar(24) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcbg_displayzeroitems varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcbg_occurencerule varchar(42) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcbg_considerorderset varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcbg_qtytoday varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcbg_maxordernoingrpwarn decimal(18, 4) COMMENT '(ALL NULL)';

-- ods_his_arc_billsub（纯尾注补充）
ALTER TABLE ods_his_arc_billsub
  MODIFY COLUMN arcsg_revorder decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcsg_displayzeroitems varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcsg_materialdiffdate varchar(48) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcsg_materialsamedate varchar(51) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcsg_servicediffdate varchar(24) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcsg_servicesamedate varchar(39) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcsg_occurencerule varchar(42) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcsg_considerorderset varchar(9) COMMENT '(ALL NULL)';

-- ods_his_arc_itemcat（纯尾注补充）
ALTER TABLE ods_his_arc_itemcat
  MODIFY COLUMN arcic_execflag varchar(33) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_dosetype varchar(15) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_dicomresult varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_allowtoenteroneresultonly varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_overrideprice varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_useodbcforword varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_hl7resulttype varchar(42) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_billingtype varchar(51) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_questionnaire_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_onlyshowverres varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_laboratorycodes varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_recievespecimens varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_countertypedr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_secsignforadm varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_warningnonverresult varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_userdefwindow_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_prescrexpdays decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_prescrrepeatdays decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_ivexpiry decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcic_phoneorderreviewtime decimal(18, 4) COMMENT '(ALL NULL)';

-- ods_his_arc_ordsets（纯尾注补充）
ALTER TABLE ods_his_arc_ordsets
  MODIFY COLUMN arcos_itemtype_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcos_packageprice decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcos_minutes decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcos_days decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcos_lastupdatedate date COMMENT '(ALL NULL)',
  MODIFY COLUMN arcos_lastupdatetime datetime COMMENT '(ALL NULL)',
  MODIFY COLUMN arcos_lastupdateuserdr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN arcos_notes varchar(150) COMMENT '(Almost Null)',
  MODIFY COLUMN arcos_presctypecode varchar(150) COMMENT '(Almost Null)',
  MODIFY COLUMN arcos_instr_dr int(11) COMMENT '(Almost Null)',
  MODIFY COLUMN arcos_instrlinkdosage_dr int(11) COMMENT '(Almost Null)';

-- ods_his_ct_healthcareprovider（纯尾注补充）
ALTER TABLE ods_his_ct_healthcareprovider
  MODIFY COLUMN hcp_hca_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN hcp_internagreem_dr int(11) COMMENT '(ALL NULL)';

-- ods_his_ct_uom（纯尾注补充）
ALTER TABLE ods_his_ct_uom
  MODIFY COLUMN ctuom_allowdecimalqty varchar(9) COMMENT '(ALL NULL)';

-- ods_his_ct_zip（纯尾注补充）
ALTER TABLE ods_his_ct_zip
  MODIFY COLUMN CTZIP_HCA_DR int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN CTZIP_Complement varchar(765) COMMENT '(ALL NULL)',
  MODIFY COLUMN CTZIP_Type varchar(72) COMMENT '(ALL NULL)',
  MODIFY COLUMN CTZIP_Active varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN CTZIP_LocalAuth_DR int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN CTZIP_Remark string COMMENT '(ALL NULL)';

-- ods_his_dhcmrbed（纯尾注补充）
ALTER TABLE ods_his_dhcmrbed
  MODIFY COLUMN mr_doc varchar(2295) COMMENT '(ALL NULL)';

-- ods_his_inc_itm（纯尾注补充）
ALTER TABLE ods_his_inc_itm
  MODIFY COLUMN inci_incpo_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_inctg_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_ctvat_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_ctloc_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_minqty decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_maxqty decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_reordlevel decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_reordqty decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_dirtyqty decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_financecategory varchar(660) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_stercat_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_stockqtylastyear decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_stockamtlastyear decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_finalvendor_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_stocklocations varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_wardstock varchar(99) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_barcode varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_account_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_reportingdays varchar(660) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_account1_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_prefvendor_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_packinstr_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN inci_lightsens_dr int(11) COMMENT '(ALL NULL)';

-- ods_his_inc_stkbin（纯尾注补充）
ALTER TABLE ods_his_inc_stkbin
  MODIFY COLUMN INCSB_HeadUser int(11) COMMENT '(ALL NULL)';

-- ods_his_mrc_observationitem（纯尾注补充）
ALTER TABLE ods_his_mrc_observationitem
  MODIFY COLUMN ITM_HighRange varchar(270) COMMENT '(ALL NULL)',
  MODIFY COLUMN ITM_LowRange varchar(270) COMMENT '(ALL NULL)',
  MODIFY COLUMN ITM_AlertValueList varchar(270) COMMENT '(ALL NULL)',
  MODIFY COLUMN ITM_DecimalPlaces double COMMENT '(ALL NULL)';

-- ods_his_oec_priority（纯尾注补充）
ALTER TABLE ods_his_oec_priority
  MODIFY COLUMN oecpr_color varchar(90) COMMENT '(ALL NULL)';

-- ods_his_orc_operation（纯尾注补充）
ALTER TABLE ods_his_orc_operation
  MODIFY COLUMN oper_defaultestimtime varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_agefrom varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_ageto varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_sex_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_lengthofstay varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_daysadvance decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_externalcause varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_unacceptablepdx varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_nationalcode varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_mechventilcode varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_icd10map varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_icd9map varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_agechecktype_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_agefrom1 varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_ageto1 varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_age2checktype_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_age2from varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_sexchecktype_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_areacoderestraints_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_daggerasteredit_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_addcodreq_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_codpractices_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_age2to varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_blocknumber varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_longdescription varchar(765) COMMENT '(ALL NULL)',
  MODIFY COLUMN oper_procdatemandatory varchar(9) COMMENT '(ALL NULL)';

-- ods_his_pac_admreason（纯尾注补充）
ALTER TABLE ods_his_pac_admreason
  MODIFY COLUMN rea_agefrom double COMMENT '(ALL NULL)',
  MODIFY COLUMN rea_ageto double COMMENT '(ALL NULL)',
  MODIFY COLUMN rea_inpatadm_dr varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN rea_qualifstatus varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN rea_caretype varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN rea_epissubtype varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN rea_agetype varchar(15) COMMENT '(ALL NULL)',
  MODIFY COLUMN rea_age1from double COMMENT '(ALL NULL)',
  MODIFY COLUMN rea_age1to double COMMENT '(ALL NULL)',
  MODIFY COLUMN rea_age1type varchar(15) COMMENT '(ALL NULL)',
  MODIFY COLUMN rea_ipinvprtflag varchar(150) COMMENT '(ALL NULL)';

-- ods_his_pac_bed（纯尾注补充）
ALTER TABLE ods_his_pac_bed
  MODIFY COLUMN bed_isolateddatefrom date COMMENT '(ALL NULL)',
  MODIFY COLUMN bed_isolatedtimefrom datetime COMMENT '(ALL NULL)',
  MODIFY COLUMN bed_isolateddateto date COMMENT '(ALL NULL)',
  MODIFY COLUMN bed_isolatedtimeto datetime COMMENT '(ALL NULL)',
  MODIFY COLUMN bed_sortingorder decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN bed_sex varchar(60) COMMENT '(ALL NULL)';

-- ods_his_pac_bedtype（纯尾注补充）
ALTER TABLE ods_his_pac_bedtype
  MODIFY COLUMN bedtp_daysurgeryflag varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN bedtp_iconname varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN bedtp_dateto date COMMENT '(ALL NULL)';

-- ods_his_pac_episodesubtype（纯尾注补充）
ALTER TABLE ods_his_pac_episodesubtype
  MODIFY COLUMN SUBT_WaitTime decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN SUBT_NationCode varchar(180) COMMENT '(ALL NULL)',
  MODIFY COLUMN SUBT_DateTo date COMMENT '(ALL NULL)';

-- ods_his_pac_room（纯尾注补充）
ALTER TABLE ods_his_pac_room
  MODIFY COLUMN room_incompletes varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN room_orderbypriority varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN room_floor_dr varchar(150) COMMENT '(Almost Null)';

-- ods_his_pac_roomtype（纯尾注补充）
ALTER TABLE ods_his_pac_roomtype
  MODIFY COLUMN roomt_accommodationcode_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN roomt_dateto date COMMENT '(ALL NULL)';

-- ods_his_pac_ward（纯尾注补充）
ALTER TABLE ods_his_pac_ward
  MODIFY COLUMN ward_roomdr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ward_inactivetimefrom datetime COMMENT '(ALL NULL)',
  MODIFY COLUMN ward_inactivetimeto datetime COMMENT '(ALL NULL)';

-- ods_his_phc_duration（纯尾注补充）
ALTER TABLE ods_his_phc_duration
  MODIFY COLUMN PHCDU_DateTo date COMMENT '(ALL NULL)';

-- ods_his_phc_generic（纯尾注补充）
ALTER TABLE ods_his_phc_generic
  MODIFY COLUMN phcge_type varchar(6) COMMENT '(ALL NULL)',
  MODIFY COLUMN phcge_phccl_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN phcge_daysaftermedsinteractive decimal(18, 4) COMMENT '(ALL NULL)';

-- ods_his_rb_resource（纯尾注补充）
ALTER TABLE ods_his_rb_resource
  MODIFY COLUMN res_lastschededate date COMMENT '(ALL NULL)',
  MODIFY COLUMN res_lastschedsdate date COMMENT '(ALL NULL)',
  MODIFY COLUMN res_scheduleforthishospital varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN res_refhosp_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN res_room_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN res_allocatedschedule varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN res_datehold date COMMENT '(ALL NULL)',
  MODIFY COLUMN res_daysotclosed decimal(10, 0) COMMENT '(ALL NULL)',
  MODIFY COLUMN res_cplocationno varchar(2295) COMMENT '(ALL NULL)';

-- ods_his_rbc_appointmethod（纯尾注补充）
ALTER TABLE ods_his_rbc_appointmethod
  MODIFY COLUMN aptm_dateto date COMMENT '(ALL NULL)';

-- ods_his_rbc_departmentgroup（纯尾注补充）
ALTER TABLE ods_his_rbc_departmentgroup
  MODIFY COLUMN dep_depgrhead varchar(765) COMMENT '(ALL NULL)';

-- ods_his_rbc_sessiontype（纯尾注补充）
ALTER TABLE ods_his_rbc_sessiontype
  MODIFY COLUMN sess_sessiontype_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN sess_numberofdays decimal(10, 0) COMMENT '(ALL NULL)',
  MODIFY COLUMN sess_releasedays decimal(10, 0) COMMENT '(ALL NULL)',
  MODIFY COLUMN sess_convertperiod decimal(10, 0) COMMENT '(ALL NULL)',
  MODIFY COLUMN sess_genfrequency decimal(10, 0) COMMENT '(ALL NULL)',
  MODIFY COLUMN sess_genperiod varchar(45) COMMENT '(ALL NULL)';

-- ods_his_ss_group（纯尾注补充）
ALTER TABLE ods_his_ss_group
  MODIFY COLUMN ssgrp_firstmenu decimal(11, 0) COMMENT '(Almost Null)',
  MODIFY COLUMN ssgrp_outpatloclist_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_inpatloclist_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_emergencyloclist_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_healthpromloclist_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_waitliststatus_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_wardviewloclist_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_wardplaceloclist_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_restrictmodifdischarge varchar(189) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_inactivitytimeout varchar(270) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_passworddaystoexpire decimal(11, 0) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_radloclist int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_temppatloclist int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_securitylevel int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_updateorderdetails varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_waitlistloclist_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_dfloclist_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_displayservicedetails varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_ringwardflag varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_warnfutureappt varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_diarystarttime datetime COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_diaryendtime datetime COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_diaryslotlength decimal(11, 0) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_apptautofind varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_allowdiscordpackedpres varchar(27) COMMENT '(Almost Null)',
  MODIFY COLUMN ssgrp_allocateordertobatch varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_wlstatuslist_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_selectallepisodesemr varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_wardattendloclist_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_clinicalloclistdr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_dischargeloclist int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_mainsurgeonisnotmandot varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_anmethodisntmandot varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_mainanaestisntmandot varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_cumacrossallepisodes varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_cumincluderprefix varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_cumrefrangeposition varchar(144) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_cumnocolumns decimal(11, 0) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_displayqnsonsumscreen varchar(54) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_displayoefromrbafterap varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_wlauditletterdays decimal(11, 0) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_displaypatmanactivecwb varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_maxpoamount decimal(11, 0) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_oploclist_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_norestrictusersamegroupoe varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_nodisplayreasonstadj varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_nodisplayreasonstcons varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_nodisplayreasonstdisp varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_disablefindstadj varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_disablefindstcons varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_disablefindstdisp varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_locmandatorypoinquiry varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_locmandatoryposearch varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_inpattransferlist_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_defaultporeference_dr int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_donotclearpatmanuponupdate varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_oedontskipuponudfreject varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_allowadmitallinpatpreadm varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_cashiercustomprintrcpt varchar(27) COMMENT '(ALL NULL)',
  MODIFY COLUMN ssgrp_allowbookpastguardateop varchar(27) COMMENT '(Almost Null)',
  MODIFY COLUMN ssgrp_allowbookpastguardatewl varchar(27) COMMENT '(Almost Null)',
  MODIFY COLUMN ssgrp_allowedithelp varchar(27) COMMENT '(Almost Null)';