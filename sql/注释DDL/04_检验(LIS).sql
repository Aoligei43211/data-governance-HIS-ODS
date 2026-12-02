-- ============================================================
-- 检验(LIS) · 注释 DDL
-- 说明：本文件是该分类下注释 DDL 的归位载体，后续增量按
--       docs/03_SQL编写标准.md 追加到本文件。
-- 包含表（31）：ods_his_bt_admissiontype、ods_his_bt_department、ods_his_bt_diseasetype、ods_his_bt_doctor、ods_his_bt_locationclass、ods_his_bt_positiontitle、ods_his_bt_sensitivity、ods_his_bt_testsetlayout、ods_his_bt_ward、ods_his_rp_visitnumberrepmidressen、ods_his_bt_antibiotics、ods_his_bt_disease、ods_his_bt_hospital、ods_his_bt_location、ods_his_bt_specimen、ods_his_bt_testcode、ods_his_bt_testset、ods_his_bt_workgroup、ods_his_dhc_antcvreport、ods_his_dhc_antcvreporttrans、ods_his_mc_processrecord、ods_his_rp_visitnumber、ods_his_rp_visitnumberpanicreport、ods_his_rp_visitnumberrecord、ods_his_rp_visitnumberrepmid、ods_his_rp_visitnumberrepmidres、ods_his_rp_visitnumberreport、ods_his_rp_visitnumberreportimage、ods_his_rp_visitnumberreportressen、ods_his_rp_visitnumberreportresult、ods_his_rp_visitnumbertestset
-- 列注释语句：570 条（范围内 570 + 范围外保留 0）
-- 归并来源：data/sheets/检验(LIS).csv（2026-12-02 人工审定回填全量重建）；范围外已做表原语句逐字保留
-- ============================================================

-- ---------- ods_his_bt_admissiontype ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_bt_admissiontype
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(30) NOT NULL COMMENT '入院类型代码',
  MODIFY COLUMN cname varchar(120) NULL COMMENT '入院类型名称',
  MODIFY COLUMN admtype varchar(3) NULL COMMENT '入院类型',
  MODIFY COLUMN hiscode varchar(60) NULL COMMENT 'HIS编码';

-- ---------- ods_his_bt_department ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_bt_department
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(30) NULL COMMENT '科室代码',
  MODIFY COLUMN cname varchar(120) NULL COMMENT '科室名称',
  MODIFY COLUMN hospitaldr int(11) NULL COMMENT '医院指针（全1）',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序号',
  MODIFY COLUMN active tinyint(4) NULL COMMENT '启用标志（全1）';

-- ---------- ods_his_bt_diseasetype ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_bt_diseasetype
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(30) NULL COMMENT '疾病类型代码',
  MODIFY COLUMN cname varchar(300) NULL COMMENT '疾病类型名称',
  MODIFY COLUMN type int(11) NULL COMMENT '类型（全1）',
  MODIFY COLUMN scode varchar(60) NULL COMMENT '简码',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序号';

-- ---------- ods_his_bt_doctor ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 9 条
ALTER TABLE ods_his_bt_doctor
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(30) NULL COMMENT '医生代码',
  MODIFY COLUMN cname varchar(120) NULL COMMENT '医生姓名',
  MODIFY COLUMN hospitaldr int(11) NULL COMMENT '医院指针',
  MODIFY COLUMN positiontitledr int(11) NULL COMMENT '职称指针',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序号（全999） (Almost NULL)',
  MODIFY COLUMN active tinyint(4) NULL COMMENT '启用标志（全1）',
  MODIFY COLUMN hiscode varchar(60) NULL COMMENT 'HIS编码 (ALL NULL)',
  MODIFY COLUMN telephone varchar(60) NULL COMMENT '电话 (ALL NULL)';

-- ---------- ods_his_bt_locationclass ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 5 条
ALTER TABLE ods_his_bt_locationclass
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(30) NULL COMMENT '地点分类代码',
  MODIFY COLUMN cname varchar(60) NULL COMMENT '地点分类名称',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序号',
  MODIFY COLUMN active tinyint(4) NULL COMMENT '启用标志（全1）';

-- ---------- ods_his_bt_positiontitle ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_bt_positiontitle
  MODIFY COLUMN RowID bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN Code varchar(30) NULL COMMENT '职称代码',
  MODIFY COLUMN CName varchar(120) NULL COMMENT '职称名称',
  MODIFY COLUMN Volumn decimal(18, 4) NULL COMMENT '容量',
  MODIFY COLUMN Sequence int(11) NULL COMMENT '排序号（全1）',
  MODIFY COLUMN Active tinyint(4) NULL COMMENT '启用标志（全1）';

-- ---------- ods_his_bt_sensitivity ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_bt_sensitivity
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(90) NULL COMMENT '药敏代码',
  MODIFY COLUMN cname varchar(180) NULL COMMENT '药敏名称',
  MODIFY COLUMN resulttype varchar(9) NULL COMMENT '结果类型',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序号',
  MODIFY COLUMN active tinyint(4) NULL COMMENT '启用标志（全1）';

-- ---------- ods_his_bt_testsetlayout ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 9 条
ALTER TABLE ods_his_bt_testsetlayout
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN testsetdr int(11) NOT NULL COMMENT '检验套组指针',
  MODIFY COLUMN workgroupdr int(11) NOT NULL COMMENT '工作组指针',
  MODIFY COLUMN testcodedr int(11) NOT NULL COMMENT '检验项目指针',
  MODIFY COLUMN allowed tinyint(4) NULL COMMENT '允许（全0）',
  MODIFY COLUMN isreport tinyint(4) NULL COMMENT '报告标志（全0）',
  MODIFY COLUMN ismandatory tinyint(4) NULL COMMENT '必填标志',
  MODIFY COLUMN defresult varchar(120) NULL COMMENT '默认结果',
  MODIFY COLUMN defmidresult varchar(120) NULL COMMENT '默认中间结果 (ALL NULL)';

-- ---------- ods_his_bt_ward ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_bt_ward
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(90) NULL COMMENT '病区代码',
  MODIFY COLUMN cname varchar(360) NULL COMMENT '病区名称',
  MODIFY COLUMN hiscode varchar(180) NULL COMMENT 'HIS编码',
  MODIFY COLUMN locationdr int(11) NULL COMMENT '地点指针',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序号',
  MODIFY COLUMN active tinyint(4) NULL COMMENT '启用标志',
  MODIFY COLUMN phoneno varchar(180) NULL COMMENT '电话 (ALL NULL)';

-- ---------- ods_his_rp_visitnumberrepmidressen ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_rp_visitnumberrepmidressen
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN visitnumberrepmidresdr int(11) NULL COMMENT '就诊用药指针',
  MODIFY COLUMN antibioticsdr int(11) NULL COMMENT '抗菌药指针',
  MODIFY COLUMN senmethod varchar(9) NULL COMMENT '药敏方法',
  MODIFY COLUMN senvalue varchar(180) NULL COMMENT '药敏值',
  MODIFY COLUMN sensitivitydr int(11) NULL COMMENT '药敏指针',
  MODIFY COLUMN iranges varchar(180) NULL COMMENT '中间范围',
  MODIFY COLUMN sranges varchar(180) NULL COMMENT '标准范围',
  MODIFY COLUMN rranges varchar(180) NULL COMMENT '耐药范围',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序号（全0）';

