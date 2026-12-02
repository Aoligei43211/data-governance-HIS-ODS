-- ============================================================
-- 医疗质量与不良事件 · 注释 DDL
-- 说明：本文件是该分类下注释 DDL 的归位载体，后续增量按
--       docs/03_SQL编写标准.md 追加到本文件。
-- 包含表（1）：ods_his_dhc_advmaster
-- 列注释语句：39 条（范围内 39 + 范围外保留 0）
-- 归并来源：data/sheets/医疗质量与不良事件.csv（2026-12-02 人工审定回填全量重建）；范围外已做表原语句逐字保留
-- ============================================================

-- ---------- ods_his_dhc_advmaster ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 39 条
ALTER TABLE ods_his_dhc_advmaster
  MODIFY COLUMN adv_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN adv_formrec_dr int(11) NULL COMMENT '表单填写指针',
  MODIFY COLUMN adv_reptype_dr varchar(150) NULL COMMENT '报告类型指针',
  MODIFY COLUMN adv_repstaus_dr varchar(762) NULL COMMENT '报告状态指针',
  MODIFY COLUMN adv_repdate date NULL COMMENT '报告日期',
  MODIFY COLUMN adv_reptime datetime NULL COMMENT '报告时间',
  MODIFY COLUMN adv_repuser_dr int(11) NULL COMMENT '上报人指针',
  MODIFY COLUMN adv_reploc_dr int(11) NULL COMMENT '上报科室指针',
  MODIFY COLUMN adv_repimpflag varchar(9) NULL COMMENT '重点标记',
  MODIFY COLUMN adv_patid varchar(150) NULL COMMENT '患者登记号',
  MODIFY COLUMN adv_adm varchar(150) NULL COMMENT '就诊ID',
  MODIFY COLUMN adv_patname varchar(150) NULL COMMENT '患者姓名',
  MODIFY COLUMN adv_patsex varchar(150) NULL COMMENT '患者性别',
  MODIFY COLUMN adv_patage varchar(150) NULL COMMENT '患者年龄',
  MODIFY COLUMN adv_admno varchar(150) NULL COMMENT '病案号',
  MODIFY COLUMN adv_patdiag varchar(150) NULL COMMENT '病人诊断',
  MODIFY COLUMN adv_hospadmdate date NULL COMMENT '入院日期',
  MODIFY COLUMN adv_occurdate date NULL COMMENT '发生日期',
  MODIFY COLUMN adv_occurtime datetime NULL COMMENT '发生时间',
  MODIFY COLUMN adv_occurloc varchar(150) NULL COMMENT '发生科室ID',
  MODIFY COLUMN adv_repusertitle varchar(150) NULL COMMENT '填报人职称',
  MODIFY COLUMN adv_repuseworyears varchar(150) NULL COMMENT '填报人工作年限',
  MODIFY COLUMN adv_repno varchar(150) NULL COMMENT '报告编号',
  MODIFY COLUMN adv_repsubtype varchar(150) NULL COMMENT '报告类型子类',
  MODIFY COLUMN adv_auditdate date NULL COMMENT '审批日期',
  MODIFY COLUMN adv_audittime datetime NULL COMMENT '审批时间',
  MODIFY COLUMN adv_replevel varchar(6000) NULL COMMENT '不良事件级别',
  MODIFY COLUMN adv_repinjsev varchar(150) NULL COMMENT '伤害严重度',
  MODIFY COLUMN adv_admtype varchar(150) NULL COMMENT '就诊形式',
  MODIFY COLUMN adv_patbedno varchar(150) NULL COMMENT '床号',
  MODIFY COLUMN adv_hospadmtime datetime NULL COMMENT '入院时间',
  MODIFY COLUMN adv_patnurlev varchar(150) NULL COMMENT '护理级别',
  MODIFY COLUMN adv_repstaus varchar(150) NULL COMMENT '报告状态',
  MODIFY COLUMN adv_bradensca varchar(150) NULL COMMENT 'Braden压疮高风险评分',
  MODIFY COLUMN adv_evaldate date NULL COMMENT '压疮评估日期',
  MODIFY COLUMN adv_evaltime datetime NULL COMMENT '压疮评估时间',
  MODIFY COLUMN adv_fidate date NULL COMMENT '护理填单日期',
  MODIFY COLUMN adv_fitime datetime NULL COMMENT '护理填单时间',
  MODIFY COLUMN adv_repward_dr int(11) NULL COMMENT '病区指针';
