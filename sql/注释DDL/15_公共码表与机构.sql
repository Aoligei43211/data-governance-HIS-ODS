-- ============================================================
-- 公共码表与机构 · 注释 DDL
-- 说明：本文件是该分类下注释 DDL 的归位载体，后续增量按
--       docs/03_SQL编写标准.md 追加到本文件。
-- 包含表（42）：ods_his_ct_healthcareprovider、ods_his_ct_uom、ods_his_ss_group、ods_his_careprovider、ods_his_careprovtype、ods_his_ct_carprvtp、ods_his_ct_city、ods_his_ct_community、ods_his_ct_confac、ods_his_ct_dayofweek、ods_his_ct_localitytype、ods_his_ct_locationlist、ods_his_ct_loclinklocation、ods_his_ct_paymode、ods_his_ct_report、ods_his_ct_socialstatus、ods_his_ct_title、ods_his_ct_zip、ods_his_dhcst_ctloc、ods_his_dhcst_locrelation、ods_his_ss_userotherlogonloc、ods_his_sys_user、ods_his_codecfgversion、ods_his_dhcwccodecfgholiday、ods_his_ct_cityarea、ods_his_ct_country、ods_his_ct_marital、ods_his_ct_nation、ods_his_ct_occupation、ods_his_ct_province、ods_his_ct_region、ods_his_ct_relation、ods_his_ct_sex、ods_his_ss_user、ods_his_ss_user、ods_his_ct_careprov、ods_his_ct_education、ods_his_ct_hospital、ods_his_ct_loc、ods_his_ct_marital、ods_his_ct_occupation、ods_his_ct_sex
-- 列注释语句：728 条
-- 归并来源：data/sheets/公共码表与机构.csv（2026-12-02 人工审定回填全量重建）；已做工作表注释建议.xlsx 并入（2026-12-02，缺口表补全）
-- ============================================================

-- ---------- ods_his_ct_healthcareprovider ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_ct_healthcareprovider
  MODIFY COLUMN hcp_code varchar(135) NULL COMMENT '编码',
  MODIFY COLUMN hcp_desc varchar(1980) NULL COMMENT '名称',
  MODIFY COLUMN hcp_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN hcp_region_dr int(11) NULL COMMENT '区域指针（全1）',
  MODIFY COLUMN hcp_hca_dr int(11) NULL COMMENT '健康监护区域 (ALL NULL)指针',
  MODIFY COLUMN hcp_internagreem_dr int(11) NULL COMMENT '内部协议 (ALL NULL)指针';

-- ---------- ods_his_ct_uom ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_ct_uom
  MODIFY COLUMN ctuom_code varchar(300) NULL COMMENT '代码',
  MODIFY COLUMN ctuom_desc varchar(660) NULL COMMENT '描述',
  MODIFY COLUMN ctuom_foreigndesc varchar(90) NULL COMMENT '国外的名称',
  MODIFY COLUMN ctuom_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN ctuom_allowdecimalqty varchar(9) NULL COMMENT '允许小数数量 (ALL NULL)';

