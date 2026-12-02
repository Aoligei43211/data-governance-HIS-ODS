-- ============================================================
-- 健康管理(HMC) · 注释 DDL
-- 说明：本文件是该分类下注释 DDL 的归位载体，后续增量按
--       docs/03_SQL编写标准.md 追加到本文件。
-- 包含表（25）：ods_his_dhc_hm_obaseinfo、ods_his_dhc_hm_cclasslevel、ods_his_dhc_hm_ccodetable、ods_his_dhc_hm_cevaluationdetail、ods_his_dhc_hm_cexpression、ods_his_dhc_hm_chumanclass、ods_his_dhc_hm_cmagazine、ods_his_dhc_hm_cmedicalstandards、ods_his_dhc_hm_cmedicaltips、ods_his_dhc_hm_cplainness、ods_his_dhc_hm_cqdoptions、ods_his_dhc_hm_cquestionnaire、ods_his_dhc_hm_cquestionsdetail、ods_his_dhc_hm_cscqlink、ods_his_dhc_hm_cserviceclass、ods_his_dhc_hm_csetting、ods_his_dhc_hm_oevaluationrecord、ods_his_dhc_hm_oqequestion、ods_his_dhchmcalias、ods_his_dhchmcqedlink、ods_his_dhchmcquestionsubject、ods_his_dhchmcsdlink、ods_his_dhchmoqevaluation、ods_his_dhchmoqmedicaltips、ods_his_dhchmoqresult
-- 列注释语句：249 条（范围内 249 + 范围外保留 0）
-- 归并来源：data/sheets/健康管理(HMC).csv（2026-12-02 人工审定回填全量重建）；范围外已做表原语句逐字保留
-- ============================================================

-- ---------- ods_his_dhc_hm_obaseinfo ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 32 条
ALTER TABLE ods_his_dhc_hm_obaseinfo
  MODIFY COLUMN BIDOB date NULL COMMENT '出生日期',
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN BICServiceClassDR int(11) NULL COMMENT '服务级别ID',
  MODIFY COLUMN BICSexDR int(11) NULL COMMENT '性别ID',
  MODIFY COLUMN BICode varchar(171) NULL COMMENT '人员编码',
  MODIFY COLUMN BIName varchar(450) NULL COMMENT '姓名',
  MODIFY COLUMN BIPAPMINo varchar(450) NULL COMMENT '登记号',
  MODIFY COLUMN BIAddUserDR int(11) NULL COMMENT '录入人ID (ALL NULL)',
  MODIFY COLUMN BIAddress varchar(450) NULL COMMENT '联系地址 (ALL NULL)',
  MODIFY COLUMN BICCertificateTypeDR int(11) NULL COMMENT '证件类型ID (ALL NULL)',
  MODIFY COLUMN BICEducationDR int(11) NULL COMMENT '学历ID (ALL NULL)',
  MODIFY COLUMN BICMaritalDR int(11) NULL COMMENT '婚姻状况ID (ALL NULL)',
  MODIFY COLUMN BICNationDR int(11) NULL COMMENT '民族ID (ALL NULL)',
  MODIFY COLUMN BICOccupationDR int(11) NULL COMMENT '职业ID (ALL NULL)',
  MODIFY COLUMN BICUserGroupDR int(11) NULL COMMENT '用户分组ID (ALL NULL)',
  MODIFY COLUMN BICUserTypeDR int(11) NULL COMMENT '人员类别ID (ALL NULL)',
  MODIFY COLUMN BICity varchar(450) NULL COMMENT '居住城市 (ALL NULL)',
  MODIFY COLUMN BICompany varchar(450) NULL COMMENT '所属公司 (ALL NULL)',
  MODIFY COLUMN BIDocDR int(11) NULL COMMENT '责任医生ID (ALL NULL)',
  MODIFY COLUMN BIEmail varchar(450) NULL COMMENT '电子邮箱 (ALL NULL)',
  MODIFY COLUMN BIHMDR int(11) NULL COMMENT '健康管理师ID (ALL NULL)',
  MODIFY COLUMN BIHospWebsite int(11) NULL COMMENT '网点ID (ALL NULL)',
  MODIFY COLUMN BIIDCard varchar(450) NULL COMMENT '身份证号 (ALL NULL)',
  MODIFY COLUMN BIInputCode varchar(450) NULL COMMENT '输入码 (ALL NULL)',
  MODIFY COLUMN BILocDR int(11) NULL COMMENT '所在科室ID (ALL NULL)',
  MODIFY COLUMN BIMobilePhone varchar(450) NULL COMMENT '手机号 (ALL NULL)',
  MODIFY COLUMN BIPassWord varchar(450) NULL COMMENT '密码 (ALL NULL)',
  MODIFY COLUMN BIPostCode varchar(450) NULL COMMENT '邮编 (ALL NULL)',
  MODIFY COLUMN BIRemark varchar(450) NULL COMMENT '预留备注 (ALL NULL)',
  MODIFY COLUMN BITel varchar(450) NULL COMMENT '联系电话 (ALL NULL)',
  MODIFY COLUMN BIAddDate date NULL COMMENT '录入日期 (ALL NULL)',
  MODIFY COLUMN BIAddTime datetime NULL COMMENT '录入时间 (ALL NULL)';