-- ---------- ods_his_bt_antibiotics ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 22 条
ALTER TABLE ods_his_bt_antibiotics
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(90) NULL COMMENT '抗生素代码',
  MODIFY COLUMN cname varchar(450) NULL COMMENT '中文名称',
  MODIFY COLUMN ename varchar(450) NULL COMMENT '英文名称',
  MODIFY COLUMN sname varchar(180) NULL COMMENT '短名称',
  MODIFY COLUMN wcode varchar(90) NULL COMMENT 'WHONET代码',
  MODIFY COLUMN whond varchar(90) NULL COMMENT 'WHONET 纸片扩散法药敏代码',
  MODIFY COLUMN whonm varchar(90) NULL COMMENT 'WHONET 最低抑菌浓度',
  MODIFY COLUMN potency varchar(180) NULL COMMENT '药敏纸片含量（μg）',
  MODIFY COLUMN dosage1 varchar(450) NULL COMMENT '用法1 (Almost NULL)',
  MODIFY COLUMN surem1 varchar(450) NULL COMMENT '血清浓度1 (Almost NULL)',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序',
  MODIFY COLUMN active tinyint(4) NULL COMMENT '启用标志',
  MODIFY COLUMN antibioticskinddr int(11) NULL COMMENT '抗生素种类 (Almost NULL)指针',
  MODIFY COLUMN whone varchar(90) NULL COMMENT 'WHONET预留 (ALL NULL)',
  MODIFY COLUMN urine1 varchar(450) NULL COMMENT '尿液浓度1 (ALL NULL)',
  MODIFY COLUMN dosage2 varchar(450) NULL COMMENT '用法2 (ALL NULL)',
  MODIFY COLUMN surem2 varchar(450) NULL COMMENT '血清浓度2 (ALL NULL)',
  MODIFY COLUMN urine2 varchar(450) NULL COMMENT '尿液浓度2 (ALL NULL)',
  MODIFY COLUMN antibioticsclassdr int(11) NULL COMMENT '抗生素分类 (ALL NULL)指针',
  MODIFY COLUMN antibioticsgroupdr int(11) NULL COMMENT '抗生素组 (ALL NULL)指针',
  MODIFY COLUMN fitmethod varchar(9) NULL COMMENT '适配方法 (ALL NULL)';

-- ---------- ods_his_bt_disease ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 14 条
ALTER TABLE ods_his_bt_disease
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(60) NULL COMMENT '疾病代码',
  MODIFY COLUMN codeclass varchar(3) NULL COMMENT '代码分类',
  MODIFY COLUMN cname varchar(180) NULL COMMENT '中文名称',
  MODIFY COLUMN lname varchar(300) NULL COMMENT '长名称 (ALL NULL)',
  MODIFY COLUMN serious tinyint(4) NULL COMMENT '严重标志（全0） (Almost NULL)',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序',
  MODIFY COLUMN active tinyint(4) NULL COMMENT '启用标志（全1）',
  MODIFY COLUMN diseasetypedr int(11) NULL COMMENT '疾病类型 (ALL NULL)指针',
  MODIFY COLUMN ename varchar(150) NULL COMMENT '英文名称 (ALL NULL)',
  MODIFY COLUMN speciesdr int(11) NULL COMMENT '人群类型 (ALL NULL)指针',
  MODIFY COLUMN agelow decimal(18, 4) NULL COMMENT '年龄下限 (ALL NULL)',
  MODIFY COLUMN agehigh decimal(18, 4) NULL COMMENT '年龄上限 (ALL NULL)',
  MODIFY COLUMN rudiseasedr int(11) NULL COMMENT '疾病 (ALL NULL)指针';

-- ---------- ods_his_bt_hospital ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 13 条
ALTER TABLE ods_his_bt_hospital
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(60) NULL COMMENT '医院代码',
  MODIFY COLUMN cname varchar(60) NULL COMMENT '中文名称',
  MODIFY COLUMN fulldesc varchar(120) NULL COMMENT '全称',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序',
  MODIFY COLUMN active tinyint(4) NULL COMMENT '启用标志',
  MODIFY COLUMN hospitaldr int(11) NULL COMMENT '医院指针',
  MODIFY COLUMN tchospitaldr int(11) NULL COMMENT 'TC医院指针',
  MODIFY COLUMN address varchar(180) NULL COMMENT '地址 (ALL NULL)',
  MODIFY COLUMN telephone varchar(60) NULL COMMENT '电话 (ALL NULL)',
  MODIFY COLUMN hospitalno varchar(60) NULL COMMENT '医院编号 (ALL NULL)',
  MODIFY COLUMN rank varchar(6) NULL COMMENT '等级 (ALL NULL)',
  MODIFY COLUMN remark varchar(90) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_bt_location ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 13 条
ALTER TABLE ods_his_bt_location
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(90) NULL COMMENT '科室代码',
  MODIFY COLUMN cname varchar(120) NULL COMMENT '中文名称',
  MODIFY COLUMN hospitaldr int(11) NULL COMMENT '医院指针',
  MODIFY COLUMN hiscode varchar(90) NULL COMMENT 'HIS代码',
  MODIFY COLUMN wcode varchar(30) NULL COMMENT 'WHONET代码',
  MODIFY COLUMN locationtypedr int(11) NULL COMMENT '科室类型指针',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序（全0）',
  MODIFY COLUMN active tinyint(4) NULL COMMENT '启用标志',
  MODIFY COLUMN whonettype varchar(60) NULL COMMENT 'WHONET类型',
  MODIFY COLUMN leader varchar(60) NULL COMMENT '负责人 (ALL NULL)',
  MODIFY COLUMN telephone varchar(300) NULL COMMENT '电话 (ALL NULL)',
  MODIFY COLUMN locationtypewhonetdr int(11) NULL COMMENT '科室类型WHONET (ALL NULL)指针';

-- ---------- ods_his_bt_specimen ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 14 条
ALTER TABLE ods_his_bt_specimen
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(90) NULL COMMENT '标本代码',
  MODIFY COLUMN iname varchar(360) NULL COMMENT '标本名称',
  MODIFY COLUMN xname varchar(360) NULL COMMENT '别名',
  MODIFY COLUMN ename varchar(180) NULL COMMENT '英文名称',
  MODIFY COLUMN hospitaldr int(11) NULL COMMENT '医院指针',
  MODIFY COLUMN wcode varchar(90) NULL COMMENT 'WHONET代码',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序',
  MODIFY COLUMN active tinyint(4) NULL COMMENT '启用标志（全1）',
  MODIFY COLUMN whonettype string NULL COMMENT 'WHONET类型',
  MODIFY COLUMN specimentype string NULL COMMENT '标本类型',
  MODIFY COLUMN hiscode varchar(180) NULL COMMENT 'HIS代码 (ALL NULL)',
  MODIFY COLUMN specimengroupdr int(11) NULL COMMENT '标本组 (ALL NULL)指针',
  MODIFY COLUMN collectprompt string NULL COMMENT '采集提示 (ALL NULL)';