-- ---------- ods_his_ss_group ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 151 条
ALTER TABLE ods_his_ss_group
  MODIFY COLUMN ssgrp_desc varchar(270) NULL COMMENT '描述',
  MODIFY COLUMN ssgrp_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN ssgrp_firstmenu decimal(11, 0) NULL COMMENT '默认首菜单（全179） (Almost NULL)',
  MODIFY COLUMN ssgrp_firstmenutype varchar(54) NULL COMMENT '首菜单类型（全P） (Almost NULL)',
  MODIFY COLUMN ssgrp_allowedaddordersreview varchar(27) NULL COMMENT '允许新增医嘱审核（全N）',
  MODIFY COLUMN ssgrp_retainordercategory varchar(27) NULL COMMENT '保留医嘱类别（全N）',
  MODIFY COLUMN ssgrp_minimizeoeupdate varchar(27) NULL COMMENT '最小化医嘱更新（全N）',
  MODIFY COLUMN ssgrp_price varchar(27) NULL COMMENT '价格权限（全N）',
  MODIFY COLUMN ssgrp_displaydiagnosis varchar(27) NULL COMMENT '显示诊断（全N）',
  MODIFY COLUMN ssgrp_allowdeleteepisode varchar(27) NULL COMMENT '允许删除就诊（全N）',
  MODIFY COLUMN ssgrp_showpatientsearch varchar(27) NULL COMMENT '显示患者检索（全N）',
  MODIFY COLUMN ssgrp_allowbookoutsiderange varchar(27) NULL COMMENT '允许范围外预约（全N）',
  MODIFY COLUMN ssgrp_allowedtobookor varchar(27) NULL COMMENT '允许预约手术室（全N）',
  MODIFY COLUMN ssgrp_allowtochangefamilydoctor varchar(27) NULL COMMENT '允许变更家庭医生（全N）',
  MODIFY COLUMN ssgrp_changedataafterdischarge varchar(27) NULL COMMENT '出院后允许修改数据（全N）',
  MODIFY COLUMN ssgrp_allowaddstockitem varchar(27) NULL COMMENT '允许新增库存项目（全N）',
  MODIFY COLUMN ssgrp_allowtoadditemtolocportfolio varchar(27) NULL COMMENT '允许向地点项目集添加项目（全N）',
  MODIFY COLUMN ssgrp_allowtoadditemtovendportfolio varchar(27) NULL COMMENT '允许向供应商项目集添加项目（全N）',
  MODIFY COLUMN ssgrp_allowtoexecuteorderoutsideshift varchar(27) NULL COMMENT '允许班次外执行医嘱（全N）',
  MODIFY COLUMN ssgrp_showalllocations varchar(27) NULL COMMENT '显示全部地点（全N）',
  MODIFY COLUMN ssgrp_ordersprevepisode varchar(27) NULL COMMENT '医嘱跨就诊保留（全N）',
  MODIFY COLUMN ssgrp_allowissuearchivemr varchar(27) NULL COMMENT '允许发放归档病历（全N）',
  MODIFY COLUMN ssgrp_showpreadmafterappoint varchar(27) NULL COMMENT '预约后显示预入院（全N）',
  MODIFY COLUMN ssgrp_showallpatientsinnwb varchar(27) NULL COMMENT '显示工作台全部患者（全N）',
  MODIFY COLUMN ssgrp_warnorbookingmoveres varchar(27) NULL COMMENT '预约资源变动预警（全N）',
  MODIFY COLUMN ssgrp_nallorbookpast varchar(27) NULL COMMENT '禁止预约过去日期（全N）',
  MODIFY COLUMN ssgrp_nallorbooknosess varchar(27) NULL COMMENT '禁止无场次预约（全N）',
  MODIFY COLUMN ssgrp_nallorbookna varchar(27) NULL COMMENT '禁止无可用预约（全N）',
  MODIFY COLUMN ssgrp_allowoverbookrb varchar(27) NULL COMMENT '允许超额预约（全N）',
  MODIFY COLUMN ssgrp_enablesystemct varchar(27) NULL COMMENT '启用系统配置',
  MODIFY COLUMN ssgrp_displaydiagnprocdrg varchar(27) NULL COMMENT '显示诊断操作药品（全N）',
  MODIFY COLUMN ssgrp_allowtochangeagrprice varchar(27) NULL COMMENT '允许变更协议价格（全N）',
  MODIFY COLUMN ssgrp_allowchangedepot varchar(27) NULL COMMENT '允许变更仓库（全N）',
  MODIFY COLUMN ssgrp_defaultdoseequiv varchar(27) NULL COMMENT '默认剂量等效（全N）',
  MODIFY COLUMN ssgrp_checkorderscovered varchar(27) NULL COMMENT '检查医嘱覆盖（全N）',
  MODIFY COLUMN ssgrp_suppresspin varchar(27) NULL COMMENT '屏蔽个人识别号（全N）',
  MODIFY COLUMN ssgrp_movetodefaultbed varchar(27) NULL COMMENT '移至默认床位（全N）',
  MODIFY COLUMN ssgrp_allowoverpayorrestrict varchar(27) NULL COMMENT '允许超额支付限制（全N）',
  MODIFY COLUMN ssgrp_allowundoappt varchar(27) NULL COMMENT '允许撤销预约（全N）',
  MODIFY COLUMN ssgrp_allowdeletediagotherus varchar(27) NULL COMMENT '允许删除他人诊断（全N）',
  MODIFY COLUMN ssgrp_allowdeletebedtransactions varchar(27) NULL COMMENT '允许删除床位事务（全N）',
  MODIFY COLUMN ssgrp_alloweditpricegr varchar(27) NULL COMMENT '允许编辑价格组（全N）',
  MODIFY COLUMN ssgrp_consreasonmandatory varchar(27) NULL COMMENT '消耗原因必填（全N）',
  MODIFY COLUMN ssgrp_allowweblayoutmanager varchar(27) NULL COMMENT '允许网页布局管理（全N）',
  MODIFY COLUMN ssgrp_allowwebcolumnmanager varchar(27) NULL COMMENT '允许网页列管理（全N）',
  MODIFY COLUMN ssgrp_discontinueexecorders varchar(27) NULL COMMENT '终止执行医嘱（全N）',
  MODIFY COLUMN ssgrp_joboe varchar(27) NULL COMMENT '医嘱作业（全N）',
  MODIFY COLUMN ssgrp_allowtochangeoestatus varchar(27) NULL COMMENT '允许变更医嘱状态（全N）',
  MODIFY COLUMN ssgrp_allowosfedit24hrs varchar(27) NULL COMMENT '允许24小时内编辑（全N）',
  MODIFY COLUMN ssgrp_automeddischarge varchar(27) NULL COMMENT '自动用药出院（全N）',
  MODIFY COLUMN ssgrp_chkfutureappts varchar(27) NULL COMMENT '检查未来预约（全N）',
  MODIFY COLUMN ssgrp_notbookoutsess varchar(27) NULL COMMENT '禁止场次外预约（全N）',
  MODIFY COLUMN ssgrp_notexcloadleveloverrides varchar(27) NULL COMMENT '不排除负荷级别覆盖（全N）',
  MODIFY COLUMN ssgrp_allowviewvippatients varchar(27) NULL COMMENT '允许查看VIP患者（全N）',
  MODIFY COLUMN ssgrp_allowsendmsgall varchar(27) NULL COMMENT '允许发送全部消息',
  MODIFY COLUMN ssgrp_allowediteplogloc varchar(27) NULL COMMENT '允许地点项目记录（全N）',
  MODIFY COLUMN ssgrp_allowdiscordpackedpres varchar(27) NULL COMMENT '允许不一致打包处方（全N） (Almost NULL)',
  MODIFY COLUMN ssgrp_allowedseesensitres varchar(27) NULL COMMENT '允许查看敏感结果（全N）',
  MODIFY COLUMN ssgrp_disableaddall varchar(27) NULL COMMENT '禁止全部新增（全N）',
  MODIFY COLUMN ssgrp_apptpast varchar(27) NULL COMMENT '预约过去日期（全N）',
  MODIFY COLUMN ssgrp_restrictsearchemr varchar(27) NULL COMMENT '限制病历检索（全N）',
  MODIFY COLUMN ssgrp_restrictapptradorders varchar(27) NULL COMMENT '限制预约交易医嘱（全N）',
  MODIFY COLUMN ssgrp_restrictmrtypecurrhosp varchar(27) NULL COMMENT '限制本院病历类型（全N）',
  MODIFY COLUMN ssgrp_allowactivatevolume varchar(27) NULL COMMENT '允许激活卷（全N）',
  MODIFY COLUMN ssgrp_allowedseesensitord varchar(27) NULL COMMENT '允许查看敏感医嘱（全N）',
  MODIFY COLUMN ssgrp_allownewmrtypespat varchar(27) NULL COMMENT '允许新病历类型患者（全N）',
  MODIFY COLUMN ssgrp_restrictlocforgrhospitals varchar(27) NULL COMMENT '限制集团医院地点（全N）',
  MODIFY COLUMN ssgrp_cumallowedseegraphlink varchar(27) NULL COMMENT '累计允许查看图表链接（全N）',
  MODIFY COLUMN ssgrp_allowoverbookonslotzero varchar(27) NULL COMMENT '允许零时段超额预约（全N）',
  MODIFY COLUMN ssgrp_showallergy_dss_qa varchar(27) NULL COMMENT '显示过敏问答（全N）',
  MODIFY COLUMN ssgrp_displayqnsonalertscreen varchar(27) NULL COMMENT '预警屏显示问题（全N）',
  MODIFY COLUMN ssgrp_ignoreorderrestrictions varchar(27) NULL COMMENT '忽略医嘱限制（全N）',
  MODIFY COLUMN ssgrp_onlyoutpatunitsformyhospital varchar(27) NULL COMMENT '仅显示本院门诊单元（全N）',
  MODIFY COLUMN ssgrp_onlyinpatunitsformyhospital varchar(27) NULL COMMENT '仅显示本院住院单元（全N）',
  MODIFY COLUMN ssgrp_showonlyipunitsforwl varchar(27) NULL COMMENT '仅显示住院候诊单元（全N）',
  MODIFY COLUMN ssgrp_allowedseesensitantib varchar(27) NULL COMMENT '允许查看敏感抗菌药（全N）',
  MODIFY COLUMN ssgrp_nalladdpastappt varchar(27) NULL COMMENT '禁止新增过去预约（全N）',
  MODIFY COLUMN ssgrp_allowdiscpaidorder varchar(27) NULL COMMENT '允许丢弃已支付医嘱（全N）',
  MODIFY COLUMN ssgrp_restrictwardstodepartment varchar(27) NULL COMMENT '限制病区到科室（全N）',
  MODIFY COLUMN ssgrp_allowmultipleservadhoc varchar(27) NULL COMMENT '允许多项临时服务（全N）',
  MODIFY COLUMN ssgrp_alloweditwlstatustreated varchar(27) NULL COMMENT '允许编辑已处理候诊状态（全N）',
  MODIFY COLUMN ssgrp_checkapproved varchar(27) NULL COMMENT '检查已批准（全N）',
  MODIFY COLUMN ssgrp_onepoforeveryvendor varchar(27) NULL COMMENT '每个供应商一个采购单（全N）',
  MODIFY COLUMN ssgrp_userporeferencenotmandatory varchar(27) NULL COMMENT '用户采购参考非必填（全N）',
  MODIFY COLUMN ssgrp_closepatlist1patreturned varchar(27) NULL COMMENT '患者返回关闭患者列表（全N）',
  MODIFY COLUMN ssgrp_donotupdatedoctorwithlinkedcp varchar(27) NULL COMMENT '不更新关联医生（全N）',
  MODIFY COLUMN ssgrp_dontbookoutsideotschedule varchar(27) NULL COMMENT '禁止排程外预约（全N）',
  MODIFY COLUMN ssgrp_roundingonpayment varchar(27) NULL COMMENT '支付取整（全N）',
  MODIFY COLUMN ssgrp_roundingautomatic varchar(27) NULL COMMENT '自动取整（全N）',
  MODIFY COLUMN ssgrp_showmic varchar(27) NULL COMMENT '显示麦克风（全N）',
  MODIFY COLUMN ssgrp_floorplandisplayonly varchar(27) NULL COMMENT '仅显示楼层计划（全N）',
  MODIFY COLUMN ssgrp_allowbookpastguardateop varchar(27) NULL COMMENT '允许过去日期手术预约（全N） (Almost NULL)',
  MODIFY COLUMN ssgrp_allowbookpastguardatewl varchar(27) NULL COMMENT '允许过去日期候诊预约（全N） (Almost NULL)',
  MODIFY COLUMN ssgrp_allowedithelp varchar(27) NULL COMMENT '允许编辑帮助（全Y） (Almost NULL)',
  MODIFY COLUMN ssgrp_outpatloclist_dr int(11) NULL COMMENT '门诊地点列表 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_inpatloclist_dr int(11) NULL COMMENT '住院地点列表 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_emergencyloclist_dr int(11) NULL COMMENT '急诊地点列表 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_healthpromloclist_dr int(11) NULL COMMENT '健康宣教地点列表 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_waitliststatus_dr int(11) NULL COMMENT '候诊名单状态 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_wardviewloclist_dr int(11) NULL COMMENT '病区查看地点列表 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_wardplaceloclist_dr int(11) NULL COMMENT '病区安置地点列表 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_restrictmodifdischarge varchar(189) NULL COMMENT '限制出院修改 (ALL NULL)',
  MODIFY COLUMN ssgrp_inactivitytimeout varchar(270) NULL COMMENT '不活动超时时间 (ALL NULL)',
  MODIFY COLUMN ssgrp_passworddaystoexpire decimal(11, 0) NULL COMMENT '密码过期天数 (ALL NULL)',
  MODIFY COLUMN ssgrp_radloclist int(11) NULL COMMENT '放射地点列表 (ALL NULL)',
  MODIFY COLUMN ssgrp_temppatloclist int(11) NULL COMMENT '临时患者地点列表 (ALL NULL)',
  MODIFY COLUMN ssgrp_securitylevel int(11) NULL COMMENT '安全级别 (ALL NULL)',
  MODIFY COLUMN ssgrp_updateorderdetails varchar(27) NULL COMMENT '更新医嘱明细 (ALL NULL)',
  MODIFY COLUMN ssgrp_waitlistloclist_dr int(11) NULL COMMENT '候诊地点列表 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_dfloclist_dr int(11) NULL COMMENT '默认地点列表 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_displayservicedetails varchar(27) NULL COMMENT '显示服务明细 (ALL NULL)',
  MODIFY COLUMN ssgrp_ringwardflag varchar(27) NULL COMMENT '病区响铃标志 (ALL NULL)',
  MODIFY COLUMN ssgrp_warnfutureappt varchar(27) NULL COMMENT '未来预约预警 (ALL NULL)',
  MODIFY COLUMN ssgrp_diarystarttime datetime NULL COMMENT '日志开始时间 (ALL NULL)',
  MODIFY COLUMN ssgrp_diaryendtime datetime NULL COMMENT '日志结束时间 (ALL NULL)',
  MODIFY COLUMN ssgrp_diaryslotlength decimal(11, 0) NULL COMMENT '日志时段长度 (ALL NULL)',
  MODIFY COLUMN ssgrp_apptautofind varchar(27) NULL COMMENT '预约自动查找 (ALL NULL)',
  MODIFY COLUMN ssgrp_allocateordertobatch varchar(27) NULL COMMENT '分配医嘱到批次 (ALL NULL)',
  MODIFY COLUMN ssgrp_wlstatuslist_dr int(11) NULL COMMENT '候诊状态列表 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_selectallepisodesemr varchar(27) NULL COMMENT '选择全部就诊病历 (ALL NULL)',
  MODIFY COLUMN ssgrp_wardattendloclist_dr int(11) NULL COMMENT '病区出勤地点列表 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_clinicalloclistdr int(11) NULL COMMENT '门诊地点列表 (ALL NULL)',
  MODIFY COLUMN ssgrp_dischargeloclist int(11) NULL COMMENT '出院地点列表 (ALL NULL)',
  MODIFY COLUMN ssgrp_mainsurgeonisnotmandot varchar(27) NULL COMMENT '主刀医生非必填 (ALL NULL)',
  MODIFY COLUMN ssgrp_anmethodisntmandot varchar(27) NULL COMMENT '麻醉方式非必填 (ALL NULL)',
  MODIFY COLUMN ssgrp_mainanaestisntmandot varchar(27) NULL COMMENT '主麻醉非必填 (ALL NULL)',
  MODIFY COLUMN ssgrp_cumacrossallepisodes varchar(27) NULL COMMENT '跨就诊累计 (ALL NULL)',
  MODIFY COLUMN ssgrp_cumincluderprefix varchar(27) NULL COMMENT '累计含前缀 (ALL NULL)',
  MODIFY COLUMN ssgrp_cumrefrangeposition varchar(144) NULL COMMENT '累计参考范围位置 (ALL NULL)',
  MODIFY COLUMN ssgrp_cumnocolumns decimal(11, 0) NULL COMMENT '累计列数 (ALL NULL)',
  MODIFY COLUMN ssgrp_displayqnsonsumscreen varchar(54) NULL COMMENT '汇总屏显示问题 (ALL NULL)',
  MODIFY COLUMN ssgrp_displayoefromrbafterap varchar(27) NULL COMMENT '预约后显示医嘱 (ALL NULL)',
  MODIFY COLUMN ssgrp_wlauditletterdays decimal(11, 0) NULL COMMENT '候诊审核函天数 (ALL NULL)',
  MODIFY COLUMN ssgrp_displaypatmanactivecwb varchar(27) NULL COMMENT '显示工作台活动患者 (ALL NULL)',
  MODIFY COLUMN ssgrp_maxpoamount decimal(11, 0) NULL COMMENT '最大采购金额 (ALL NULL)',
  MODIFY COLUMN ssgrp_oploclist_dr int(11) NULL COMMENT '手术地点列表 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_norestrictusersamegroupoe varchar(27) NULL COMMENT '不限制同组用户医嘱 (ALL NULL)',
  MODIFY COLUMN ssgrp_nodisplayreasonstadj varchar(27) NULL COMMENT '不显示调价原因 (ALL NULL)',
  MODIFY COLUMN ssgrp_nodisplayreasonstcons varchar(27) NULL COMMENT '不显示消耗原因 (ALL NULL)',
  MODIFY COLUMN ssgrp_nodisplayreasonstdisp varchar(27) NULL COMMENT '不显示发放原因 (ALL NULL)',
  MODIFY COLUMN ssgrp_disablefindstadj varchar(27) NULL COMMENT '停用查找调价 (ALL NULL)',
  MODIFY COLUMN ssgrp_disablefindstcons varchar(27) NULL COMMENT '停用查找消耗 (ALL NULL)',
  MODIFY COLUMN ssgrp_disablefindstdisp varchar(27) NULL COMMENT '停用查找发放 (ALL NULL)',
  MODIFY COLUMN ssgrp_locmandatorypoinquiry varchar(27) NULL COMMENT '地点采购询价必填 (ALL NULL)',
  MODIFY COLUMN ssgrp_locmandatoryposearch varchar(27) NULL COMMENT '地点采购检索必填 (ALL NULL)',
  MODIFY COLUMN ssgrp_inpattransferlist_dr int(11) NULL COMMENT '住院转移列表 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_defaultporeference_dr int(11) NULL COMMENT '默认采购参考 (ALL NULL)指针',
  MODIFY COLUMN ssgrp_donotclearpatmanuponupdate varchar(27) NULL COMMENT '更新时不清空患者管理 (ALL NULL)',
  MODIFY COLUMN ssgrp_oedontskipuponudfreject varchar(27) NULL COMMENT '拒绝时不跳过医嘱 (ALL NULL)',
  MODIFY COLUMN ssgrp_allowadmitallinpatpreadm varchar(27) NULL COMMENT '允许全部预入院收治 (ALL NULL)',
  MODIFY COLUMN ssgrp_cashiercustomprintrcpt varchar(27) NULL COMMENT '收银自定义打印收据 (ALL NULL)';