-- ---------- ods_his_dhc_hm_cclasslevel ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_hm_cclasslevel
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN CL_Code varchar(450) NULL COMMENT '分级编码',
  MODIFY COLUMN CL_Desc varchar(450) NULL COMMENT '分级描述',
  MODIFY COLUMN CL_ExpandCode varchar(450) NULL COMMENT '扩展编码',
  MODIFY COLUMN CL_Type varchar(450) NULL COMMENT '类型编码',
  MODIFY COLUMN CL_Active varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN CL_Remark varchar(1800) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_hm_ccodetable ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhc_hm_ccodetable
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN CT_Active varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN CT_Code varchar(450) NULL COMMENT '代码',
  MODIFY COLUMN CT_Default varchar(450) NULL COMMENT '是否默认',
  MODIFY COLUMN CT_Desc varchar(450) NULL COMMENT '描述',
  MODIFY COLUMN CT_ExpandCode varchar(450) NULL COMMENT '扩展编码',
  MODIFY COLUMN CT_Type varchar(450) NULL COMMENT '类型编码',
  MODIFY COLUMN CT_Remark varchar(1800) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_hm_cevaluationdetail ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 9 条
ALTER TABLE ods_his_dhc_hm_cevaluationdetail
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN ED_Active varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN ED_Code varchar(450) NULL COMMENT '评估项编码',
  MODIFY COLUMN ED_DataSource varchar(450) NULL COMMENT '数据来源',
  MODIFY COLUMN ED_Desc varchar(450) NULL COMMENT '评估项描述',
  MODIFY COLUMN ED_Sex varchar(450) NULL COMMENT '性别限定（全N）',
  MODIFY COLUMN ED_Type varchar(450) NULL COMMENT '类型',
  MODIFY COLUMN ED_Note varchar(450) NULL COMMENT '备用 (ALL NULL)',
  MODIFY COLUMN ED_Unit varchar(450) NULL COMMENT '单位 (ALL NULL)';

-- ---------- ods_his_dhc_hm_cexpression ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhc_hm_cexpression
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN EExpression string NULL COMMENT '表达式',
  MODIFY COLUMN EExpressionType varchar(450) NULL COMMENT '表达式类型（全E）',
  MODIFY COLUMN ERemark varchar(1800) NULL COMMENT '备注（人群分类说明）',
  MODIFY COLUMN ESex varchar(450) NULL COMMENT '性别限定',
  MODIFY COLUMN ESourceID varchar(450) NULL COMMENT '来源ID',
  MODIFY COLUMN EType varchar(450) NULL COMMENT '类型编码',
  MODIFY COLUMN ECQuestionnaireDR int(11) NULL COMMENT '问卷ID',
  MODIFY COLUMN EAgeMin int(11) NULL COMMENT '年龄下限 (ALL NULL)',
  MODIFY COLUMN EParameters varchar(1800) NULL COMMENT '参数 (ALL NULL)',
  MODIFY COLUMN EUnit varchar(1800) NULL COMMENT '单位 (ALL NULL)',
  MODIFY COLUMN EAgeMax int(11) NULL COMMENT '年龄上限 (ALL NULL)';