-- ---------- ods_his_bt_testcode ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 37 条
ALTER TABLE ods_his_bt_testcode
  MODIFY COLUMN RowID bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN Code varchar(180) NULL COMMENT '项目代码',
  MODIFY COLUMN CName varchar(450) NULL COMMENT '中文名称',
  MODIFY COLUMN HospitalDR int(11) NULL COMMENT '医院指针（全1）',
  MODIFY COLUMN LName varchar(900) NULL COMMENT '长名称',
  MODIFY COLUMN EName varchar(270) NULL COMMENT '英文名称',
  MODIFY COLUMN Synonym varchar(270) NULL COMMENT '同义词',
  MODIFY COLUMN Units varchar(450) NULL COMMENT '单位',
  MODIFY COLUMN ResultFormat varchar(18) NULL COMMENT '结果格式',
  MODIFY COLUMN Precision int(11) NULL COMMENT '精度',
  MODIFY COLUMN TestMethodDR int(11) NULL COMMENT '检验方法指针',
  MODIFY COLUMN IsCalculate tinyint(4) NULL COMMENT '计算项标志',
  MODIFY COLUMN LonicCode varchar(90) NULL COMMENT 'LOINC代码（全RH） (Almost NULL)',
  MODIFY COLUMN SCode varchar(90) NULL COMMENT '短代码 (Almost NULL)',
  MODIFY COLUMN HISCode varchar(180) NULL COMMENT 'HIS代码（全AB170） (Almost NULL)',
  MODIFY COLUMN ClinicalSignifyL varchar(900) NULL COMMENT '临床意义（长）（全 血清β-HB测定主要用于酮中毒的鉴别诊断和对这类病人的跟踪监护） (Almost NULL)',
  MODIFY COLUMN PrintOrder int(11) NULL COMMENT '打印顺序',
  MODIFY COLUMN Sequence int(11) NULL COMMENT '排序',
  MODIFY COLUMN Active tinyint(4) NULL COMMENT '启用标志',
  MODIFY COLUMN CalculateFormula varchar(4500) NULL COMMENT '计算公式',
  MODIFY COLUMN RefRanges varchar(4500) NULL COMMENT '参考范围',
  MODIFY COLUMN IsCheckText tinyint(4) NULL COMMENT '文本核对标志',
  MODIFY COLUMN IsAllowNegative tinyint(4) NULL COMMENT '允许负值标志',
  MODIFY COLUMN IsAllowNoNumeric tinyint(4) NULL COMMENT '允许非数值标志',
  MODIFY COLUMN IsExcJudgeRule tinyint(4) NULL COMMENT '例外判定规则标志（全0）',
  MODIFY COLUMN DepartmentDR int(11) NULL COMMENT '科室指针',
  MODIFY COLUMN IsRealCal tinyint(4) NULL COMMENT '实时计算标志',
  MODIFY COLUMN SOPContent varchar(900) NULL COMMENT 'SOP内容 (ALL NULL)',
  MODIFY COLUMN SOPFile varchar(180) NULL COMMENT 'SOP文件 (ALL NULL)',
  MODIFY COLUMN CostItemDR int(11) NULL COMMENT '收费项目 (ALL NULL)指针',
  MODIFY COLUMN Price double NULL COMMENT '价格 (ALL NULL)',
  MODIFY COLUMN ClinicalSignifyS varchar(270) NULL COMMENT '临床意义（短） (ALL NULL)',
  MODIFY COLUMN TestSetDR int(11) NULL COMMENT '检验套组 (ALL NULL)指针',
  MODIFY COLUMN RefField varchar(900) NULL COMMENT '引用字段 (ALL NULL)',
  MODIFY COLUMN ItemClassDR int(11) NULL COMMENT '项目分类 (ALL NULL)指针',
  MODIFY COLUMN UnacceptLow varchar(450) NULL COMMENT '不可接受下限 (ALL NULL)',
  MODIFY COLUMN UnacceptHigh varchar(450) NULL COMMENT '不可接受上限 (ALL NULL)';

-- ---------- ods_his_bt_testset ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 28 条
ALTER TABLE ods_his_bt_testset
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(30) NOT NULL COMMENT '套组代码',
  MODIFY COLUMN cname varchar(150) NULL COMMENT '中文名称',
  MODIFY COLUMN hospitaldr int(11) NOT NULL COMMENT '医院指针（全1）',
  MODIFY COLUMN ename varchar(90) NULL COMMENT '英文名称 (Almost NULL)',
  MODIFY COLUMN description varchar(300) NULL COMMENT '描述 (Almost NULL)',
  MODIFY COLUMN speciesdr int(11) NULL COMMENT '人群类型 (Almost NULL)指针（全1）',
  MODIFY COLUMN urgent tinyint(4) NULL COMMENT '紧急标志',
  MODIFY COLUMN specimendr int(11) NULL COMMENT '标本指针',
  MODIFY COLUMN containerdr int(11) NULL COMMENT '容器指针',
  MODIFY COLUMN mergetype varchar(30) NULL COMMENT '合并类型',
  MODIFY COLUMN workgroupmachinedr int(11) NULL COMMENT '工作组仪器指针',
  MODIFY COLUMN collectpromptdr int(11) NULL COMMENT '采集提示 (Almost NULL)指针',
  MODIFY COLUMN reportpromptdr int(11) NULL COMMENT '报告提示 (Almost NULL)指针（全1）',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序',
  MODIFY COLUMN active tinyint(4) NULL COMMENT '启用标志',
  MODIFY COLUMN linktype varchar(3) NULL COMMENT '链接类型（全0） (Almost NULL)',
  MODIFY COLUMN workgroupdr varchar(30) NULL COMMENT '工作组指针',
  MODIFY COLUMN extraflag tinyint(4) NULL COMMENT '附加标志（全0）',
  MODIFY COLUMN reportremark varchar(3000) NULL COMMENT '报告说明 (Almost NULL)',
  MODIFY COLUMN positivealarn tinyint(4) NULL COMMENT '阳性报警（全0）',
  MODIFY COLUMN hiscode varchar(60) NULL COMMENT 'HIS代码 (ALL NULL)',
  MODIFY COLUMN costitemdr int(11) NULL COMMENT '收费项目 (ALL NULL)指针',
  MODIFY COLUMN reporttype varchar(3) NULL COMMENT '报告类型 (ALL NULL)',
  MODIFY COLUMN linkstr varchar(6000) NULL COMMENT '链接串 (ALL NULL)',
  MODIFY COLUMN micdefdrugrule varchar(600) NULL COMMENT '药敏规则 (ALL NULL)',
  MODIFY COLUMN workratio varchar(150) NULL COMMENT '工作量比例 (ALL NULL)',
  MODIFY COLUMN reportshowtype varchar(3) NULL COMMENT '报告展示类型 (ALL NULL)';