-- ---------- ods_his_careprovider ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 17 条
ALTER TABLE ods_his_careprovider
  MODIFY COLUMN RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN FullName varchar(300) NULL COMMENT '医护人员姓名',
  MODIFY COLUMN Alias varchar(1200) NULL COMMENT '别名',
  MODIFY COLUMN CareProvType int(11) NULL COMMENT '医护人员类型',
  MODIFY COLUMN ActiveDate date NULL COMMENT '生效日期',
  MODIFY COLUMN ExpireDate date NULL COMMENT '失效日期',
  MODIFY COLUMN ExternalID varchar(300) NULL COMMENT '外部ID',
  MODIFY COLUMN Active varchar(300) NULL COMMENT '启用标志',
  MODIFY COLUMN Surgeon varchar(300) NULL COMMENT '外科医生标志',
  MODIFY COLUMN Anaesthetist varchar(300) NULL COMMENT '麻醉医生标志',
  MODIFY COLUMN Code varchar(300) NULL COMMENT '人员代码',
  MODIFY COLUMN Description varchar(300) NULL COMMENT '人员描述',
  MODIFY COLUMN Gender varchar(300) NULL COMMENT '性别 (ALL NULL)',
  MODIFY COLUMN DOB date NULL COMMENT '出生日期 (ALL NULL)',
  MODIFY COLUMN PhoneNo varchar(300) NULL COMMENT '电话 (ALL NULL)',
  MODIFY COLUMN MobileNo varchar(300) NULL COMMENT '手机号 (ALL NULL)',
  MODIFY COLUMN OutFlag varchar(300) NULL COMMENT '外部标志 (ALL NULL)';

-- ---------- ods_his_careprovtype ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_careprovtype
  MODIFY COLUMN RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN Code varchar(300) NULL COMMENT '人员类型代码',
  MODIFY COLUMN Description varchar(300) NULL COMMENT '人员类型名称',
  MODIFY COLUMN ActiveDate date NULL COMMENT '生效日期',
  MODIFY COLUMN Active varchar(18) NULL COMMENT '启用标志（全Y）',
  MODIFY COLUMN InternalType varchar(60) NULL COMMENT '内部类型',
  MODIFY COLUMN ExternalID varchar(300) NULL COMMENT '外部ID',
  MODIFY COLUMN ExpireDate date NULL COMMENT '失效日期 (ALL NULL)';

-- ---------- ods_his_ct_carprvtp ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_ct_carprvtp
  MODIFY COLUMN CTCPT_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN CTCPT_Code varchar(45) NULL COMMENT '人员类型代码',
  MODIFY COLUMN CTCPT_Desc varchar(660) NULL COMMENT '人员类型名称',
  MODIFY COLUMN CTCPT_ActiveFlag varchar(9) NULL COMMENT '启用标志（全Y）',
  MODIFY COLUMN CTCPT_InternalType varchar(30) NULL COMMENT '内部类型',
  MODIFY COLUMN CTCPT_DateFrom date NULL COMMENT '生效开始日期',
  MODIFY COLUMN CTCPT_RotaryFlag varchar(9) NULL COMMENT '轮转标志',
  MODIFY COLUMN CTCPT_StudyFlag varchar(9) NULL COMMENT '学习标志',
  MODIFY COLUMN CTCPT_DateTo date NULL COMMENT '生效结束日期 (ALL NULL)',
  MODIFY COLUMN CTCPT_ARCIM_DR varchar(762) NULL COMMENT '项目目录 (ALL NULL)指针';

-- ---------- ods_his_ct_city ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 9 条
ALTER TABLE ods_his_ct_city
  MODIFY COLUMN ctcit_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN ctcit_code varchar(660) NULL COMMENT '城市代码',
  MODIFY COLUMN ctcit_desc varchar(660) NULL COMMENT '城市名称',
  MODIFY COLUMN ctcit_province_dr int(11) NULL COMMENT '省市指针',
  MODIFY COLUMN ctcit_datefrom date NULL COMMENT '生效开始日期（全2019-01-29）',
  MODIFY COLUMN ctcit_nationalcode varchar(90) NULL COMMENT '国家代码（全154600） (Almost NULL)',
  MODIFY COLUMN ctcit_fiscalprefix varchar(90) NULL COMMENT '财政前缀 (ALL NULL)',
  MODIFY COLUMN ctcit_dateto date NULL COMMENT '生效结束日期 (ALL NULL)',
  MODIFY COLUMN ctcit_localitytype varchar(150) NULL COMMENT '地区类型 (ALL NULL)';

-- ---------- ods_his_ct_community ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_ct_community
  MODIFY COLUMN ctcmunt_rowid bigint(20) NOT NULL COMMENT '主键 (ALL NULL)',
  MODIFY COLUMN ctcmunt_code varchar(660) NOT NULL COMMENT '社区代码 (ALL NULL)',
  MODIFY COLUMN ctcmunt_desc varchar(660) NULL COMMENT '社区名称 (ALL NULL)',
  MODIFY COLUMN ctcmunt_nationalcode varchar(270) NULL COMMENT '国家代码 (ALL NULL)',
  MODIFY COLUMN ctcmunt_activeflag varchar(9) NULL COMMENT '启用标志 (ALL NULL)';

-- ---------- ods_his_ct_confac ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_ct_confac
  MODIFY COLUMN ctcf_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN ctcf_fruom_dr int(11) NULL COMMENT '源单位指针→ods_his_ct_uom.ctuom_rowid',
  MODIFY COLUMN ctcf_touom_dr int(11) NULL COMMENT '目标单位指针→ods_his_ct_uom.ctuom_rowid',
  MODIFY COLUMN ctcf_factor decimal(18, 4) NULL COMMENT '单位换算因子',
  MODIFY COLUMN ctcf_activeflag varchar(9) NULL COMMENT '启用标志';

-- ---------- ods_his_ct_dayofweek ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_ct_dayofweek
  MODIFY COLUMN dow_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN dow_day bigint(20) NULL COMMENT '星期序号',
  MODIFY COLUMN dow_name varchar(81) NULL COMMENT '星期名称',
  MODIFY COLUMN dow_sequence decimal(10, 0) NULL COMMENT '排序号',
  MODIFY COLUMN dow_checked varchar(27) NULL COMMENT '选中标志',
  MODIFY COLUMN dow_weekend varchar(27) NULL COMMENT '周末标志';

-- ---------- ods_his_ct_localitytype ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_ct_localitytype
  MODIFY COLUMN loctype_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN loctype_code varchar(270) NULL COMMENT '地区类型代码',
  MODIFY COLUMN loctype_desc varchar(360) NULL COMMENT '地区类型名称',
  MODIFY COLUMN loctype_nationalcode varchar(270) NULL COMMENT '国家代码',
  MODIFY COLUMN loctype_type varchar(81) NULL COMMENT '类型（全S）',
  MODIFY COLUMN loctype_activeflag varchar(27) NULL COMMENT '启用标志（全Y）';

-- ---------- ods_his_ct_locationlist ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_ct_locationlist
  MODIFY COLUMN ll_rowid bigint(20) NOT NULL COMMENT '主键 (ALL NULL)',
  MODIFY COLUMN ll_code varchar(45) NULL COMMENT '地点列表代码 (ALL NULL)',
  MODIFY COLUMN ll_desc varchar(660) NULL COMMENT '地点列表名称 (ALL NULL)';

-- ---------- ods_his_ct_loclinklocation ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_ct_loclinklocation
  MODIFY COLUMN link_rowid varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN link_ctloc_dr int(11) NULL COMMENT '地点指针→ods_his_ct_loc.ctloc_rowid',
  MODIFY COLUMN link_parref int(11) NULL COMMENT '地点父引用',
  MODIFY COLUMN link_childsub decimal(10, 0) NULL COMMENT '子序号';

-- ---------- ods_his_ct_paymode ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_ct_paymode
  MODIFY COLUMN CTPM_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN CTPM_Code varchar(90) NULL COMMENT '支付方式代码',
  MODIFY COLUMN CTPM_Desc varchar(1320) NULL COMMENT '支付方式名称',
  MODIFY COLUMN CTPM_NotUseFlag varchar(18) NULL COMMENT '停用标志',
  MODIFY COLUMN CTPM_DateFrom date NULL COMMENT '生效开始日期',
  MODIFY COLUMN CTPM_ChangeGiven varchar(18) NULL COMMENT '变更给定（全N）',
  MODIFY COLUMN CTPM_GrpCode varchar(78) NULL COMMENT '分组代码 (ALL NULL)',
  MODIFY COLUMN CTPM_DateTo date NULL COMMENT '生效结束日期 (ALL NULL)';

