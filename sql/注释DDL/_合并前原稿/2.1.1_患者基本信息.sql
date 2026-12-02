-- 2.1.1 患者基本信息 - 字段注释补充
-- 共 10 张表，112 个字段注释
-- (ALL NULL): 26 个，(Almost Null): 27 个
-- 生成时间: 2026-10-28

-- ods_his_ct_country
ALTER TABLE ods_his_ct_country
  MODIFY COLUMN CTCOU_Code varchar(135) COMMENT '国籍代码',
  MODIFY COLUMN CTCOU_Desc varchar(660) COMMENT '国籍名称',
  MODIFY COLUMN CTCOU_RowId bigint(20) COMMENT '主键',
  MODIFY COLUMN CTCOU_Active varchar(27) COMMENT '启用状态',
  MODIFY COLUMN CTCOU_DateActiveFrom date COMMENT '有效起始时间',
  MODIFY COLUMN CTCOU_DateActiveTo date COMMENT '有效终止时间 (Almost Null)';

-- ods_his_ct_marital
ALTER TABLE ods_his_ct_marital
  MODIFY COLUMN ctmar_datefrom date COMMENT '录入日期',
  MODIFY COLUMN ctmar_dateto date COMMENT '终止时间(ALL NULL)';

-- ods_his_ct_nation
ALTER TABLE ods_his_ct_nation
  MODIFY COLUMN CTNAT_Code varchar(135) COMMENT '民族代码',
  MODIFY COLUMN CTNAT_Desc varchar(660) COMMENT '民族名称',
  MODIFY COLUMN CTNAT_RowId bigint(20) COMMENT '主键';

-- ods_his_ct_occupation
ALTER TABLE ods_his_ct_occupation
  MODIFY COLUMN ctocc_datefrom date COMMENT '录入日期',
  MODIFY COLUMN ctocc_dateto date COMMENT '终止时间(ALL NULL)';

-- ods_his_ct_sex
ALTER TABLE ods_his_ct_sex
  MODIFY COLUMN ctsex_rowid bigint(20) COMMENT '主键',
  MODIFY COLUMN ctsex_datefrom date COMMENT '录入时间',
  MODIFY COLUMN ctsex_dateto date COMMENT '终止时间(ALL NULL)',
  MODIFY COLUMN ctsex_gender varchar(603) COMMENT '性别(ALL NULL)',
  MODIFY COLUMN ctsex_hl7code varchar(90) COMMENT 'HL7标准交换编码(ALL NULL)';

-- ods_his_ss_user
ALTER TABLE ods_his_ss_user
  MODIFY COLUMN SSUSR_RowId bigint(20) COMMENT '主键',
  MODIFY COLUMN SSUSR_Name varchar(120) COMMENT 'Name',
  MODIFY COLUMN SSUSR_DefaultDept_DR int(11) COMMENT '登陆科室',
  MODIFY COLUMN SSUSR_CTLAN_DR int(11) COMMENT '默认语言',
  MODIFY COLUMN SSUSR_LastPAADM_DR int(11) COMMENT 'Last PAADM (Almost Null)',
  MODIFY COLUMN SSUSR_LocList_DR int(11) COMMENT '科室列表指针 (ALL NULL)',
  MODIFY COLUMN SSUSR_DefaultARCIM_DR varchar(762) COMMENT '指向arc_itmmast主键 (ALL NULL)',
  MODIFY COLUMN SSUSR_DefRBDepartment_DR int(11) COMMENT '默认预约科室指针 (ALL NULL)',
  MODIFY COLUMN SSUSR_DefRBResource_DR varchar(765) COMMENT '默认预约资源指针 (ALL NULL)',
  MODIFY COLUMN SSUSR_StaffType_DR int(11) COMMENT '员工类型指针 (ALL NULL)',
  MODIFY COLUMN SSUSR_LastUpdateUser_DR int(11) COMMENT '最后更新人',
  MODIFY COLUMN SSUSR_Hospital_DR int(11) COMMENT '医院',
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

-- ods_his_ct_relation
ALTER TABLE ods_his_ct_relation
  MODIFY COLUMN CTRLT_RowId bigint(20) COMMENT '主键',
  MODIFY COLUMN CTRLT_Code varchar(135) COMMENT '代码',
  MODIFY COLUMN CTRLT_Desc varchar(660) COMMENT '名称',
  MODIFY COLUMN CTRLT_DateFrom date COMMENT '录入日期',
  MODIFY COLUMN CTRLT_DateTo date COMMENT '终止时间';

-- ods_his_ct_region
ALTER TABLE ods_his_ct_region
  MODIFY COLUMN CTRG_RowId bigint(20) COMMENT '主键',
  MODIFY COLUMN CTRG_Code varchar(135) COMMENT '代码',
  MODIFY COLUMN CTRG_Desc varchar(660) COMMENT '名称',
  MODIFY COLUMN CTRG_Country_DR int(11) COMMENT '指向country',
  MODIFY COLUMN CTRG_RcFlag varchar(27) COMMENT '是否作废 (ALL NULL)';

-- ods_his_ct_province
ALTER TABLE ods_his_ct_province
  MODIFY COLUMN PROV_RowId bigint(20) COMMENT '主键',
  MODIFY COLUMN PROV_Code varchar(135) COMMENT '代码',
  MODIFY COLUMN PROV_Desc varchar(660) COMMENT '名称',
  MODIFY COLUMN PROV_Region_DR int(11) COMMENT '外键指针（指向关RegionRowId）',
  MODIFY COLUMN PROV_DateFrom date COMMENT '录入日期',
  MODIFY COLUMN PROV_DateTo date COMMENT '终止时间(ALL NULL)',
  MODIFY COLUMN PROV_NationalCode varchar(90) COMMENT '国标代码 (ALL NULL)';

-- ods_his_ct_cityarea
ALTER TABLE ods_his_ct_cityarea
  MODIFY COLUMN citarea_rowid bigint(20) COMMENT '主键',
  MODIFY COLUMN citarea_code varchar(660) COMMENT '代码',
  MODIFY COLUMN citarea_desc varchar(660) COMMENT '名称',
  MODIFY COLUMN citarea_city_dr int(11) COMMENT '外键指针（指向关cityRowId）',
  MODIFY COLUMN citarea_datefrom date COMMENT '录入日期',
  MODIFY COLUMN citarea_dateto date COMMENT '终止时间(ALL NULL)',
  MODIFY COLUMN citarea_locality_dr int(11) COMMENT '外键指针（指向locality的RowId） (ALL NULL)';

-- ===== 以下为增量补充：建议注释为空但空值占比高的字段（纯尾注） =====

-- ods_his_ss_user（纯尾注补充）
ALTER TABLE ods_his_ss_user
  MODIFY COLUMN SSUSR_CTPCP_DR varchar(765) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_BillSequence_DR int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_DefRBService_DR int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_DefRefHosp_DR int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_EpisSubType_DR int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_DefAppointMeth_DR int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_Title_DR int(11) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_LastUpdateUserHosp_DR int(11) COMMENT '(Almost Null)',
  MODIFY COLUMN SSUSR_MarkInactiveUser_DR int(11) COMMENT '(ALL NULL)',
  MODIFY COLUMN SSUSR_CreatedBy_DR int(11) COMMENT '(ALL NULL)',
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