-- ---------- ods_his_bt_workgroup ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 19 条
ALTER TABLE ods_his_bt_workgroup
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN code varchar(30) NULL COMMENT '工作组代码',
  MODIFY COLUMN cname varchar(120) NULL COMMENT '中文名称',
  MODIFY COLUMN departmentdr int(11) NULL COMMENT '科室指针',
  MODIFY COLUMN leader varchar(60) NULL COMMENT '组长',
  MODIFY COLUMN telephone varchar(60) NULL COMMENT '电话',
  MODIFY COLUMN showoperator tinyint(4) NULL COMMENT '显示操作员标志',
  MODIFY COLUMN doublecheck tinyint(4) NULL COMMENT '双人核对标志（全0）',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序',
  MODIFY COLUMN active tinyint(4) NULL COMMENT '启用标志',
  MODIFY COLUMN labtype varchar(3) NULL COMMENT '实验室类型',
  MODIFY COLUMN iscalogin tinyint(4) NULL COMMENT '日历登录标志（全0）',
  MODIFY COLUMN isshowset tinyint(4) NULL COMMENT '显示套组标志（全0）',
  MODIFY COLUMN lockusersecond int(11) NULL COMMENT '锁定用户秒数（全3000）',
  MODIFY COLUMN isunaccepttoclinical tinyint(4) NULL COMMENT '临床拒收标志（全0）',
  MODIFY COLUMN linkworkgroupdr int(11) NULL COMMENT '关联工作组指针',
  MODIFY COLUMN reporttempl varchar(60) NULL COMMENT '报告模板 (ALL NULL)',
  MODIFY COLUMN roomdr int(11) NULL COMMENT '房间 (ALL NULL)指针',
  MODIFY COLUMN wpath varchar(60) NULL COMMENT '工作路径 (ALL NULL)';

-- ---------- ods_his_dhc_antcvreport ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 23 条
ALTER TABLE ods_his_dhc_antcvreport
  MODIFY COLUMN dprp_rowid varchar(762) NOT NULL COMMENT '主键（复合）',
  MODIFY COLUMN dprp_labno varchar(60) NOT NULL COMMENT '检验号',
  MODIFY COLUMN dprp_date date NULL COMMENT '日期',
  MODIFY COLUMN dprp_time varchar(90) NULL COMMENT '时间',
  MODIFY COLUMN dprp_userdr int(11) NULL COMMENT '用户指针',
  MODIFY COLUMN dprp_adm varchar(90) NULL COMMENT '就诊指针',
  MODIFY COLUMN dprp_comment varchar(150) NULL COMMENT '备注',
  MODIFY COLUMN dprp_status varchar(21) NULL COMMENT '状态',
  MODIFY COLUMN dprp_type varchar(3) NULL COMMENT '类型',
  MODIFY COLUMN dprp_result varchar(2997) NULL COMMENT '结果',
  MODIFY COLUMN dprp_oeorditemid varchar(90) NULL COMMENT '医嘱项指针',
  MODIFY COLUMN dprp_lisexamrowid varchar(90) NULL COMMENT 'LIS检验ID',
  MODIFY COLUMN dprp_otherinfo varchar(3000) NULL COMMENT '其他信息',
  MODIFY COLUMN dprp_alredysendtimes int(11) NULL COMMENT '已发送消息次数',
  MODIFY COLUMN dprp_order bigint(20) NULL COMMENT '医嘱序号 (ALL NULL)',
  MODIFY COLUMN dprp_entrydate date NULL COMMENT '录入日期 (ALL NULL)',
  MODIFY COLUMN dprp_entrytime varchar(90) NULL COMMENT '录入时间 (ALL NULL)',
  MODIFY COLUMN dprp_entryuserdr int(11) NULL COMMENT '录入人 (ALL NULL)指针',
  MODIFY COLUMN dprp_labortory varchar(90) NULL COMMENT '实验室 (ALL NULL)',
  MODIFY COLUMN dprp_labphone varchar(90) NULL COMMENT '实验室电话 (ALL NULL)',
  MODIFY COLUMN dprp_recivedt varchar(90) NULL COMMENT '接收时间 (ALL NULL)',
  MODIFY COLUMN dprp_testsetdr varchar(150) NULL COMMENT '检验套组 (ALL NULL)指针',
  MODIFY COLUMN dprp_username varchar(90) NULL COMMENT '用户名 (ALL NULL)';

-- ---------- ods_his_dhc_antcvreporttrans ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 11 条
ALTER TABLE ods_his_dhc_antcvreporttrans
  MODIFY COLUMN dprt_rowid varchar(762) NOT NULL COMMENT '主键（复合）',
  MODIFY COLUMN dprt_parref varchar(762) NULL COMMENT '父记录指针（复合）',
  MODIFY COLUMN dprt_date date NULL COMMENT '日期',
  MODIFY COLUMN dprt_time varchar(90) NULL COMMENT '时间',
  MODIFY COLUMN dprt_userid varchar(90) NULL COMMENT '用户指针',
  MODIFY COLUMN dprt_nameofnotice varchar(90) NULL COMMENT '通知人',
  MODIFY COLUMN dprt_linkphoneno varchar(90) NULL COMMENT '联系电话',
  MODIFY COLUMN dprt_comment varchar(90) NULL COMMENT '备注',
  MODIFY COLUMN dprt_sendstatus varchar(21) NULL COMMENT '发送状态',
  MODIFY COLUMN dprt_order bigint(20) NULL COMMENT '医嘱序号 (ALL NULL)',
  MODIFY COLUMN dprt_timeofnotice varchar(90) NULL COMMENT '通知时间 (ALL NULL)';

-- ---------- ods_his_mc_processrecord ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 25 条
ALTER TABLE ods_his_mc_processrecord
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN visitnumberreportdr int(11) NULL COMMENT '报告指针',
  MODIFY COLUMN orderno int(11) NULL COMMENT '医嘱序号（全1）',
  MODIFY COLUMN methoddr int(11) NULL COMMENT '方法指针（全52）',
  MODIFY COLUMN result varchar(2295) NULL COMMENT '结果',
  MODIFY COLUMN state int(11) NULL COMMENT '状态（全0）',
  MODIFY COLUMN addtype tinyint(4) NULL COMMENT '添加类型（全1）',
  MODIFY COLUMN actuserdr int(11) NULL COMMENT '操作人指针（全8559）',
  MODIFY COLUMN actdate int(11) NULL COMMENT '操作日期',
  MODIFY COLUMN acttime int(11) NULL COMMENT '操作时间',
  MODIFY COLUMN enduserdr int(11) NULL COMMENT '结束人指针（全8559）',
  MODIFY COLUMN enddate int(11) NULL COMMENT '结束日期',
  MODIFY COLUMN endtime int(11) NULL COMMENT '结束时间',
  MODIFY COLUMN adduserdr int(11) NULL COMMENT '添加人指针（全8559）',
  MODIFY COLUMN adddate int(11) NULL COMMENT '添加日期',
  MODIFY COLUMN addtime int(11) NULL COMMENT '添加时间',
  MODIFY COLUMN recheckwaybtdr int(11) NULL COMMENT '复查方式指针（全0）',
  MODIFY COLUMN processdr int(11) NULL COMMENT '流程 (ALL NULL)指针',
  MODIFY COLUMN description varchar(1152) NULL COMMENT '描述 (ALL NULL)',
  MODIFY COLUMN orgindentifydr int(11) NULL COMMENT '机构鉴定 (ALL NULL)指针',
  MODIFY COLUMN memo varchar(900) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN isother tinyint(4) NULL COMMENT '其他标志 (ALL NULL)',
  MODIFY COLUMN hascentrifugal tinyint(4) NULL COMMENT '离心标志 (ALL NULL)',
  MODIFY COLUMN hasrecheck tinyint(4) NULL COMMENT '复查标志 (ALL NULL)',
  MODIFY COLUMN recheckmemo varchar(900) NULL COMMENT '复查备注 (ALL NULL)';