-- ---------- ods_his_ct_report ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 19 条
ALTER TABLE ods_his_ct_report
  MODIFY COLUMN rp_rowid varchar(150) NOT NULL COMMENT '主键 (ALL NULL)',
  MODIFY COLUMN rp_code varchar(45) NOT NULL COMMENT '报表代码 (ALL NULL)',
  MODIFY COLUMN rp_name varchar(120) NOT NULL COMMENT '报表名称 (ALL NULL)',
  MODIFY COLUMN rp_mod_dr int(11) NOT NULL COMMENT '报表模块 (ALL NULL)指针',
  MODIFY COLUMN rp_remarks varchar(12288) NULL COMMENT '报表备注 (ALL NULL)',
  MODIFY COLUMN rp_programname varchar(75) NULL COMMENT '程序名称 (ALL NULL)',
  MODIFY COLUMN rp_crystalreportname varchar(90) NULL COMMENT '水晶报表名称 (ALL NULL)',
  MODIFY COLUMN rp_promptforparameters varchar(9) NULL COMMENT '提示参数 (ALL NULL)',
  MODIFY COLUMN rp_printpreview varchar(9) NULL COMMENT '打印预览 (ALL NULL)',
  MODIFY COLUMN rp_objectreference varchar(90) NULL COMMENT '对象引用 (ALL NULL)',
  MODIFY COLUMN rp_p1conversion varchar(27) NULL COMMENT '参数1转换 (ALL NULL)',
  MODIFY COLUMN rp_p2conversion varchar(27) NULL COMMENT '参数2转换 (ALL NULL)',
  MODIFY COLUMN rp_p3conversion varchar(27) NULL COMMENT '参数3转换 (ALL NULL)',
  MODIFY COLUMN rp_p4conversion varchar(27) NULL COMMENT '参数4转换 (ALL NULL)',
  MODIFY COLUMN rp_p5conversion varchar(27) NULL COMMENT '参数5转换 (ALL NULL)',
  MODIFY COLUMN rp_p6conversion varchar(27) NULL COMMENT '参数6转换 (ALL NULL)',
  MODIFY COLUMN rp_p7conversion varchar(27) NULL COMMENT '参数7转换 (ALL NULL)',
  MODIFY COLUMN rp_p8conversion varchar(27) NULL COMMENT '参数8转换 (ALL NULL)',
  MODIFY COLUMN rp_rowid1 varchar(150) NOT NULL COMMENT '报表行ID (ALL NULL)';

-- ---------- ods_his_ct_socialstatus ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 3 条
ALTER TABLE ods_his_ct_socialstatus
  MODIFY COLUMN ss_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN ss_code varchar(45) NULL COMMENT '社保状态代码',
  MODIFY COLUMN ss_desc varchar(660) NULL COMMENT '社保状态名称';

-- ---------- ods_his_ct_title ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_ct_title
  MODIFY COLUMN TTL_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN TTL_Code varchar(135) NULL COMMENT '职称代码',
  MODIFY COLUMN TTL_Desc varchar(1980) NULL COMMENT '职称名称',
  MODIFY COLUMN TTL_DateFrom date NULL COMMENT '生效开始日期',
  MODIFY COLUMN TTL_DateTo date NULL COMMENT '生效结束日期 (ALL NULL)';

-- ---------- ods_his_ct_zip ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 18 条
ALTER TABLE ods_his_ct_zip
  MODIFY COLUMN CTZIP_RowId bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN CTZIP_Code varchar(135) NULL COMMENT '邮政编码',
  MODIFY COLUMN CTZIP_Desc varchar(660) NULL COMMENT '邮编地区名称',
  MODIFY COLUMN CTZIP_Region_DR int(11) NULL COMMENT '区域指针（全1）',
  MODIFY COLUMN CTZIP_Province_DR int(11) NULL COMMENT '省市指针',
  MODIFY COLUMN CTZIP_CITY_DR int(11) NULL COMMENT '城市指针',
  MODIFY COLUMN CTZIP_CITYAREA_DR int(11) NULL COMMENT '城市区域指针',
  MODIFY COLUMN CTZIP_CityAreaDesc varchar(765) NULL COMMENT '城市区域描述',
  MODIFY COLUMN CTZIP_CityDesc varchar(765) NULL COMMENT '城市描述',
  MODIFY COLUMN CTZIP_DateFrom date NULL COMMENT '生效开始日期（全2019-01-30）',
  MODIFY COLUMN CTZIP_HCA_DR int(11) NULL COMMENT '健康监护区域 (ALL NULL)指针',
  MODIFY COLUMN CTZIP_Complement varchar(765) NULL COMMENT '补充说明 (ALL NULL)',
  MODIFY COLUMN CTZIP_Type varchar(72) NULL COMMENT '邮编类别 (ALL NULL)',
  MODIFY COLUMN CTZIP_Active varchar(27) NULL COMMENT '默认标志 (ALL NULL)',
  MODIFY COLUMN CTZIP_HCRegion_DR int(11) NULL COMMENT '健康区域 (ALL NULL)指针',
  MODIFY COLUMN CTZIP_LocalAuth_DR int(11) NULL COMMENT '地方授权 (ALL NULL)指针',
  MODIFY COLUMN CTZIP_DateTo date NULL COMMENT '生效结束日期 (ALL NULL)',
  MODIFY COLUMN CTZIP_Remark string NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhcst_ctloc ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 16 条
ALTER TABLE ods_his_dhcst_ctloc
  MODIFY COLUMN DHCLoc_RowID bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN DHCLoc_Ctloc_dr int(11) NULL COMMENT '地点指针→ods_his_ct_loc.ctloc_rowid',
  MODIFY COLUMN DHCLoc_SLG_Dr int(11) NULL COMMENT '地点小类指针',
  MODIFY COLUMN DHCLoc_Flag varchar(9) NULL COMMENT '标志',
  MODIFY COLUMN DHCLoc_Type varchar(45) NULL COMMENT '地点类型',
  MODIFY COLUMN DHCLoc_MainLoc_DR int(11) NULL COMMENT '主地点 (Almost NULL)指针（全93）',
  MODIFY COLUMN DHCLoc_ReqAllItm varchar(9) NULL COMMENT '请求全部项目（全N）',
  MODIFY COLUMN DHCLoc_AutoMonFlag varchar(9) NULL COMMENT '自动监控标志（全N）',
  MODIFY COLUMN DHCLoc_LIG_Dr int(11) NULL COMMENT '地点大类 (ALL NULL)指针',
  MODIFY COLUMN DHCLoc_Level varchar(30) NULL COMMENT '地点层级 (ALL NULL)',
  MODIFY COLUMN DHCLoc_Alias varchar(600) NULL COMMENT '地点别名 (ALL NULL)',
  MODIFY COLUMN DHCLoc_BillPrtMode varchar(6) NULL COMMENT '账单打印方式 (ALL NULL)',
  MODIFY COLUMN DHCLoc_ReportSeq varchar(30) NULL COMMENT '报表序号 (ALL NULL)',
  MODIFY COLUMN DHCLoc_LimitAmt double NULL COMMENT '限额 (ALL NULL)',
  MODIFY COLUMN DHCLoc_Instktk double NULL COMMENT '库存 (ALL NULL)',
  MODIFY COLUMN DHCLoc_BillPrtPrefix varchar(60) NULL COMMENT '账单打印前缀 (ALL NULL)';

-- ---------- ods_his_dhcst_locrelation ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhcst_locrelation
  MODIFY COLUMN DHCLocRel_RowID bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN DHCLocRel_Ploc_dr int(11) NULL COMMENT '父地点指针',
  MODIFY COLUMN DHCLocRel_Rloc_dr int(11) NULL COMMENT '地点指针',
  MODIFY COLUMN DHCLocRel_Type varchar(150) NULL COMMENT '关系类型（全R）',
  MODIFY COLUMN DHCLocRel_AutoRecFlag varchar(9) NULL COMMENT '自动接收标志 (ALL NULL)',
  MODIFY COLUMN DHCLocRel_AutoClearFlag varchar(9) NULL COMMENT '自动清除标志 (ALL NULL)',
  MODIFY COLUMN DHCLocRel_LimitType varchar(30) NULL COMMENT '限制类型 (ALL NULL)';

-- ---------- ods_his_ss_userotherlogonloc ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_ss_userotherlogonloc
  MODIFY COLUMN othll_rowid varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN othll_ctloc_dr int(11) NULL COMMENT '登录地点指针→ods_his_ct_loc.ctloc_rowid',
  MODIFY COLUMN othll_hospital_dr int(11) NULL COMMENT '医院指针→ods_his_ct_hospital.hosp_rowid（全2）',
  MODIFY COLUMN othll_usergroup_dr int(11) NULL COMMENT '用户组指针',
  MODIFY COLUMN othll_startdate date NULL COMMENT '生效开始日期',
  MODIFY COLUMN othll_enddate date NULL COMMENT '生效结束日期',
  MODIFY COLUMN othll_parref int(11) NULL COMMENT '用户父引用',
  MODIFY COLUMN othll_childsub decimal(11, 0) NULL COMMENT '子序号';

-- ---------- ods_his_sys_user ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 18 条
ALTER TABLE ods_his_sys_user
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(90) NULL COMMENT '用户代码',
  MODIFY COLUMN cname varchar(360) NULL COMMENT '用户姓名',
  MODIFY COLUMN password varchar(288) NULL COMMENT '登录密码',
  MODIFY COLUMN hospitaldr int(11) NULL COMMENT '所属医院指针（全1）',
  MODIFY COLUMN languagedr int(11) NULL COMMENT '语言指针（全13）',
  MODIFY COLUMN securitytype varchar(9) NULL COMMENT '安全类型',
  MODIFY COLUMN pin varchar(288) NULL COMMENT '个人识别码',
  MODIFY COLUMN remark varchar(270) NULL COMMENT '备注（全超级用户） (Almost NULL)',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序号',
  MODIFY COLUMN active tinyint(4) NULL COMMENT '启用标志',
  MODIFY COLUMN positiontitledr int(11) NULL COMMENT '职称指针',
  MODIFY COLUMN usertype varchar(90) NULL COMMENT '用户类型',
  MODIFY COLUMN theme varchar(180) NULL COMMENT '主题（全13） (Almost NULL)',
  MODIFY COLUMN menumodel varchar(9) NULL COMMENT '菜单模式',
  MODIFY COLUMN ukeyno varchar(900) NULL COMMENT 'UKey编号 (ALL NULL)',
  MODIFY COLUMN signimage string NULL COMMENT '签名图片 (ALL NULL)',
  MODIFY COLUMN permissiondr int(11) NULL COMMENT '权限 (ALL NULL)指针';

-- ---------- ods_his_codecfgversion ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_codecfgversion
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN vmdname varchar(450) NULL COMMENT '版本名称（全BS代码维护）',
  MODIFY COLUMN vmdcode varchar(450) NULL COMMENT '版本代码',
  MODIFY COLUMN vmdtsname varchar(450) NULL COMMENT '版本创建人',
  MODIFY COLUMN vmdupdate varchar(450) NULL COMMENT '版本更新日期',
  MODIFY COLUMN vmdremarks string NULL COMMENT '版本备注',
  MODIFY COLUMN vmdinstalldate varchar(450) NULL COMMENT '安装日期',
  MODIFY COLUMN vmdinstalltime varchar(450) NULL COMMENT '安装时间';