-- ---------- ods_his_dhc_hm_chumanclass ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhc_hm_chumanclass
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN HC_Active varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN HC_Code varchar(450) NULL COMMENT '分类编码',
  MODIFY COLUMN HC_Desc varchar(450) NULL COMMENT '分类描述',
  MODIFY COLUMN HC_ExpandCode varchar(450) NULL COMMENT '扩展编码',
  MODIFY COLUMN HC_Type varchar(450) NULL COMMENT '类型编码',
  MODIFY COLUMN HC_Remark varchar(1800) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN HC_Months int(11) NULL COMMENT '月数 (ALL NULL)';

-- ---------- ods_his_dhc_hm_cmagazine ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 9 条
ALTER TABLE ods_his_dhc_hm_cmagazine
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN MActive varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN MCode varchar(450) NULL COMMENT '杂志编码',
  MODIFY COLUMN MDesc varchar(270) NULL COMMENT '杂志名称',
  MODIFY COLUMN MLink varchar(450) NULL COMMENT '杂志链接',
  MODIFY COLUMN MPeriodical varchar(90) NULL COMMENT '期别',
  MODIFY COLUMN MSummary varchar(1800) NULL COMMENT '杂志简介',
  MODIFY COLUMN MRemark varchar(1800) NULL COMMENT '备注',
  MODIFY COLUMN MPublishDate date NULL COMMENT '发布日期';

-- ---------- ods_his_dhc_hm_cmedicalstandards ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_hm_cmedicalstandards
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID（全1）',
  MODIFY COLUMN MSActive varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN MSCode varchar(450) NULL COMMENT '编码（全01）',
  MODIFY COLUMN MSDesc varchar(450) NULL COMMENT '描述（全血压高）',
  MODIFY COLUMN MSNatureValue varchar(450) NULL COMMENT '是否正常值（全Y）',
  MODIFY COLUMN MSRemark varchar(1800) NULL COMMENT '备注阈值（全80）';

-- ---------- ods_his_dhc_hm_cmedicaltips ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_hm_cmedicaltips
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN MTActive varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN MTCode varchar(360) NULL COMMENT '编码',
  MODIFY COLUMN MTDesc varchar(450) NULL COMMENT '描述',
  MODIFY COLUMN MTRemark varchar(1800) NULL COMMENT '备注',
  MODIFY COLUMN MTDetail string NULL COMMENT '提示内容 (ALL NULL)';

-- ---------- ods_his_dhc_hm_cplainness ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_hm_cplainness
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN P_Active varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN P_Code varchar(450) NULL COMMENT '编码',
  MODIFY COLUMN P_Desc varchar(450) NULL COMMENT '描述',
  MODIFY COLUMN P_Type varchar(450) NULL COMMENT '类型编码',
  MODIFY COLUMN P_ExpandCode varchar(450) NULL COMMENT '扩展编码 (ALL NULL)',
  MODIFY COLUMN P_Remark varchar(450) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_hm_cqdoptions ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_dhc_hm_cqdoptions
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN QDO_Active varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN QDO_Class varchar(450) NULL COMMENT '选项级别',
  MODIFY COLUMN QDO_Default varchar(450) NULL COMMENT '是否默认值',
  MODIFY COLUMN QDO_Desc varchar(450) NULL COMMENT '选项描述',
  MODIFY COLUMN QDO_Order int(11) NULL COMMENT '顺序',
  MODIFY COLUMN QDO_Sex varchar(450) NULL COMMENT '性别限定（全N）',
  MODIFY COLUMN QDOParRef int(11) NULL COMMENT '父引用ID',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN QDO_Note varchar(450) NULL COMMENT '备用 (ALL NULL)';