-- ---------- ods_his_rp_visitnumber ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 90 条
ALTER TABLE ods_his_rp_visitnumber
  MODIFY COLUMN RowID bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN IDNumber varchar(450) NULL COMMENT '身份证号',
  MODIFY COLUMN BirthDate int(11) NULL COMMENT '出生日期',
  MODIFY COLUMN Age int(11) NULL COMMENT '年龄',
  MODIFY COLUMN VisitNumber varchar(135) NULL COMMENT '就诊号',
  MODIFY COLUMN RegNo varchar(135) NULL COMMENT '登记号',
  MODIFY COLUMN AdmissionTypeDR int(11) NULL COMMENT '就诊类型指针',
  MODIFY COLUMN AdmNo varchar(135) NULL COMMENT '就诊序号',
  MODIFY COLUMN MedicalRecordNo varchar(135) NULL COMMENT '病案号',
  MODIFY COLUMN AdmDate int(11) NULL COMMENT '就诊日期',
  MODIFY COLUMN AdmTime int(11) NULL COMMENT '就诊时间',
  MODIFY COLUMN SurName varchar(360) NULL COMMENT '姓',
  MODIFY COLUMN GivenName varchar(360) NULL COMMENT '名',
  MODIFY COLUMN SpeciesDR int(11) NULL COMMENT '人群类型指针',
  MODIFY COLUMN AgeUnitDR int(11) NULL COMMENT '年龄单位指针',
  MODIFY COLUMN HospitalDR int(11) NULL COMMENT '医院指针',
  MODIFY COLUMN LocationDR int(11) NULL COMMENT '就诊科室指针',
  MODIFY COLUMN DoctorDR int(11) NULL COMMENT '医生指针',
  MODIFY COLUMN RequestDate int(11) NULL COMMENT '申请日期',
  MODIFY COLUMN RequestTime int(11) NULL COMMENT '申请时间',
  MODIFY COLUMN BedNo varchar(180) NULL COMMENT '床号',
  MODIFY COLUMN Symptom string NULL COMMENT '症状',
  MODIFY COLUMN MobileNo varchar(450) NULL COMMENT '移动电话',
  MODIFY COLUMN PhoneNo varchar(450) NULL COMMENT '联系电话',
  MODIFY COLUMN Pregnant tinyint(4) NULL COMMENT '妊娠标志（全0）',
  MODIFY COLUMN Address varchar(1800) NULL COMMENT '地址',
  MODIFY COLUMN PostCode varchar(90) NULL COMMENT '邮编 (Almost NULL)',
  MODIFY COLUMN InfectFlag tinyint(4) NULL COMMENT '传染病标志（全0）',
  MODIFY COLUMN SpecialFlag tinyint(4) NULL COMMENT '特殊标志（全0）',
  MODIFY COLUMN PregnantNum int(11) NULL COMMENT '孕次（全0） (Almost NULL)',
  MODIFY COLUMN ChildbirthNum int(11) NULL COMMENT '产次（全0） (Almost NULL)',
  MODIFY COLUMN ReqNotes varchar(900) NULL COMMENT '申请备注',
  MODIFY COLUMN Urgent tinyint(4) NULL COMMENT '紧急标志',
  MODIFY COLUMN CollectDate int(11) NULL COMMENT '采集日期',
  MODIFY COLUMN CollectTime int(11) NULL COMMENT '采集时间',
  MODIFY COLUMN CollectUserDR int(11) NULL COMMENT '采集人指针',
  MODIFY COLUMN SpecimenDR int(11) NULL COMMENT '标本指针',
  MODIFY COLUMN ContainerDR int(11) NULL COMMENT '容器指针',
  MODIFY COLUMN Confidential tinyint(4) NULL COMMENT '保密标志（全0）',
  MODIFY COLUMN CarryDate int(11) NULL COMMENT '运送日期',
  MODIFY COLUMN CarryTime int(11) NULL COMMENT '运送时间',
  MODIFY COLUMN CarryUserDR int(11) NULL COMMENT '运送人指针',
  MODIFY COLUMN ReceiveDate int(11) NULL COMMENT '接收日期',
  MODIFY COLUMN ReceiveTime int(11) NULL COMMENT '接收时间',
  MODIFY COLUMN ReceiveUserDR int(11) NULL COMMENT '接收人指针',
  MODIFY COLUMN SpecimenQualityDR int(11) NULL COMMENT '标本质量 (Almost NULL)指针',
  MODIFY COLUMN OutStorageDate int(11) NULL COMMENT '出库日期 (Almost NULL)',
  MODIFY COLUMN OutStorageTime int(11) NULL COMMENT '出库时间 (Almost NULL)',
  MODIFY COLUMN OutStorageUserDR int(11) NULL COMMENT '出库人 (Almost NULL)指针',
  MODIFY COLUMN OutStorageType varchar(9) NULL COMMENT '出库类型 (Almost NULL)',
  MODIFY COLUMN ReceiveHospitalDR int(11) NULL COMMENT '接收医院指针（全1）',
  MODIFY COLUMN AddDate int(11) NULL COMMENT '添加日期',
  MODIFY COLUMN AddTime int(11) NULL COMMENT '添加时间',
  MODIFY COLUMN AddUserDR int(11) NULL COMMENT '添加人指针',
  MODIFY COLUMN AddType varchar(9) NULL COMMENT '添加类型',
  MODIFY COLUMN AgeDesc varchar(180) NULL COMMENT '年龄描述',
  MODIFY COLUMN ArriveDate int(11) NULL COMMENT '送达日期',
  MODIFY COLUMN ArriveTime int(11) NULL COMMENT '送达时间',
  MODIFY COLUMN ArriveUserDR int(11) NULL COMMENT '送达人指针',
  MODIFY COLUMN ArriveWorkGroupDR int(11) NULL COMMENT '送达工作组指针',
  MODIFY COLUMN MixLabNo varchar(180) NULL COMMENT '混合检验号 (Almost NULL)',
  MODIFY COLUMN CertTypeDR int(11) NULL COMMENT '证件类型 (ALL NULL)指针',
  MODIFY COLUMN CertNo varchar(450) NULL COMMENT '证件号 (ALL NULL)',
  MODIFY COLUMN PaymentTypeDR int(11) NULL COMMENT '支付方式 (ALL NULL)指针',
  MODIFY COLUMN BirthTime int(11) NULL COMMENT '出生时间 (ALL NULL)',
  MODIFY COLUMN EthnicityDR int(11) NULL COMMENT '民族 (ALL NULL)指针',
  MODIFY COLUMN WardDR int(11) NULL COMMENT '病区 (ALL NULL)指针',
  MODIFY COLUMN EMail varchar(450) NULL COMMENT '电子邮箱 (ALL NULL)',
  MODIFY COLUMN Height double NULL COMMENT '身高 (ALL NULL)',
  MODIFY COLUMN Weight double NULL COMMENT '体重 (ALL NULL)',
  MODIFY COLUMN BloodPressure varchar(135) NULL COMMENT '血压 (ALL NULL)',
  MODIFY COLUMN ClinicalConditionsDR int(11) NULL COMMENT '临床情况 (ALL NULL)指针',
  MODIFY COLUMN LMPDate int(11) NULL COMMENT '末次月经日期 (ALL NULL)',
  MODIFY COLUMN PregnantWeeks double NULL COMMENT '孕周 (ALL NULL)',
  MODIFY COLUMN AboDR int(11) NULL COMMENT 'ABO血型 (ALL NULL)指针',
  MODIFY COLUMN RhDR int(11) NULL COMMENT 'Rh血型 (ALL NULL)指针',
  MODIFY COLUMN InfectAlert varchar(180) NULL COMMENT '传染病提醒 (ALL NULL)',
  MODIFY COLUMN RequestNo varchar(135) NULL COMMENT '申请单号 (ALL NULL)',
  MODIFY COLUMN AnatomicalSiteDR int(11) NULL COMMENT '解剖部位 (ALL NULL)指针',
  MODIFY COLUMN CollectPositon varchar(360) NULL COMMENT '采集部位 (ALL NULL)',
  MODIFY COLUMN CollectNotes varchar(900) NULL COMMENT '采集备注 (ALL NULL)',
  MODIFY COLUMN H24UVolume varchar(90) NULL COMMENT '24小时尿量 (ALL NULL)',
  MODIFY COLUMN H24UTimePeriod varchar(135) NULL COMMENT '24小时尿时段 (ALL NULL)',
  MODIFY COLUMN BodyTemp varchar(90) NULL COMMENT '体温 (ALL NULL)',
  MODIFY COLUMN ReceiveNotes varchar(900) NULL COMMENT '接收备注 (ALL NULL)',
  MODIFY COLUMN InStorageDate int(11) NULL COMMENT '入库日期 (ALL NULL)',
  MODIFY COLUMN InStorageTime int(11) NULL COMMENT '入库时间 (ALL NULL)',
  MODIFY COLUMN InStorageUserDR int(11) NULL COMMENT '入库人 (ALL NULL)指针',
  MODIFY COLUMN FeeSum int(11) NULL COMMENT '费用合计 (ALL NULL)',
  MODIFY COLUMN RUDiseaseDR int(11) NULL COMMENT '疾病 (ALL NULL)指针';