-- ---------- ods_his_dhcwccodecfgholiday ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_dhcwccodecfgholiday
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN holiday_name date NULL COMMENT '节假日日期',
  MODIFY COLUMN holiday_type varchar(450) NULL COMMENT '节假日类型',
  MODIFY COLUMN holiday_amorpm varchar(450) NULL COMMENT '上午下午标志 (Almost NULL)',
  MODIFY COLUMN holiday_update varchar(450) NULL COMMENT '更新人';

-- ---------- ods_his_ct_cityarea ----------
-- 来源：2.1.1_患者基本信息.sql；本段语句 7 条
ALTER TABLE ods_his_ct_cityarea
  MODIFY COLUMN citarea_rowid bigint(20) COMMENT '主键',
  MODIFY COLUMN citarea_code varchar(660) COMMENT '代码',
  MODIFY COLUMN citarea_desc varchar(660) COMMENT '名称',
  MODIFY COLUMN citarea_city_dr int(11) COMMENT '城市指针→ods_his_ct_city.ctcit_rowid',
  MODIFY COLUMN citarea_datefrom date COMMENT '录入日期',
  MODIFY COLUMN citarea_dateto date COMMENT '终止时间(ALL NULL)',
  MODIFY COLUMN citarea_locality_dr int(11) COMMENT '地区类型指针→ods_his_ct_localitytype.loctype_rowid';

-- ---------- ods_his_ct_country ----------
-- 来源：2.1.1_患者基本信息.sql；本段语句 6 条
ALTER TABLE ods_his_ct_country
  MODIFY COLUMN CTCOU_Code varchar(135) COMMENT '国籍代码',
  MODIFY COLUMN CTCOU_Desc varchar(660) COMMENT '国籍名称',
  MODIFY COLUMN CTCOU_RowId bigint(20) COMMENT '主键',
  MODIFY COLUMN CTCOU_Active varchar(27) COMMENT '启用状态',
  MODIFY COLUMN CTCOU_DateActiveFrom date COMMENT '有效起始时间',
  MODIFY COLUMN CTCOU_DateActiveTo date COMMENT '有效终止时间 (Almost Null)';

-- ---------- ods_his_ct_marital ----------
-- 来源：2.1.1_患者基本信息.sql；本段语句 2 条
ALTER TABLE ods_his_ct_marital
  MODIFY COLUMN ctmar_datefrom date COMMENT '录入日期',
  MODIFY COLUMN ctmar_dateto date COMMENT '终止时间(ALL NULL)';

-- ---------- ods_his_ct_nation ----------
-- 来源：2.1.1_患者基本信息.sql；本段语句 3 条
ALTER TABLE ods_his_ct_nation
  MODIFY COLUMN CTNAT_Code varchar(135) COMMENT '民族代码',
  MODIFY COLUMN CTNAT_Desc varchar(660) COMMENT '民族名称',
  MODIFY COLUMN CTNAT_RowId bigint(20) COMMENT '主键';

-- ---------- ods_his_ct_occupation ----------
-- 来源：2.1.1_患者基本信息.sql；本段语句 2 条
ALTER TABLE ods_his_ct_occupation
  MODIFY COLUMN ctocc_datefrom date COMMENT '录入日期',
  MODIFY COLUMN ctocc_dateto date COMMENT '终止时间(ALL NULL)';

-- ---------- ods_his_ct_province ----------
-- 来源：2.1.1_患者基本信息.sql；本段语句 7 条
ALTER TABLE ods_his_ct_province
  MODIFY COLUMN PROV_RowId bigint(20) COMMENT '主键',
  MODIFY COLUMN PROV_Code varchar(135) COMMENT '代码',
  MODIFY COLUMN PROV_Desc varchar(660) COMMENT '名称',
  MODIFY COLUMN PROV_Region_DR int(11) COMMENT '大区指针→ods_his_ct_region.CTRG_RowId',
  MODIFY COLUMN PROV_DateFrom date COMMENT '录入日期',
  MODIFY COLUMN PROV_DateTo date COMMENT '终止时间(ALL NULL)',
  MODIFY COLUMN PROV_NationalCode varchar(90) COMMENT '国标代码 (ALL NULL)';

-- ---------- ods_his_ct_region ----------
-- 来源：2.1.1_患者基本信息.sql；本段语句 5 条
ALTER TABLE ods_his_ct_region
  MODIFY COLUMN CTRG_RowId bigint(20) COMMENT '主键',
  MODIFY COLUMN CTRG_Code varchar(135) COMMENT '代码',
  MODIFY COLUMN CTRG_Desc varchar(660) COMMENT '名称',
  MODIFY COLUMN CTRG_Country_DR int(11) COMMENT '国家指针→ods_his_ct_country.CTCOU_RowId',
  MODIFY COLUMN CTRG_RcFlag varchar(27) COMMENT '是否作废 (ALL NULL)';

-- ---------- ods_his_ct_relation ----------
-- 来源：2.1.1_患者基本信息.sql；本段语句 5 条
ALTER TABLE ods_his_ct_relation
  MODIFY COLUMN CTRLT_RowId bigint(20) COMMENT '主键',
  MODIFY COLUMN CTRLT_Code varchar(135) COMMENT '代码',
  MODIFY COLUMN CTRLT_Desc varchar(660) COMMENT '名称',
  MODIFY COLUMN CTRLT_DateFrom date COMMENT '录入日期',
  MODIFY COLUMN CTRLT_DateTo date COMMENT '终止时间';

-- ---------- ods_his_ct_sex ----------
-- 来源：2.1.1_患者基本信息.sql；本段语句 5 条
ALTER TABLE ods_his_ct_sex
  MODIFY COLUMN ctsex_rowid bigint(20) COMMENT '主键',
  MODIFY COLUMN ctsex_datefrom date COMMENT '录入时间',
  MODIFY COLUMN ctsex_dateto date COMMENT '终止时间(ALL NULL)',
  MODIFY COLUMN ctsex_gender varchar(603) COMMENT '性别(ALL NULL)',
  MODIFY COLUMN ctsex_hl7code varchar(90) COMMENT 'HL7标准交换编码(ALL NULL)';

