-- ============================================================
-- 医技检查(RIS) · 注释 DDL
-- 说明：本文件是该分类下注释 DDL 的归位载体，后续增量按
--       docs/03_SQL编写标准.md 追加到本文件。
-- 包含表（8）：ods_his_dhc_appreparc、ods_his_dhc_appreport、ods_his_dhc_appreppart、ods_his_dhcborexaroom、ods_his_dhcexabordep、ods_his_dhcexaborough、ods_his_ens_status、ods_his_ens_statuscode
-- 列注释语句：87 条（范围内 87 + 范围外保留 0）
-- 归并来源：data/sheets/医技检查(RIS).csv（2026-12-02 人工审定回填全量重建）；范围外已做表原语句逐字保留
-- ============================================================

-- ---------- ods_his_dhc_appreparc ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_dhc_appreparc
  MODIFY COLUMN ar_rowid varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN ar_arc_dr varchar(2286) NULL COMMENT '项目指针',
  MODIFY COLUMN ar_orditem varchar(2286) NULL COMMENT '医嘱项ID',
  MODIFY COLUMN ar_remark varchar(270) NULL COMMENT '备注 (Almost NULL)',
  MODIFY COLUMN ar_speccode varchar(270) NULL COMMENT '标本代码',
  MODIFY COLUMN ar_ipaddress varchar(270) NULL COMMENT 'IP地址',
  MODIFY COLUMN ar_parref_dr int(11) NULL COMMENT '父引用指针',
  MODIFY COLUMN ar_childsub double NULL COMMENT '子序号',
  MODIFY COLUMN ar_pos_dr int(11) NULL COMMENT '部位 (ALL NULL)指针',
  MODIFY COLUMN ar_exapurpose varchar(270) NULL COMMENT '检查目的 (ALL NULL)',
  MODIFY COLUMN ar_chargeflag varchar(63) NULL COMMENT '收费标志 (ALL NULL)',
  MODIFY COLUMN ar_toothbitmap varchar(270) NULL COMMENT '牙位图 (ALL NULL)';

-- ---------- ods_his_dhc_appreport ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 25 条
ALTER TABLE ods_his_dhc_appreport
  MODIFY COLUMN ar_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN ar_no varchar(270) NULL COMMENT '申请单号',
  MODIFY COLUMN ar_createdate date NULL COMMENT '创建日期',
  MODIFY COLUMN ar_createtime datetime NULL COMMENT '创建时间',
  MODIFY COLUMN ar_createdoc_dr int(11) NULL COMMENT '创建医生指针',
  MODIFY COLUMN ar_execloc_dr int(11) NULL COMMENT '执行科室指针',
  MODIFY COLUMN ar_adm_dr int(11) NULL COMMENT '就诊指针',
  MODIFY COLUMN ar_emgflag varchar(27) NULL COMMENT '急诊标志',
  MODIFY COLUMN ar_sendflag varchar(27) NULL COMMENT '发送标志',
  MODIFY COLUMN ar_purpose string NULL COMMENT '检查目的',
  MODIFY COLUMN ar_nurprtuserid int(11) NULL COMMENT '护士报告人ID',
  MODIFY COLUMN ar_nurprtdate date NULL COMMENT '护士报告日期',
  MODIFY COLUMN ar_nurprttime datetime NULL COMMENT '护士报告时间',
  MODIFY COLUMN ar_cat_dr int(11) NULL COMMENT '类别 (ALL NULL)指针',
  MODIFY COLUMN ar_appointdate date NULL COMMENT '预约日期 (ALL NULL)',
  MODIFY COLUMN ar_appointtime datetime NULL COMMENT '预约时间 (ALL NULL)',
  MODIFY COLUMN ar_regdate date NULL COMMENT '登记日期 (ALL NULL)',
  MODIFY COLUMN ar_regtime datetime NULL COMMENT '登记时间 (ALL NULL)',
  MODIFY COLUMN ar_repdate date NULL COMMENT '报告日期 (ALL NULL)',
  MODIFY COLUMN ar_reptime datetime NULL COMMENT '报告时间 (ALL NULL)',
  MODIFY COLUMN ar_auditdate date NULL COMMENT '审核日期 (ALL NULL)',
  MODIFY COLUMN ar_audittime datetime NULL COMMENT '审核时间 (ALL NULL)',
  MODIFY COLUMN ar_status varchar(27) NULL COMMENT '状态 (ALL NULL)',
  MODIFY COLUMN ar_appointdoc int(11) NULL COMMENT '预约医生ID (ALL NULL)',
  MODIFY COLUMN ar_emgremark string NULL COMMENT '急诊备注 (ALL NULL)';