-- ---------- ods_his_rp_visitnumberpanicreport ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 25 条
ALTER TABLE ods_his_rp_visitnumberpanicreport
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN visitnumberdr int(11) NOT NULL COMMENT '就诊号指针',
  MODIFY COLUMN workgroupmachinedr int(11) NULL COMMENT '工作组仪器指针',
  MODIFY COLUMN adddate int(11) NOT NULL COMMENT '添加日期',
  MODIFY COLUMN addtime int(11) NOT NULL COMMENT '添加时间',
  MODIFY COLUMN adduserdr int(11) NULL COMMENT '添加人指针（关联ods_his_sys_user.rowid）',
  MODIFY COLUMN entrydate int(11) NULL COMMENT '录入日期',
  MODIFY COLUMN entrytime int(11) NULL COMMENT '录入时间',
  MODIFY COLUMN entryuserdr int(11) NULL COMMENT '录入人指针（关联ods_his_sys_user.rowid）',
  MODIFY COLUMN authdate int(11) NULL COMMENT '审核日期',
  MODIFY COLUMN authtime int(11) NULL COMMENT '审核时间',
  MODIFY COLUMN authuserdr int(11) NULL COMMENT '审核人指针',
  MODIFY COLUMN majorconclusion varchar(600) NULL COMMENT '主要结论',
  MODIFY COLUMN readed tinyint(4) NULL COMMENT '已读标志',
  MODIFY COLUMN notice tinyint(4) NULL COMMENT '通知标志',
  MODIFY COLUMN sendmode varchar(3) NULL COMMENT '发送方式',
  MODIFY COLUMN issendbacktolis tinyint(4) NULL COMMENT '退回LIS标志（全0）',
  MODIFY COLUMN minorconclusion varchar(600) NULL COMMENT '次要结论 (ALL NULL)',
  MODIFY COLUMN receivenurse varchar(150) NULL COMMENT '接收护士 (ALL NULL)',
  MODIFY COLUMN nurserecdate int(11) NULL COMMENT '护士接收日期 (ALL NULL)',
  MODIFY COLUMN nurserectime int(11) NULL COMMENT '护士接收时间 (ALL NULL)',
  MODIFY COLUMN receivedoctor varchar(150) NULL COMMENT '接收医生 (ALL NULL)',
  MODIFY COLUMN doctorrecdate int(11) NULL COMMENT '医生接收日期 (ALL NULL)',
  MODIFY COLUMN doctorrectime int(11) NULL COMMENT '医生接收时间 (ALL NULL)',
  MODIFY COLUMN doctorrecremark varchar(600) NULL COMMENT '医生接收备注 (ALL NULL)';

-- ---------- ods_his_rp_visitnumberrecord ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 11 条
ALTER TABLE ods_his_rp_visitnumberrecord
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN visitnumberdr int(11) NOT NULL COMMENT '就诊号指针',
  MODIFY COLUMN operatedate int(11) NOT NULL COMMENT '操作日期',
  MODIFY COLUMN operatetime int(11) NOT NULL COMMENT '操作时间',
  MODIFY COLUMN operateuserdr int(11) NULL COMMENT '操作人指针',
  MODIFY COLUMN operatenotes varchar(300) NULL COMMENT '操作备注',
  MODIFY COLUMN operatetypedr int(11) NULL COMMENT '操作类型指针',
  MODIFY COLUMN workgroupmachinedr int(11) NULL COMMENT '工作组仪器指针',
  MODIFY COLUMN rejecttypedr int(11) NULL COMMENT '拒收类型 (Almost NULL)指针',
  MODIFY COLUMN workgroupdr int(11) NULL COMMENT '工作组指针',
  MODIFY COLUMN ipaddress varchar(300) NULL COMMENT 'IP地址';

-- ---------- ods_his_rp_visitnumberrepmid ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 17 条
ALTER TABLE ods_his_rp_visitnumberrepmid
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN visitnumberreportdr int(11) NOT NULL COMMENT '报告指针',
  MODIFY COLUMN orderno int(11) NOT NULL COMMENT '医嘱序号',
  MODIFY COLUMN entrydate int(11) NULL COMMENT '录入日期',
  MODIFY COLUMN entrytime int(11) NULL COMMENT '录入时间',
  MODIFY COLUMN entryuserdr int(11) NULL COMMENT '录入人指针',
  MODIFY COLUMN authdate int(11) NULL COMMENT '审核日期',
  MODIFY COLUMN authtime int(11) NULL COMMENT '审核时间',
  MODIFY COLUMN authuserdr int(11) NULL COMMENT '审核人指针',
  MODIFY COLUMN status varchar(3) NULL COMMENT '状态',
  MODIFY COLUMN readed tinyint(4) NULL COMMENT '已读标志（全0）',
  MODIFY COLUMN majorconclusion varchar(600) NULL COMMENT '主要结论 (Almost NULL)',
  MODIFY COLUMN promptmessage varchar(600) NULL COMMENT '提示信息 (Almost NULL)',
  MODIFY COLUMN authtype varchar(3) NULL COMMENT '审核类型 (ALL NULL)',
  MODIFY COLUMN firstreaddate int(11) NULL COMMENT '首读日期 (ALL NULL)',
  MODIFY COLUMN firstreadtime int(11) NULL COMMENT '首读时间 (ALL NULL)',
  MODIFY COLUMN firstreaddoctorid varchar(30) NULL COMMENT '首读医生ID (ALL NULL)';

