-- ============================================================
-- 其他表 · 注释 DDL
-- 说明：收录非 ods_his 前缀、未归入21个看板分类的表，按
--       docs/03_SQL编写标准.md 管理，后续增量追加到本文件。
-- 包含表（2）：ods_ris_icnris_hisorder、ods_slow_pa_adm
-- 列注释语句：25 条
-- 来源：影像云前置机对接 sheet3 E4 值语义增量
-- ============================================================

-- ---------- ods_ris_icnris_hisorder ----------
-- 来源：E4值语义增量；表注释：（已有）；本段语句 1 条
ALTER TABLE ods_ris_icnris_hisorder
  MODIFY COLUMN CSFZT varchar(1500) COMMENT '收费状态';

-- ---------- ods_slow_pa_adm ----------
-- 来源：E4值语义增量；表注释：就诊；本段语句 24 条
ALTER TABLE ods_slow_pa_adm
  MODIFY COLUMN PAADM_PreAdmitDate date COMMENT '预入院日期',
  MODIFY COLUMN PAADM_PreAdmitTime datetime COMMENT '预入院时间',
  MODIFY COLUMN PAADM_BillFlag varchar(18) COMMENT '账单标志',
  MODIFY COLUMN PAADM_EstimDischargeDate date COMMENT '预计出院日期',
  MODIFY COLUMN PAADM_EstimDischargeTime datetime COMMENT '预计出院时间',
  MODIFY COLUMN PAADM_UpdateDate date COMMENT '更新日期',
  MODIFY COLUMN PAADM_UpdateTime datetime COMMENT '更新时间',
  MODIFY COLUMN PAADM_SocialWorkerName string COMMENT '社工编号',
  MODIFY COLUMN PAADM_PreAdmitted varchar(18) COMMENT '预入院标志',
  MODIFY COLUMN PAADM_Confidential varchar(18) COMMENT '保密标志',
  MODIFY COLUMN PAADM_ShowInFutureEpisode varchar(18) COMMENT '未来就诊显示标志',
  MODIFY COLUMN PAADM_InPatNo string COMMENT '住院号',
  MODIFY COLUMN PAADM_Isolate varchar(18) COMMENT '隔离标志',
  MODIFY COLUMN PAADM_FirstOrReadmis varchar(90) COMMENT '首次或再入院标志',
  MODIFY COLUMN PAADM_EmergencyStatus varchar(42) COMMENT '急诊状态',
  MODIFY COLUMN PAADM_SpecialDocument varchar(18) COMMENT '特殊文件标志',
  MODIFY COLUMN PAADM_ReadOnly varchar(18) COMMENT '只读标志',
  MODIFY COLUMN PAADM_Verified varchar(18) COMMENT '审核标志',
  MODIFY COLUMN PAADM_Completed varchar(18) COMMENT '完成标志',
  MODIFY COLUMN PAADM_RequestMR varchar(18) COMMENT '申请病历标志',
  MODIFY COLUMN PAADM_FrequentAdmissions varchar(18) COMMENT '频繁入院标志',
  MODIFY COLUMN PAADM_EstDischConfirmed varchar(18) COMMENT '预计出院确认标志',
  MODIFY COLUMN PAADM_Related varchar(18) COMMENT '关联标志',
  MODIFY COLUMN PAADM_ViewablebyEpCareProv varchar(18) COMMENT '就诊科室可见标志';