-- ---------- ods_his_dhc_appreppart ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 11 条
ALTER TABLE ods_his_dhc_appreppart
  MODIFY COLUMN ar_rowid varchar(2286) NOT NULL COMMENT '主键',
  MODIFY COLUMN ar_part_dr int(11) NULL COMMENT '部位指针',
  MODIFY COLUMN ar_exestatus varchar(270) NULL COMMENT '执行状态',
  MODIFY COLUMN ar_xdate date NULL COMMENT '操作日期',
  MODIFY COLUMN ar_xtime datetime NULL COMMENT '操作时间',
  MODIFY COLUMN ar_xuser int(11) NULL COMMENT '操作人ID',
  MODIFY COLUMN ar_remark varchar(270) NULL COMMENT '备注',
  MODIFY COLUMN ar_parref_dr varchar(2286) NULL COMMENT '父引用指针',
  MODIFY COLUMN ar_refreqflag varchar(270) NULL COMMENT '申请标志 (ALL NULL)',
  MODIFY COLUMN ar_ordexec_dr varchar(2286) NULL COMMENT '医嘱执行 (ALL NULL)指针',
  MODIFY COLUMN ar_childsub int(11) NULL COMMENT '子序号 (ALL NULL)';

-- ---------- ods_his_dhcborexaroom ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 6 条
ALTER TABLE ods_his_dhcborexaroom
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN bordr int(11) NULL COMMENT '诊区ID',
  MODIFY COLUMN borexaroomdr varchar(150) NULL COMMENT '诊室ID',
  MODIFY COLUMN memo varchar(150) NULL COMMENT '诊室名称',
  MODIFY COLUMN comm1 varchar(150) NULL COMMENT '备用1 (ALL NULL)',
  MODIFY COLUMN comm2 varchar(150) NULL COMMENT '备用2 (ALL NULL)';

-- ---------- ods_his_dhcexabordep ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 4 条
ALTER TABLE ods_his_dhcexabordep
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN bordbordr int(11) NULL COMMENT '诊区ID',
  MODIFY COLUMN borddepdr int(11) NULL COMMENT '科室ID',
  MODIFY COLUMN bordmemo varchar(765) NULL COMMENT '备注 (ALL NULL)';

-- ---------- ods_his_dhcexaborough ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_dhcexaborough
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN exabarrivesttmin varchar(150) NULL COMMENT '报到开始提前分钟数（全30）',
  MODIFY COLUMN exabcode varchar(150) NULL COMMENT '诊区代码',
  MODIFY COLUMN exabname varchar(150) NULL COMMENT '诊区名称',
  MODIFY COLUMN exabregenquenoflag varchar(150) NULL COMMENT '报到重写序号标志',
  MODIFY COLUMN exabtem varchar(150) NULL COMMENT '模板标志',
  MODIFY COLUMN exabarriveendmin varchar(150) NULL COMMENT '报到截至提前分钟数 (ALL NULL)',
  MODIFY COLUMN exabdepdr int(11) NULL COMMENT '科室 (ALL NULL)指针',
  MODIFY COLUMN exabmemo varchar(150) NULL COMMENT '备注 (ALL NULL)',
  MODIFY COLUMN exabqueprtspacenor varchar(150) NULL COMMENT '队列优先病人间隔普通病人 (ALL NULL)';

-- ---------- ods_his_ens_status ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 12 条
ALTER TABLE ods_his_ens_status
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN es_orditemid string NULL COMMENT '医嘱项ID',
  MODIFY COLUMN es_examid string NULL COMMENT '检查ID',
  MODIFY COLUMN es_operatorid string NULL COMMENT '操作人ID',
  MODIFY COLUMN es_operatorname string NULL COMMENT '操作人姓名',
  MODIFY COLUMN es_operatedate date NULL COMMENT '操作日期',
  MODIFY COLUMN es_operatetime datetime NULL COMMENT '操作时间',
  MODIFY COLUMN es_statuscode string NULL COMMENT '状态码',
  MODIFY COLUMN es_systemcode string NULL COMMENT '系统码',
  MODIFY COLUMN es_process string NULL COMMENT '流程标志',
  MODIFY COLUMN es_effectiveflag varchar(450) NULL COMMENT '有效标志',
  MODIFY COLUMN es_exampart string NULL COMMENT '检查部位 (ALL NULL)';

-- ---------- ods_his_ens_statuscode ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_ens_statuscode
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN esc_code string NULL COMMENT '状态码',
  MODIFY COLUMN esc_desc string NULL COMMENT '状态描述',
  MODIFY COLUMN esc_effectiveflag string NULL COMMENT '有效标志（全Y）',
  MODIFY COLUMN esc_startdate date NULL COMMENT '生效开始日期',
  MODIFY COLUMN esc_note string NULL COMMENT '备注',
  MODIFY COLUMN esc_enddate date NULL COMMENT '生效结束日期 (ALL NULL)';