-- ---------- ods_his_dhc_hm_cquestionnaire ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_hm_cquestionnaire
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN Q_Active varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN Q_Code varchar(450) NULL COMMENT '问卷编码',
  MODIFY COLUMN Q_Desc varchar(450) NULL COMMENT '问卷描述',
  MODIFY COLUMN Q_Remark varchar(1800) NULL COMMENT '备注',
  MODIFY COLUMN Q_Type varchar(450) NULL COMMENT '问卷类型（全HM）';

-- ---------- ods_his_dhc_hm_cquestionsdetail ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 13 条
ALTER TABLE ods_his_dhc_hm_cquestionsdetail
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN QD_Active varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN QD_Code varchar(450) NULL COMMENT '问题编码',
  MODIFY COLUMN QD_Desc varchar(450) NULL COMMENT '问题描述',
  MODIFY COLUMN QD_ElementNum int(11) NULL COMMENT '单行显示数量',
  MODIFY COLUMN QD_LinkCode varchar(450) NULL COMMENT '关联体检结果编码',
  MODIFY COLUMN QD_Required varchar(450) NULL COMMENT '是否必填',
  MODIFY COLUMN QD_Sex varchar(450) NULL COMMENT '性别限定',
  MODIFY COLUMN QD_Type varchar(450) NULL COMMENT '项目类型',
  MODIFY COLUMN QD_Unit varchar(450) NULL COMMENT '单位',
  MODIFY COLUMN QD_Note varchar(450) NULL COMMENT '备用字段 (ALL NULL)',
  MODIFY COLUMN QD_Remark varchar(1800) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN QD_NoteType varchar(450) NULL COMMENT '备注类型 (ALL NULL)';

-- ---------- ods_his_dhc_hm_cscqlink ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhc_hm_cscqlink
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN SCQLCQuestionnaireDR int(11) NULL COMMENT '问卷ID',
  MODIFY COLUMN SCQLOrder int(11) NULL COMMENT '顺序',
  MODIFY COLUMN SCQLParRef int(11) NULL COMMENT '父引用ID',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN SCQLRemark varchar(1800) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_hm_cserviceclass ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_hm_cserviceclass
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN SCActive varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN SCCode varchar(450) NULL COMMENT '服务级别编码',
  MODIFY COLUMN SCDesc varchar(450) NULL COMMENT '服务级别描述',
  MODIFY COLUMN SCPrice double NULL COMMENT '建议价格 (ALL NULL)',
  MODIFY COLUMN SCRemark varchar(1800) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN SCMonths int(11) NULL COMMENT '随访间隔月数 (ALL NULL)';

-- ---------- ods_his_dhc_hm_csetting ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhc_hm_csetting
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN STable varchar(450) NULL COMMENT '配置表名',
  MODIFY COLUMN STypeCode varchar(450) NULL COMMENT '类型编码',
  MODIFY COLUMN S_Code varchar(450) NULL COMMENT '配置编码',
  MODIFY COLUMN S_Order int(11) NULL COMMENT '顺序',
  MODIFY COLUMN S_Remark varchar(450) NULL COMMENT '配置项描述',
  MODIFY COLUMN S_Value varchar(450) NULL COMMENT '配置值';