-- ---------- ods_his_ss_user ----------
-- 来源：2.1.1_患者基本信息.sql；本段语句 70 条
ALTER TABLE ods_his_ss_user
  MODIFY COLUMN SSUSR_RowId bigint(20) COMMENT '主键',
  MODIFY COLUMN SSUSR_Name varchar(120) COMMENT 'Name',
  MODIFY COLUMN SSUSR_DefaultDept_DR int(11) COMMENT '默认科室指针→ods_his_ct_loc.ctloc_rowid',
  MODIFY COLUMN SSUSR_CTLAN_DR int(11) COMMENT '默认语言',
  MODIFY COLUMN SSUSR_LastPAADM_DR int(11) COMMENT '最后就诊指针→ods_his_pa_adm.PAADM_RowID',
  MODIFY COLUMN SSUSR_LocList_DR int(11) COMMENT '科室列表指针 (ALL NULL)',
  MODIFY COLUMN SSUSR_DefaultARCIM_DR varchar(762) COMMENT '收费项目指针→ods_his_arc_itmmast.arcim_rowid',
  MODIFY COLUMN SSUSR_DefRBDepartment_DR int(11) COMMENT '预约科室指针→ods_his_ct_loc.ctloc_rowid',
  MODIFY COLUMN SSUSR_DefRBResource_DR varchar(765) COMMENT '预约资源指针→ods_his_rb_resource.res_rowid',
  MODIFY COLUMN SSUSR_StaffType_DR int(11) COMMENT '员工类型指针 (ALL NULL)',
  MODIFY COLUMN SSUSR_LastUpdateUser_DR int(11) COMMENT '更新人指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN SSUSR_Hospital_DR int(11) COMMENT '医院指针→ods_his_ct_hospital.hosp_rowid',
  MODIFY COLUMN SSUSR_Initials varchar(60) COMMENT 'ID',
  MODIFY COLUMN SSUSR_Password varchar(60) COMMENT '登陆密码',
  MODIFY COLUMN SSUSR_Group int(11) COMMENT '安全组',
  MODIFY COLUMN SSUSR_IsThisDoctor varchar(9) COMMENT '是否为医生 (Almost Null)',
  MODIFY COLUMN SSUSR_UseDeptAsDefault varchar(9) COMMENT '登陆科室是否默认',
  MODIFY COLUMN SSUSR_ChangeLocation varchar(9) COMMENT '是否允许用户更改登陆科室',
  MODIFY COLUMN SSUSR_EMailName varchar(660) COMMENT 'Name on E Mail system (Almost Null)',
  MODIFY COLUMN SSUSR_DeptforEMRLists int(11) COMMENT 'Location for EMR lists (ALL NULL)',
  MODIFY COLUMN SSUSR_Pin varchar(60) COMMENT '签名密码',
  MODIFY COLUMN SSUSR_PrivilegeStock varchar(9) COMMENT 'Privilege for Stock (Almost Null)',
  MODIFY COLUMN SSUSR_RetainOrderCategory varchar(9) COMMENT 'Retain Order Category (Almost Null)',
  MODIFY COLUMN SSUSR_Active varchar(9) COMMENT '用户是否激活',
  MODIFY COLUMN SSUSR_DRGTariffVisible varchar(9) COMMENT 'DRG Tariff Visible (Almost Null)',
  MODIFY COLUMN SSUSR_Inpatient varchar(9) COMMENT '是否是住院医师 (Almost Null)',
  MODIFY COLUMN SSUSR_Outpatient varchar(9) COMMENT '是否是门诊病人 (Almost Null)',
  MODIFY COLUMN SSUSR_Emergency varchar(9) COMMENT '是否为急诊医生 (Almost Null)',
  MODIFY COLUMN SSUSR_WarnORBookingMoveRes varchar(9) COMMENT '调整手术室预约资源时是否弹出警告提示 (Almost Null)',
  MODIFY COLUMN SSUSR_NAllORBookNoSess varchar(9) COMMENT '无手术时段手术室预约记录的查询条数上限 (Almost Null)',
  MODIFY COLUMN SSUSR_PasswordDate date COMMENT '密码更新时间',
  MODIFY COLUMN SSUSR_DateLastLogin date COMMENT '上次登录日期 (Almost Null)',
  MODIFY COLUMN SSUSR_TimeLastLogin datetime COMMENT '上次登陆时间 (Almost Null)',
  MODIFY COLUMN SSUSR_Admitted varchar(9) COMMENT '登记时就诊地点是否必填',
  MODIFY COLUMN SSUSR_DefaultCareProv varchar(9) COMMENT '默认医师 (ALL NULL)',
  MODIFY COLUMN SSUSR_DefaultLocation varchar(9) COMMENT '默认地址 (Almost Null)',
  MODIFY COLUMN SSUSR_PasswordChanged varchar(9) COMMENT '是否更改过密码',
  MODIFY COLUMN SSUSR_DepartmentHead varchar(9) COMMENT '是否为部门领导 (Almost Null)',
  MODIFY COLUMN SSUSR_LastUpdateDate date COMMENT '最后更新日期',
  MODIFY COLUMN SSUSR_LastUpdateTime datetime COMMENT '最后更新时间 (Almost Null)',
  MODIFY COLUMN SSUSR_DoctorFlag varchar(9) COMMENT 'DoctorFlag (Almost Null)',
  MODIFY COLUMN SSUSR_NurseFlag varchar(9) COMMENT 'NurseFlag (Almost Null)',
  MODIFY COLUMN SSUSR_SecurityMsgRead varchar(9) COMMENT '是否为系统安全用户 (Almost Null)',
  MODIFY COLUMN SSUSR_LoginID varchar(90) COMMENT '登录ID (ALL NULL)',
  MODIFY COLUMN SSUSR_LoginRound varchar(9) COMMENT 'LoginRound (Almost Null)',
  MODIFY COLUMN SSUSR_ChangeLocWithinLogHosp varchar(9) COMMENT '是否有修改病人诊室\床位等权限 (Almost Null)',
  MODIFY COLUMN SSUSR_NotAllowToOverbook varchar(9) COMMENT '能否进行超额预约 (Almost Null)',
  MODIFY COLUMN SSUSR_MarkInactiveDate date COMMENT '账户停用日期 (Almost Null)',
  MODIFY COLUMN SSUSR_MarkInactiveTime datetime COMMENT '账户停用时间 (Almost Null)',
  MODIFY COLUMN SSUSR_DateFrom date COMMENT '生效日期',
  MODIFY COLUMN SSUSR_DateTo date COMMENT '截止日期',
  MODIFY COLUMN SSUSR_Mobile varchar(90) COMMENT '手机号 (ALL NULL)',
  MODIFY COLUMN SSUSR_Pager varchar(90) COMMENT '院内寻呼号码 (ALL NULL)',
  MODIFY COLUMN SSUSR_Email varchar(660) COMMENT '邮箱 (ALL NULL)',
  MODIFY COLUMN SSUSR_IEPath varchar(660) COMMENT '旧版IE浏览器路径 (ALL NULL)',
  MODIFY COLUMN SSUSR_ExternalUserIdentifier varchar(660) COMMENT '外部系统用户唯一标识 (ALL NULL)',
  MODIFY COLUMN SSUSR_CashierShift varchar(9) COMMENT '收银员默认绑定班次编号 (ALL NULL)',
  MODIFY COLUMN SSUSR_BioKey varchar(120) COMMENT '生物识别编号 (ALL NULL)',
  MODIFY COLUMN SSUSR_BioMode varchar(90) COMMENT '生物认证模式 (ALL NULL)',
  MODIFY COLUMN SSUSR_DisclaimerSigned date COMMENT '是否签署系统使用免责承诺书 (ALL NULL)',
  MODIFY COLUMN SSUSR_CreatedDate date COMMENT '账户创建日期 (Almost Null)',
  MODIFY COLUMN SSUSR_CreatedTime datetime COMMENT '账户创建时间 (Almost Null)',
  MODIFY COLUMN SSUSR_FreeText1 varchar(660) COMMENT '扩展文本字段（自定义用途） (ALL NULL)',
  MODIFY COLUMN SSUSR_FreeText2 varchar(660) COMMENT '扩展文本字段（自定义用途） (ALL NULL)',
  MODIFY COLUMN SSUSR_FreeText3 varchar(660) COMMENT '扩展文本字段（自定义用途）',
  MODIFY COLUMN SSUSR_AllowWebLayoutManager varchar(9) COMMENT '是否允许用户管理网页端布局 (ALL NULL)',
  MODIFY COLUMN SSUSR_AllowWebColumnManager varchar(9) COMMENT '是否允许用户配置网页端表格列 (ALL NULL)',
  MODIFY COLUMN SSUSR_IgnoreCALogon varchar(9) COMMENT '登录时是否跳过 CA 证书校验',
  MODIFY COLUMN SSUSR_Comments string COMMENT '账号备注说明 (ALL NULL)',
  MODIFY COLUMN SSUSR_SecurityMessage string COMMENT '安全消息内容文本 (ALL NULL)';

-- ---------- ods_his_ss_user ----------
-- 来源：2.1.1_患者基本信息.sql；本段语句 58 条
ALTER TABLE ods_his_ss_user
  MODIFY COLUMN SSUSR_CTPCP_DR varchar(765) COMMENT '医护人员指针→ods_his_ct_careprov.ctpcp_rowid',
  MODIFY COLUMN SSUSR_BillSequence_DR int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_DefRBService_DR int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_DefRefHosp_DR int(11) COMMENT '参考医院指针→ods_his_ct_hospital.hosp_rowid',
  MODIFY COLUMN SSUSR_EpisSubType_DR int(11) COMMENT '就诊子类型指针→ods_his_pac_episodesubtype.SUBT_RowId',
  MODIFY COLUMN SSUSR_DefAppointMeth_DR int(11) COMMENT '预约方法指针→ods_his_rbc_appointmethod.aptm_rowid',
  MODIFY COLUMN SSUSR_Title_DR int(11) COMMENT '职称指针→ods_his_ct_title.TTL_RowId',
  MODIFY COLUMN SSUSR_LastUpdateUserHosp_DR int(11) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_MarkInactiveUser_DR int(11) COMMENT '停用用户指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN SSUSR_CreatedBy_DR int(11) COMMENT '创建人指针→ods_his_ss_user.SSUSR_RowId',
  MODIFY COLUMN SSUSR_SearchAllAdm varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_OwnPatientsOnly varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_AutoAuthorise varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_DefEpisode varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_LinkToBedManagement varchar(78) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_UseDefaultEpisDep varchar(42) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_NAllORBookPast varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_NAllORBookNA varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_AlwaysUseSoundex varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_RBNumberOfRows decimal(18, 4) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_MultiSelectRows decimal(18, 4) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_DateFromToday varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_DateToToday varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_ResEntryButtons varchar(33) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_DefaultResEntryButtons varchar(33) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_DefDateinOE varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_DefDateInDisch varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_DisableEMRPreadm varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_SearchPrevAdm varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_NoOrders varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_NoEMR varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_NoDiagnosis varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_WebSecurityAccess varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_NotReadResults varchar(9) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_RestrictModifDischarge varchar(63) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_Booked varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_Discharged varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_Title varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_Surname varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_GivenName varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_OtherName varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_PayrollNumber decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_DefAllResources varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_DefApptSlots varchar(51) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_DefUseStartTimeEachday varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_RegistrationNumber varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_PrintSecurityLevel varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_LocationNotMandatoryOnResEntry varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_TimeSinceLastAppt decimal(18, 4) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_TimeSincePeriod varchar(18) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_Name1 varchar(90) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_Name2 varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_Name3 varchar(90) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_YesNo1 varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_YesNo2 varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_YesNo3 varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_YesNo4 varchar(9) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_YesNo5 varchar(9) COMMENT '(ALL NULL)';