-- ---------- ods_his_rp_visitnumberrepmidres ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 14 条
ALTER TABLE ods_his_rp_visitnumberrepmidres
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN visitnumberrepmiddr int(11) NULL COMMENT '报告指针',
  MODIFY COLUMN testcodedr int(11) NULL COMMENT '检验项目指针',
  MODIFY COLUMN result varchar(900) NULL COMMENT '结果',
  MODIFY COLUMN textres varchar(1800) NULL COMMENT '文本结果',
  MODIFY COLUMN extrares varchar(900) NULL COMMENT '附加结果',
  MODIFY COLUMN otherres varchar(900) NULL COMMENT '其他结果',
  MODIFY COLUMN abflag varchar(45) NULL COMMENT '异常标志 (Almost NULL)',
  MODIFY COLUMN unit varchar(135) NULL COMMENT '单位 (Almost NULL)',
  MODIFY COLUMN refranges varchar(4500) NULL COMMENT '参考范围',
  MODIFY COLUMN machineparameterdr int(11) NULL COMMENT '仪器参数 (Almost NULL)指针',
  MODIFY COLUMN organismdr int(11) NULL COMMENT '微生物 (Almost NULL)指针',
  MODIFY COLUMN orderno int(11) NULL COMMENT '医嘱序号',
  MODIFY COLUMN methoddr int(11) NULL COMMENT '方法 (ALL NULL)指针';

-- ---------- ods_his_rp_visitnumberreport ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 53 条
ALTER TABLE ods_his_rp_visitnumberreport
  MODIFY COLUMN RowID bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN VisitNumberDR int(11) NULL COMMENT '就诊号指针',
  MODIFY COLUMN TransmitDate int(11) NULL COMMENT '传输日期',
  MODIFY COLUMN WorkGroupMachineDR int(11) NULL COMMENT '工作组仪器指针',
  MODIFY COLUMN OrderNo int(11) NULL COMMENT '医嘱序号',
  MODIFY COLUMN AssayNo varchar(180) NULL COMMENT '化验号',
  MODIFY COLUMN EpisodeNo varchar(180) NULL COMMENT '事件序号',
  MODIFY COLUMN AcceptDate int(11) NULL COMMENT '验收日期',
  MODIFY COLUMN AcceptTime int(11) NULL COMMENT '验收时间',
  MODIFY COLUMN AcceptUserDR int(11) NULL COMMENT '验收人指针',
  MODIFY COLUMN EntryDate int(11) NULL COMMENT '录入日期',
  MODIFY COLUMN EntryTime int(11) NULL COMMENT '录入时间',
  MODIFY COLUMN EntryUserDR int(11) NULL COMMENT '录入人指针',
  MODIFY COLUMN AuthDate int(11) NULL COMMENT '审核日期',
  MODIFY COLUMN AuthTime int(11) NULL COMMENT '审核时间',
  MODIFY COLUMN AuthUserDR int(11) NULL COMMENT '审核人指针',
  MODIFY COLUMN Status varchar(36) NULL COMMENT '状态',
  MODIFY COLUMN ReAuthDate int(11) NULL COMMENT '复审日期 (Almost NULL)',
  MODIFY COLUMN ReAuthTime int(11) NULL COMMENT '复审时间 (Almost NULL)',
  MODIFY COLUMN ReAuthUserDR int(11) NULL COMMENT '复审人 (Almost NULL)指针',
  MODIFY COLUMN AutoAuth tinyint(4) NULL COMMENT '自动审核标志（全0）',
  MODIFY COLUMN DigitSign tinyint(4) NULL COMMENT '数字签名标志（全0）',
  MODIFY COLUMN Printed tinyint(4) NULL COMMENT '打印标志',
  MODIFY COLUMN Readed tinyint(4) NULL COMMENT '已读标志',
  MODIFY COLUMN FirstReadDate int(11) NULL COMMENT '首次阅读日期 (Almost NULL)',
  MODIFY COLUMN FirstReadTime int(11) NULL COMMENT '首次阅读时间 (Almost NULL)',
  MODIFY COLUMN FirstReadDoctorDR int(11) NULL COMMENT '首读医生 (Almost NULL)指针',
  MODIFY COLUMN MajorConclusion varchar(1800) NULL COMMENT '主要结论 (Almost NULL)',
  MODIFY COLUMN MinorConclusion varchar(1800) NULL COMMENT '次要结论 (Almost NULL)',
  MODIFY COLUMN SplitStatus varchar(9) NULL COMMENT '拆分状态 (Almost NULL)',
  MODIFY COLUMN RackNo varchar(450) NULL COMMENT '试管架号 (Almost NULL)',
  MODIFY COLUMN IsPositive tinyint(4) NULL COMMENT '阳性标志',
  MODIFY COLUMN ExtraFinished tinyint(4) NULL COMMENT '附加完成标志（全0）',
  MODIFY COLUMN ReportRemark string NULL COMMENT '报告说明 (Almost NULL)',
  MODIFY COLUMN RedoFlag tinyint(4) NULL COMMENT '重做标志',
  MODIFY COLUMN OperateFlag tinyint(4) NULL COMMENT '操作标志（全0）',
  MODIFY COLUMN AccessionNo varchar(180) NULL COMMENT '样本编号 (ALL NULL)',
  MODIFY COLUMN UploadDate int(11) NULL COMMENT '上传日期 (ALL NULL)',
  MODIFY COLUMN UploadTime int(11) NULL COMMENT '上传时间 (ALL NULL)',
  MODIFY COLUMN AssayDate int(11) NULL COMMENT '化验日期 (ALL NULL)',
  MODIFY COLUMN AssayTime int(11) NULL COMMENT '化验时间 (ALL NULL)',
  MODIFY COLUMN DigitSignString varchar(1800) NULL COMMENT '数字签名串 (ALL NULL)',
  MODIFY COLUMN DigitSignTime varchar(1800) NULL COMMENT '签名时间 (ALL NULL)',
  MODIFY COLUMN ReportClass varchar(9) NULL COMMENT '报告分类 (ALL NULL)',
  MODIFY COLUMN DiscardDate int(11) NULL COMMENT '作废日期 (ALL NULL)',
  MODIFY COLUMN DiscardTime int(11) NULL COMMENT '作废时间 (ALL NULL)',
  MODIFY COLUMN DiscardUserDR int(11) NULL COMMENT '作废人 (ALL NULL)指针',
  MODIFY COLUMN DisCardNotes varchar(900) NULL COMMENT '作废备注 (ALL NULL)',
  MODIFY COLUMN ReAssayNumber varchar(90) NULL COMMENT '复查编号 (ALL NULL)',
  MODIFY COLUMN ReportType varchar(9) NULL COMMENT '报告类型 (ALL NULL)',
  MODIFY COLUMN ResultWarned varchar(1800) NULL COMMENT '结果警告 (ALL NULL)',
  MODIFY COLUMN LastMachineLName varchar(540) NULL COMMENT '末次仪器名 (ALL NULL)',
  MODIFY COLUMN AddType varchar(9) NULL COMMENT '添加类型 (ALL NULL)';