-- ---------- ods_his_dhc_hm_oevaluationrecord ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 13 条
ALTER TABLE ods_his_dhc_hm_oevaluationrecord
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN QAddDate date NULL COMMENT '添加日期',
  MODIFY COLUMN QAddTime datetime NULL COMMENT '添加时间',
  MODIFY COLUMN QAddUserDR int(11) NULL COMMENT '添加人ID',
  MODIFY COLUMN QCEducationDR int(11) NULL COMMENT '学历ID（全12）',
  MODIFY COLUMN QCMaritalDR int(11) NULL COMMENT '婚姻状况ID（全3）',
  MODIFY COLUMN QOBaseInfoDR int(11) NULL COMMENT '患者档案ID',
  MODIFY COLUMN QPostCode varchar(450) NULL COMMENT '邮编（全100010）',
  MODIFY COLUMN QCServiceClassDR int(11) NULL COMMENT '服务级别ID',
  MODIFY COLUMN QCOccupationDR int(11) NULL COMMENT '职业ID (ALL NULL)',
  MODIFY COLUMN QDocDR int(11) NULL COMMENT '责任医生ID (ALL NULL)',
  MODIFY COLUMN QHMDR int(11) NULL COMMENT '健康管理师ID (ALL NULL)',
  MODIFY COLUMN QRemark varchar(1800) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhc_hm_oqequestion ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 23 条
ALTER TABLE ods_his_dhc_hm_oqequestion
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN QEQAddDate date NULL COMMENT '添加日期',
  MODIFY COLUMN QEQAddTime datetime NULL COMMENT '添加时间',
  MODIFY COLUMN QEQAddUserDR int(11) NULL COMMENT '添加人ID',
  MODIFY COLUMN QEQCHumanClassDR int(11) NULL COMMENT '人员分类ID (Almost NULL)',
  MODIFY COLUMN QEQCQuestionnaireDR int(11) NULL COMMENT '问卷ID',
  MODIFY COLUMN QEQStatus varchar(450) NULL COMMENT '状态',
  MODIFY COLUMN QEQSubmitUserType varchar(450) NULL COMMENT '问卷提交人类型（全U）',
  MODIFY COLUMN QEQParRef int(11) NULL COMMENT '父引用ID',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN QEQESubmitDate date NULL COMMENT '评估提交日期 (ALL NULL)',
  MODIFY COLUMN QEQESubmitTime datetime NULL COMMENT '评估提交时间 (ALL NULL)',
  MODIFY COLUMN QEQESubmitUserDR int(11) NULL COMMENT '评估提交人ID (ALL NULL)',
  MODIFY COLUMN QEQPrintDate date NULL COMMENT '打印日期 (ALL NULL)',
  MODIFY COLUMN QEQPrintTime datetime NULL COMMENT '打印时间 (ALL NULL)',
  MODIFY COLUMN QEQPrintUserDR int(11) NULL COMMENT '打印人ID (ALL NULL)',
  MODIFY COLUMN QEQRemark varchar(1800) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN QEQSubmitDate date NULL COMMENT '问卷提交日期 (ALL NULL)',
  MODIFY COLUMN QEQSubmitTime datetime NULL COMMENT '问卷提交时间 (ALL NULL)',
  MODIFY COLUMN QEQSubmitUserDR varchar(450) NULL COMMENT '问卷提交人ID (ALL NULL)',
  MODIFY COLUMN QEQTipsSubmitDate date NULL COMMENT '提示提交日期 (ALL NULL)',
  MODIFY COLUMN QEQTipsSubmitTime datetime NULL COMMENT '提示提交时间 (ALL NULL)',
  MODIFY COLUMN QEQTipsSubmitUserDR int(11) NULL COMMENT '提示提交人ID (ALL NULL)';

-- ---------- ods_his_dhchmcalias ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_dhchmcalias
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN ASourceID varchar(450) NULL COMMENT '来源ID',
  MODIFY COLUMN AType varchar(450) NULL COMMENT '类型编码',
  MODIFY COLUMN AValue varchar(450) NULL COMMENT '拼音别名';