-- ---------- ods_his_ct_careprov ----------
-- 来源：已做工作表注释建议.xlsx 并入（2026-12-02）；本段语句 75 条
ALTER TABLE ods_his_ct_careprov
  MODIFY COLUMN ctpcp_rowid varchar(765) NOT NULL COMMENT '主键',
  MODIFY COLUMN ctpcp_acceptance varchar(9) NULL COMMENT '聘用接受标志',
  MODIFY COLUMN ctpcp_activeflag varchar(9) NULL COMMENT '激活',
  MODIFY COLUMN ctpcp_addrtype_dr int(11) NULL COMMENT '地址类型',
  MODIFY COLUMN ctpcp_admittingrights varchar(9) NULL COMMENT '收住病人权限标志',
  MODIFY COLUMN ctpcp_allocateddoctor varchar(9) NULL COMMENT '已分配医生标志',
  MODIFY COLUMN ctpcp_anaesthetist varchar(9) NULL COMMENT '是麻醉师',
  MODIFY COLUMN ctpcp_authorid varchar(36) NULL COMMENT '授权人ID',
  MODIFY COLUMN ctpcp_bestcontacttime varchar(150) NULL COMMENT '最佳联系时间',
  MODIFY COLUMN ctpcp_blk varchar(300) NULL COMMENT '街区号',
  MODIFY COLUMN ctpcp_carprvtp_dr int(11) NULL COMMENT '类型',
  MODIFY COLUMN ctpcp_category varchar(6) NULL COMMENT '人员类别',
  MODIFY COLUMN ctpcp_chineseherbalflag varchar(9) NULL COMMENT '中草药处方资格标志',
  MODIFY COLUMN ctpcp_chinesepatentflag varchar(9) NULL COMMENT '中成药处方资格标志',
  MODIFY COLUMN ctpcp_city_dr int(11) NULL COMMENT '城市',
  MODIFY COLUMN ctpcp_code varchar(45) NULL COMMENT '代码',
  MODIFY COLUMN ctpcp_con1code_dr varchar(762) NULL COMMENT '联系代码1外键指针',
  MODIFY COLUMN ctpcp_con2code_dr varchar(762) NULL COMMENT '联系代码2外键指针',
  MODIFY COLUMN ctpcp_contactfirston varchar(765) NULL COMMENT '首次联系日期',
  MODIFY COLUMN ctpcp_continuing varchar(9) NULL COMMENT '在职续聘标志',
  MODIFY COLUMN ctpcp_cpgroup_dr int(11) NULL COMMENT '医师组外键指针',
  MODIFY COLUMN ctpcp_ctloc_dr int(11) NULL COMMENT '指向科室字典',
  MODIFY COLUMN ctpcp_dateactivefrom date NULL COMMENT '生效日期',
  MODIFY COLUMN ctpcp_dateactiveto date NULL COMMENT '截止日期',
  MODIFY COLUMN ctpcp_desc varchar(660) NULL COMMENT '描述',
  MODIFY COLUMN ctpcp_dob varchar(765) NULL COMMENT 'Date Of Birth',
  MODIFY COLUMN ctpcp_email varchar(765) NULL COMMENT 'Email',
  MODIFY COLUMN ctpcp_fax varchar(765) NULL COMMENT 'Fax No.',
  MODIFY COLUMN ctpcp_firstdigitinqueue varchar(3) NULL COMMENT '队列码的首位数字',
  MODIFY COLUMN ctpcp_firstname varchar(765) NULL COMMENT 'First Name',
  MODIFY COLUMN ctpcp_hicapproved varchar(9) NULL COMMENT '医保审核通过标志',
  MODIFY COLUMN ctpcp_hosp_dr int(11) NULL COMMENT '咨询医院',
  MODIFY COLUMN ctpcp_id varchar(48) NULL COMMENT 'ID',
  MODIFY COLUMN ctpcp_level varchar(9) NULL COMMENT '楼层数',
  MODIFY COLUMN ctpcp_linkdoctor_dr varchar(765) NULL COMMENT '医生外键指针',
  MODIFY COLUMN ctpcp_maillist varchar(765) NULL COMMENT 'Mail List',
  MODIFY COLUMN ctpcp_mantouxtest varchar(9) NULL COMMENT '结核菌素试验标志',
  MODIFY COLUMN ctpcp_mentalflag varchar(9) NULL COMMENT '精神科执业标志',
  MODIFY COLUMN ctpcp_mobilephone varchar(765) NULL COMMENT 'MobilePhone',
  MODIFY COLUMN ctpcp_new varchar(9) NULL COMMENT '新入职标志',
  MODIFY COLUMN ctpcp_othername varchar(765) NULL COMMENT 'Other Name',
  MODIFY COLUMN ctpcp_pagerno varchar(45) NULL COMMENT 'Pager Number',
  MODIFY COLUMN ctpcp_practitionerflag1 varchar(9) NULL COMMENT '执业医师标志',
  MODIFY COLUMN ctpcp_prefconmethod varchar(765) NULL COMMENT '偏好联系方式',
  MODIFY COLUMN ctpcp_prefmailaddflad varchar(24) NULL COMMENT '偏好邮寄地址标志',
  MODIFY COLUMN ctpcp_prescribernumber varchar(765) NULL COMMENT '处方权编号',
  MODIFY COLUMN ctpcp_previous varchar(9) NULL COMMENT '前任人员标志',
  MODIFY COLUMN ctpcp_radiologist varchar(9) NULL COMMENT '放射科医生标志',
  MODIFY COLUMN ctpcp_referraldoctor_dr int(11) NULL COMMENT '转诊医生外键指针',
  MODIFY COLUMN ctpcp_respunit_dr int(11) NULL COMMENT '责任单元外键指针',
  MODIFY COLUMN ctpcp_smcno varchar(30) NULL COMMENT 'SMC号码',
  MODIFY COLUMN ctpcp_spec_dr int(11) NULL COMMENT '专长',
  MODIFY COLUMN ctpcp_specialistyn varchar(9) NULL COMMENT '是否专家标志',
  MODIFY COLUMN ctpcp_state_dr int(11) NULL COMMENT '国家',
  MODIFY COLUMN ctpcp_stname varchar(12288) NULL COMMENT '街道名字',
  MODIFY COLUMN ctpcp_subspec_dr int(11) NULL COMMENT '其它专长',
  MODIFY COLUMN ctpcp_surgeon varchar(9) NULL COMMENT '是外科医生',
  MODIFY COLUMN ctpcp_surname varchar(765) NULL COMMENT 'Surname',
  MODIFY COLUMN ctpcp_telh varchar(45) NULL COMMENT '电话号码',
  MODIFY COLUMN ctpcp_telo varchar(45) NULL COMMENT '电话号码',
  MODIFY COLUMN ctpcp_teloext varchar(12) NULL COMMENT '电话号码',
  MODIFY COLUMN ctpcp_textone varchar(765) NULL COMMENT '身份证号',
  MODIFY COLUMN ctpcp_texttwo varchar(765) NULL COMMENT '医护人员二类资质证件编号',
  MODIFY COLUMN ctpcp_title varchar(765) NULL COMMENT 'Title',
  MODIFY COLUMN ctpcp_title_dr int(11) NULL COMMENT '指向ct_title',
  MODIFY COLUMN ctpcp_unit varchar(300) NULL COMMENT '单元号',
  MODIFY COLUMN ctpcp_updatedate date NULL COMMENT '最后更新日期',
  MODIFY COLUMN ctpcp_updatetime datetime NULL COMMENT '最后更新时间',
  MODIFY COLUMN ctpcp_updateuser_dr int(11) NULL COMMENT '最后更新人',
  MODIFY COLUMN ctpcp_versiondate date NULL COMMENT '员工记录版本日期',
  MODIFY COLUMN ctpcp_versiondatetime varchar(765) NULL COMMENT '员工记录版本日期时间',
  MODIFY COLUMN ctpcp_versionnumber decimal(18, 4) NULL COMMENT '员工记录版本号',
  MODIFY COLUMN ctpcp_versionorigin_dr varchar(765) NULL COMMENT '版本来源外键指针',
  MODIFY COLUMN ctpcp_versiontime datetime NULL COMMENT '员工记录版本时间',
  MODIFY COLUMN ctpcp_zip_dr int(11) NULL COMMENT '邮编';

-- ---------- ods_his_ct_education ----------
-- 来源：已做工作表注释建议.xlsx 并入（2026-12-02）；本段语句 3 条
ALTER TABLE ods_his_ct_education
  MODIFY COLUMN edu_rowid bigint(20) NOT NULL COMMENT '标识号',
  MODIFY COLUMN edu_code varchar(45) NULL COMMENT '教育水平代码',
  MODIFY COLUMN edu_desc varchar(660) NULL COMMENT '教育水平描述';

-- ---------- ods_his_ct_hospital ----------
-- 来源：已做工作表注释建议.xlsx 并入（2026-12-02）；本段语句 36 条
ALTER TABLE ods_his_ct_hospital
  MODIFY COLUMN hosp_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN hosp_code varchar(45) NULL COMMENT '代码',
  MODIFY COLUMN hosp_desc varchar(660) NULL COMMENT '描述',
  MODIFY COLUMN hosp_billno_dr int(11) NULL COMMENT '票据编号规则外键',
  MODIFY COLUMN hosp_creditnoteno_dr int(11) NULL COMMENT '贷记单编号规则外键',
  MODIFY COLUMN hosp_usesamecounter varchar(9) NULL COMMENT '是否共用计数器标志位',
  MODIFY COLUMN hosp_trust_dr int(11) NULL COMMENT '医疗集团外键指针',
  MODIFY COLUMN hosp_nationalcode varchar(90) NULL COMMENT '医院国标编码',
  MODIFY COLUMN hosp_warnsameservicewnxdays decimal(18, 4) NULL COMMENT '重复服务预警间隔天数',
  MODIFY COLUMN hosp_datefrom date NULL COMMENT '启用日期',
  MODIFY COLUMN hosp_dateto date NULL COMMENT '停用日期',
  MODIFY COLUMN hosp_phone varchar(90) NULL COMMENT '电话号码',
  MODIFY COLUMN hosp_fax varchar(90) NULL COMMENT '医院传真号码',
  MODIFY COLUMN hosp_email varchar(300) NULL COMMENT '医院电子邮箱地址',
  MODIFY COLUMN hosp_medicaldirector varchar(765) NULL COMMENT '医务主任姓名',
  MODIFY COLUMN hosp_zipdr int(11) NULL COMMENT '医院邮政编码外键',
  MODIFY COLUMN hosp_state int(11) NULL COMMENT '医院所在省份代码',
  MODIFY COLUMN hosp_address varchar(690) NULL COMMENT '地址',
  MODIFY COLUMN hosp_city int(11) NULL COMMENT '医院所在城市代码',
  MODIFY COLUMN hosp_mandatoryrefhospital varchar(9) NULL COMMENT '是否有强制转诊的医院',
  MODIFY COLUMN hosp_logo varchar(90) NULL COMMENT '医院Logo图片路径',
  MODIFY COLUMN hosp_hospdrgcateg_dr int(11) NULL COMMENT '医院DRG类别外键',
  MODIFY COLUMN hosp_showappwtimeviolation varchar(9) NULL COMMENT '是否显示预约时段冲突提示',
  MODIFY COLUMN hosp_province_dr int(11) NULL COMMENT '省份外键指针',
  MODIFY COLUMN hosp_email1 varchar(300) NULL COMMENT '医院备用电子邮箱',
  MODIFY COLUMN hosp_island varchar(9) NULL COMMENT '是否岛屿医院标志位',
  MODIFY COLUMN hosp_applyvcfees varchar(9) NULL COMMENT '是否收取诊查费标志位',
  MODIFY COLUMN hosp_bankaccount varchar(90) NULL COMMENT '医院银行账号',
  MODIFY COLUMN hosp_tariff_dr int(11) NULL COMMENT '费率价表外键指针',
  MODIFY COLUMN hosp_faxserveremail varchar(150) NULL COMMENT '传真服务器邮箱地址',
  MODIFY COLUMN hosp_weekssuspensionreview decimal(18, 4) NULL COMMENT '停诊复查周期周数',
  MODIFY COLUMN hosp_daysforopdoffer decimal(18, 4) NULL COMMENT '门诊预约开放天数',
  MODIFY COLUMN hosp_daysforopletterresponse decimal(18, 4) NULL COMMENT '门诊预约回执天数',
  MODIFY COLUMN hosp_offersbeforeip_opwaitreset decimal(18, 4) NULL COMMENT '住院预约等待重置前次数',
  MODIFY COLUMN hosp_daysofferoutcomechange decimal(18, 4) NULL COMMENT '预约结果变更天数',
  MODIFY COLUMN hosp_billaddress string NULL COMMENT '医院账单邮寄地址';