-- ---------- ods_his_rp_visitnumberreportimage ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 11 条
ALTER TABLE ods_his_rp_visitnumberreportimage
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN visitnumberreportdr int(11) NULL COMMENT '报告指针',
  MODIFY COLUMN imageclass varchar(270) NULL COMMENT '图片分类',
  MODIFY COLUMN imageorder int(11) NULL COMMENT '图片顺序（全1）',
  MODIFY COLUMN filename varchar(4500) NULL COMMENT '文件名',
  MODIFY COLUMN machineparameterdr int(11) NULL COMMENT '仪器参数指针',
  MODIFY COLUMN height decimal(10, 0) NULL COMMENT '图片高度（全0）',
  MODIFY COLUMN width decimal(10, 0) NULL COMMENT '图片宽度（全0）',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序（全0）',
  MODIFY COLUMN caption varchar(180) NULL COMMENT '标题 (ALL NULL)',
  MODIFY COLUMN displayratio decimal(10, 0) NULL COMMENT '显示比例 (ALL NULL)';

-- ---------- ods_his_rp_visitnumberreportressen ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 16 条
ALTER TABLE ods_his_rp_visitnumberreportressen
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN visitnumberreportresultdr int(11) NULL COMMENT '报告结果指针',
  MODIFY COLUMN antibioticsdr int(11) NULL COMMENT '抗生素指针',
  MODIFY COLUMN senmethod varchar(9) NULL COMMENT '药敏方法',
  MODIFY COLUMN senvalue varchar(180) NULL COMMENT '药敏值',
  MODIFY COLUMN sensitivitydr int(11) NULL COMMENT '敏感性指针',
  MODIFY COLUMN iranges varchar(180) NULL COMMENT '中敏区间',
  MODIFY COLUMN sranges varchar(180) NULL COMMENT '耐药区间',
  MODIFY COLUMN rranges varchar(180) NULL COMMENT '敏感区间',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序',
  MODIFY COLUMN antibioticsclassdr int(11) NULL COMMENT '抗生素分类指针',
  MODIFY COLUMN checktype varchar(18) NULL COMMENT '核对类型（全1） (Almost NULL)',
  MODIFY COLUMN prompttype varchar(18) NULL COMMENT '提示类型 (Almost NULL)',
  MODIFY COLUMN prompt varchar(4500) NULL COMMENT '提示 (Almost NULL)',
  MODIFY COLUMN sddranges varchar(180) NULL COMMENT 'SD折点区间 (Almost NULL)',
  MODIFY COLUMN machsensitivitydr int(11) NULL COMMENT '仪器敏感性指针';

-- ---------- ods_his_rp_visitnumberreportresult ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 33 条
ALTER TABLE ods_his_rp_visitnumberreportresult
  MODIFY COLUMN RowID decimal(10, 0) NOT NULL COMMENT '主键',
  MODIFY COLUMN VisitNumberReportDR int(11) NULL COMMENT '报告指针',
  MODIFY COLUMN TestCodeDR int(11) NULL COMMENT '检验项目指针',
  MODIFY COLUMN Result varchar(1800) NULL COMMENT '结果',
  MODIFY COLUMN TextRes varchar(1800) NULL COMMENT '文本结果',
  MODIFY COLUMN ExtraRes varchar(900) NULL COMMENT '附加结果 (Almost NULL)',
  MODIFY COLUMN ResNoes string NULL COMMENT '结果备注 (Almost NULL)',
  MODIFY COLUMN AbFlag varchar(45) NULL COMMENT '异常标志',
  MODIFY COLUMN Unit varchar(225) NULL COMMENT '单位',
  MODIFY COLUMN RefRanges string NULL COMMENT '参考范围',
  MODIFY COLUMN MethodDR int(11) NULL COMMENT '方法 (Almost NULL)指针',
  MODIFY COLUMN MachineParameterDR int(11) NULL COMMENT '仪器参数指针',
  MODIFY COLUMN OperateUserDR int(11) NULL COMMENT '操作员 (Almost NULL)指针',
  MODIFY COLUMN AssayDate int(11) NULL COMMENT '化验日期',
  MODIFY COLUMN AssayTime int(11) NULL COMMENT '化验时间',
  MODIFY COLUMN Sequence int(11) NULL COMMENT '排序',
  MODIFY COLUMN ReAssayNum int(11) NULL COMMENT '复查编号（全0） (Almost NULL)',
  MODIFY COLUMN ExpertRule varchar(3600) NULL COMMENT '专家规则 (Almost NULL)',
  MODIFY COLUMN RegNo varchar(135) NULL COMMENT '登记号',
  MODIFY COLUMN AdmNo varchar(135) NULL COMMENT '就诊序号',
  MODIFY COLUMN AuthDate int(11) NULL COMMENT '审核日期',
  MODIFY COLUMN AuthTime int(11) NULL COMMENT '审核时间',
  MODIFY COLUMN MultipleResistant tinyint(4) NULL COMMENT '多重耐药标志',
  MODIFY COLUMN TestSetDR int(11) NULL COMMENT '检验套组指针',
  MODIFY COLUMN IsReport tinyint(4) NULL COMMENT '报告项标志',
  MODIFY COLUMN IsMandatory tinyint(4) NULL COMMENT '必做项标志',
  MODIFY COLUMN RPVisitNumberTestSetDR int(11) NULL COMMENT '检验套组结果 (Almost NULL)指针',
  MODIFY COLUMN OperateType varchar(9) NULL COMMENT '操作类型 (Almost NULL)',
  MODIFY COLUMN OtherRes varchar(900) NULL COMMENT '其他结果 (ALL NULL)',
  MODIFY COLUMN ResClass varchar(9) NULL COMMENT '结果分类 (ALL NULL)',
  MODIFY COLUMN AssayStatus varchar(9) NULL COMMENT '化验状态 (ALL NULL)',
  MODIFY COLUMN ReAssayNumber varchar(135) NULL COMMENT '复查编号 (ALL NULL)',
  MODIFY COLUMN MultipleResChild varchar(90) NULL COMMENT '多重耐药子项 (ALL NULL)';

-- ---------- ods_his_rp_visitnumbertestset ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 11 条
ALTER TABLE ods_his_rp_visitnumbertestset
  MODIFY COLUMN rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN visitnumberdr int(11) NULL COMMENT '就诊号指针',
  MODIFY COLUMN testsetdr int(11) NULL COMMENT '检验套组指针',
  MODIFY COLUMN recieved tinyint(4) NULL COMMENT '已接收标志',
  MODIFY COLUMN workgroupmachinedr int(11) NULL COMMENT '工作组仪器指针',
  MODIFY COLUMN transmitdate int(11) NULL COMMENT '传输日期',
  MODIFY COLUMN assayno varchar(135) NULL COMMENT '化验号',
  MODIFY COLUMN sequence int(11) NULL COMMENT '排序',
  MODIFY COLUMN hisorderid varchar(135) NULL COMMENT 'HIS医嘱指针',
  MODIFY COLUMN visitnumberreportdr int(11) NULL COMMENT '报告指针',
  MODIFY COLUMN testsetfee int(11) NULL COMMENT '套组费用 (ALL NULL)';