-- ---------- ods_his_dhchmcqedlink ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhchmcqedlink
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN QEDL_Active varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN QEDL_CalculateOrder int(11) NULL COMMENT '计算顺序',
  MODIFY COLUMN QEDLEvaluationDetailDR int(11) NULL COMMENT '评估明细ID',
  MODIFY COLUMN QEDL_Order int(11) NULL COMMENT '顺序',
  MODIFY COLUMN QEDLParRef int(11) NULL COMMENT '父引用ID',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN QEDL_Note varchar(450) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhchmcquestionsubject ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhchmcquestionsubject
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN QS_Active varchar(450) NULL COMMENT '激活标志（全Y）',
  MODIFY COLUMN QS_Code varchar(450) NULL COMMENT '主题编码',
  MODIFY COLUMN QS_Desc varchar(450) NULL COMMENT '主题描述',
  MODIFY COLUMN QSOrder int(11) NULL COMMENT '主题顺序',
  MODIFY COLUMN QS_Remark varchar(1800) NULL COMMENT '备注（全个人基本资料）',
  MODIFY COLUMN QSParRef int(11) NULL COMMENT '父引用ID',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号';

-- ---------- ods_his_dhchmcsdlink ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhchmcsdlink
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN SDL_Active varchar(450) NULL COMMENT '激活标志',
  MODIFY COLUMN SDL_Order int(11) NULL COMMENT '顺序',
  MODIFY COLUMN SDLQuestionsDetailDR int(11) NULL COMMENT '问题明细ID',
  MODIFY COLUMN SDLParRef varchar(2286) NULL COMMENT '父引用ID',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN SDL_Note varchar(450) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhchmoqevaluation ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_dhchmoqevaluation
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN QECEvaluationDetailDR int(11) NULL COMMENT '评估内容ID',
  MODIFY COLUMN QEResult varchar(450) NULL COMMENT '评估结果',
  MODIFY COLUMN QECalculateOrder int(11) NULL COMMENT '计算顺序',
  MODIFY COLUMN QEParRef varchar(2286) NULL COMMENT '父引用ID',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN QERemark varchar(1800) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN QEUpdateDate date NULL COMMENT '更新日期 (ALL NULL)',
  MODIFY COLUMN QEUpdateTime datetime NULL COMMENT '更新时间 (ALL NULL)',
  MODIFY COLUMN QEUpdateUsr int(11) NULL COMMENT '更新人ID (ALL NULL)';

-- ---------- ods_his_dhchmoqmedicaltips ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 11 条
ALTER TABLE ods_his_dhchmoqmedicaltips
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN QMTCMedicalTipsDR int(11) NULL COMMENT '健康提示ID',
  MODIFY COLUMN QMTDesc varchar(450) NULL COMMENT '健康提示描述',
  MODIFY COLUMN QMTType varchar(450) NULL COMMENT '提示类型',
  MODIFY COLUMN QMTUpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN QMTUpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN QMTUpdateUsr int(11) NULL COMMENT '更新人ID（全507）',
  MODIFY COLUMN QMTParRef varchar(2286) NULL COMMENT '父引用ID',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN QMTDetail varchar(2295) NULL COMMENT '提示内容 (ALL NULL)',
  MODIFY COLUMN QMTRemark varchar(1800) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhchmoqresult ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhchmoqresult
  MODIFY COLUMN ID varchar(2286) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN QRCQDOptionsDR varchar(2286) NULL COMMENT '选项ID',
  MODIFY COLUMN QRCQuestionsDetailDR int(11) NULL COMMENT '问题明细ID',
  MODIFY COLUMN QRResult varchar(450) NULL COMMENT '结果值',
  MODIFY COLUMN QRUpdateDate date NULL COMMENT '更新日期',
  MODIFY COLUMN QRUpdateTime datetime NULL COMMENT '更新时间',
  MODIFY COLUMN QRUpdateUsr varchar(450) NULL COMMENT '更新人ID',
  MODIFY COLUMN QRQuestionSubjectDR varchar(2286) NULL COMMENT '问题主题ID',
  MODIFY COLUMN QRParRef varchar(2286) NULL COMMENT '父引用ID',
  MODIFY COLUMN childsub int(11) NULL COMMENT '子序号',
  MODIFY COLUMN QRRemark varchar(4608) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN QRUpdateType varchar(450) NULL COMMENT '更新类型 (ALL NULL)';