-- ---------- ods_his_ct_loc ----------
-- 来源：已做工作表注释建议.xlsx 并入（2026-12-02）；本段语句 84 条
ALTER TABLE ods_his_ct_loc
  MODIFY COLUMN ctloc_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN ctloc_code varchar(300) NULL COMMENT '代码',
  MODIFY COLUMN ctloc_desc varchar(660) NULL COMMENT '描述',
  MODIFY COLUMN ctloc_glccc_dr int(11) NULL COMMENT '外键指针列',
  MODIFY COLUMN ctloc_password varchar(24) NULL COMMENT '科室访问密码',
  MODIFY COLUMN ctloc_wardflag varchar(9) NULL COMMENT '是否为病区',
  MODIFY COLUMN ctloc_cashier_dr int(11) NULL COMMENT '收费员外键指针',
  MODIFY COLUMN ctloc_starttime datetime NULL COMMENT '科室服务开始时间',
  MODIFY COLUMN ctloc_endtime datetime NULL COMMENT '科室服务结束时间',
  MODIFY COLUMN ctloc_ownqueflag varchar(9) NULL COMMENT '是否有独立检查队列',
  MODIFY COLUMN ctloc_recqueflag varchar(9) NULL COMMENT '是否接收外部转入队列病人',
  MODIFY COLUMN ctloc_type varchar(78) NULL COMMENT '科室类型',
  MODIFY COLUMN ctloc_activeflag varchar(9) NULL COMMENT '科室启用标志位',
  MODIFY COLUMN ctloc_disploc_dr int(11) NULL COMMENT '显示位置外键指针',
  MODIFY COLUMN ctloc_floor varchar(300) NULL COMMENT '科室地面',
  MODIFY COLUMN ctloc_laundry varchar(9) NULL COMMENT '是否启用被服洗衣业务',
  MODIFY COLUMN ctloc_dep_dr int(11) NULL COMMENT '外键指针列',
  MODIFY COLUMN ctloc_differentsexpatients varchar(45) NULL COMMENT 'Single Sex Ward',
  MODIFY COLUMN ctloc_index varchar(9) NULL COMMENT '界面展示排序索引',
  MODIFY COLUMN ctloc_hospital_dr int(11) NULL COMMENT '外键指针列',
  MODIFY COLUMN ctloc_executeconfirmation varchar(9) NULL COMMENT '操作执行是否需要二次确认弹窗',
  MODIFY COLUMN ctloc_dateactivefrom date NULL COMMENT '生效日期',
  MODIFY COLUMN ctloc_dateactiveto date NULL COMMENT '截止日期',
  MODIFY COLUMN ctloc_rehabilitativeflag varchar(9) NULL COMMENT '复原标志',
  MODIFY COLUMN ctloc_medicalrecordactive varchar(9) NULL COMMENT '在此科室病历可用',
  MODIFY COLUMN ctloc_defaultmrtype_dr int(11) NULL COMMENT '默认病案类型外键',
  MODIFY COLUMN ctloc_resultdelivery varchar(9) NULL COMMENT '收集',
  MODIFY COLUMN ctloc_respunit_dr int(11) NULL COMMENT '外键指针列',
  MODIFY COLUMN ctloc_patientagesexmix_dr int(11) NULL COMMENT '患者年龄性别构成外键',
  MODIFY COLUMN ctloc_intendclincareintensity_dr int(11) NULL COMMENT '时间',
  MODIFY COLUMN ctloc_broadpatientgroup_dr int(11) NULL COMMENT '宽泛患者群体外键',
  MODIFY COLUMN ctloc_weeklyavailindicator varchar(9) NULL COMMENT 'Weekly Availability',
  MODIFY COLUMN ctloc_openovernightindicator varchar(9) NULL COMMENT 'Open Overnight',
  MODIFY COLUMN ctloc_signiffacility_dr int(11) NULL COMMENT '专门设施外键指针',
  MODIFY COLUMN ctloc_notused varchar(765) NULL COMMENT '未使用保留字段',
  MODIFY COLUMN ctloc_extgroup_dr int(11) NULL COMMENT '外部组外键指针',
  MODIFY COLUMN ctloc_externalinfosystem varchar(51) NULL COMMENT '外部信息系统标识',
  MODIFY COLUMN ctloc_telephone varchar(765) NULL COMMENT 'Telephone',
  MODIFY COLUMN ctloc_telephoneext varchar(765) NULL COMMENT 'Ext.',
  MODIFY COLUMN ctloc_hl7orderslink varchar(90) NULL COMMENT 'HL7医嘱对接链接配置',
  MODIFY COLUMN ctloc_contactname varchar(765) NULL COMMENT 'ContactName',
  MODIFY COLUMN ctloc_floorplanquery varchar(45) NULL COMMENT '科室楼层平面图查询路径',
  MODIFY COLUMN ctloc_visithrfrom datetime NULL COMMENT '探视时段起始时间',
  MODIFY COLUMN ctloc_visithrto datetime NULL COMMENT '探视时段结束时间',
  MODIFY COLUMN ctloc_restperiodfrom datetime NULL COMMENT '休息时段起始时间',
  MODIFY COLUMN ctloc_restperiodto datetime NULL COMMENT '休息时段结束时间',
  MODIFY COLUMN ctloc_agefrom decimal(18, 4) NULL COMMENT '科室收治最小年龄',
  MODIFY COLUMN ctloc_ageto decimal(18, 4) NULL COMMENT '科室收治最大年龄',
  MODIFY COLUMN ctloc_nationcode varchar(765) NULL COMMENT '民族代码',
  MODIFY COLUMN ctloc_orderstorecloc varchar(54) NULL COMMENT '医嘱接收科室指针',
  MODIFY COLUMN ctloc_sendhl7messageon varchar(75) NULL COMMENT 'HL7消息发送开关',
  MODIFY COLUMN ctloc_departmentheaduserdr int(11) NULL COMMENT '科室主任员工外键',
  MODIFY COLUMN ctloc_pagerno varchar(765) NULL COMMENT '科室寻呼机号码',
  MODIFY COLUMN ctloc_email varchar(765) NULL COMMENT '科室电子邮箱',
  MODIFY COLUMN ctloc_fax varchar(765) NULL COMMENT '科室传真号码',
  MODIFY COLUMN ctloc_daysautogenerate decimal(18, 4) NULL COMMENT '记录自动生成天数',
  MODIFY COLUMN ctloc_mrrequestmovevalid varchar(9) NULL COMMENT '病历申请转科有效性标志',
  MODIFY COLUMN ctloc_snapflag varchar(9) NULL COMMENT '科室数据快照标志位',
  MODIFY COLUMN ctloc_multdaterangesvisithrs varchar(690) NULL COMMENT '多日期段探视时间配置',
  MODIFY COLUMN ctloc_mentalhealthunit varchar(9) NULL COMMENT '是否精神科病区标志位',
  MODIFY COLUMN ctloc_preferedoutlierward int(11) NULL COMMENT '首选外部病区指针',
  MODIFY COLUMN ctloc_wardsinglesex int(11) NULL COMMENT '病区单性别设置标志',
  MODIFY COLUMN ctloc_printlabelsurgmrrequest varchar(9) NULL COMMENT '是否打印手术病历申请标签',
  MODIFY COLUMN ctloc_inpatientunit varchar(9) NULL COMMENT '是否住院单元标志位',
  MODIFY COLUMN ctloc_outpatientunit varchar(9) NULL COMMENT '是否门诊单元标志位',
  MODIFY COLUMN ctloc_timesincelastappt decimal(18, 4) NULL COMMENT '距上次预约间隔时长',
  MODIFY COLUMN ctloc_period varchar(15) NULL COMMENT '科室服务周期类型',
  MODIFY COLUMN ctloc_dischsumnotrequired varchar(9) NULL COMMENT '是否无需出院小结标志',
  MODIFY COLUMN ctloc_natcodedatefrom date NULL COMMENT '民族代码生效日期',
  MODIFY COLUMN ctloc_natcodedateto date NULL COMMENT '民族代码截止日期',
  MODIFY COLUMN ctloc_signfacildatefrom date NULL COMMENT '签约机构生效日期',
  MODIFY COLUMN ctloc_signiffacildateto date NULL COMMENT '签约机构截止日期',
  MODIFY COLUMN ctloc_dischargelounge varchar(9) NULL COMMENT '是否设出院休息室标志位',
  MODIFY COLUMN ctloc_externalviewerlink varchar(765) NULL COMMENT '注释取结果位置和注意事项',
  MODIFY COLUMN ctloc_daystokeeprecord decimal(18, 4) NULL COMMENT '记录保留天数',
  MODIFY COLUMN ctloc_weekssuspensionreview decimal(18, 4) NULL COMMENT '停诊复查周期周数',
  MODIFY COLUMN ctloc_daysforopdoffer decimal(18, 4) NULL COMMENT '门诊预约开放天数',
  MODIFY COLUMN ctloc_daysforopletterresponse decimal(18, 4) NULL COMMENT '门诊预约回执天数',
  MODIFY COLUMN ctloc_offersbeforeip_opwaitreset decimal(18, 4) NULL COMMENT '住院预约等待重置前次数',
  MODIFY COLUMN ctloc_daysofferoutcomechange decimal(18, 4) NULL COMMENT '预约结果变更天数',
  MODIFY COLUMN ctloc_clinictype string NULL COMMENT '门诊类型代码',
  MODIFY COLUMN ctloc_allownocurelimit string NULL COMMENT '枚举值',
  MODIFY COLUMN ctloc_beinhospital varchar(150) NULL COMMENT '枚举值',
  MODIFY COLUMN ctloc_address string NULL COMMENT '外键指针列';

-- ---------- ods_his_ct_marital ----------
-- 来源：已做工作表注释建议.xlsx 并入（2026-12-02）；本段语句 4 条
ALTER TABLE ods_his_ct_marital
  MODIFY COLUMN ctmar_rowid bigint(20) NOT NULL COMMENT '标识号',
  MODIFY COLUMN ctmar_code varchar(45) NULL COMMENT '婚姻状态代码',
  MODIFY COLUMN ctmar_desc varchar(660) NULL COMMENT '婚姻状态名称',
  MODIFY COLUMN ctmar_prs2 varchar(90) NULL COMMENT 'PRS2';

-- ---------- ods_his_ct_occupation ----------
-- 来源：已做工作表注释建议.xlsx 并入（2026-12-02）；本段语句 3 条
ALTER TABLE ods_his_ct_occupation
  MODIFY COLUMN ctocc_rowid bigint(20) NOT NULL COMMENT '标识号',
  MODIFY COLUMN ctocc_code varchar(45) NULL COMMENT '职业代码',
  MODIFY COLUMN ctocc_desc varchar(660) NULL COMMENT '职业名称';

-- ---------- ods_his_ct_sex ----------
-- 来源：已做工作表注释建议.xlsx 并入（2026-12-02）；本段语句 3 条
ALTER TABLE ods_his_ct_sex
  MODIFY COLUMN ctsex_code varchar(45) NULL COMMENT '性别代码',
  MODIFY COLUMN ctsex_desc varchar(660) NULL COMMENT '性别名称',
  MODIFY COLUMN ctsex_groupercode varchar(30) NULL COMMENT '分组代码(ALL NULL)';

-- ============================================================
-- 2026-12-04 缺口字段注释补充 · 公共码表与机构（2 条）
-- 来源：ods_his缺口字段注释底稿_20261204.xlsx（绿/黄档；红档未落）
-- 说明：仅新增缺口列，未覆盖已有语句；执行权在 DBA
-- ============================================================

-- ---------- ods_his_ct_loc（1 条） ----------
ALTER TABLE ods_his_ct_loc
  MODIFY COLUMN ctloc_otc_dr int(11) NULL COMMENT '科室非处方指针';

-- ---------- ods_his_ss_user（1 条） ----------
ALTER TABLE ods_his_ss_user
  MODIFY COLUMN SSUSR_CareProv_DR varchar(765) NULL COMMENT '医护人员指针';
