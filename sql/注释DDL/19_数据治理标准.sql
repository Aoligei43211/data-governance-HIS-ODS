-- ============================================================
-- 数据治理标准 · 注释 DDL
-- 说明：本文件是该分类下注释 DDL 的归位载体，后续增量按
--       docs/03_SQL编写标准.md 追加到本文件。
-- 包含表（4）：ods_his_data_governance_standard、ods_his_data_governance_standard_category、ods_his_data_governance_standard_code、ods_his_data_governance_standard_code_mapping
-- 列注释语句：55 条（范围内 55 + 范围外保留 0）
-- 归并来源：data/sheets/数据治理标准.csv（2026-12-02 人工审定回填全量重建）；范围外已做表原语句逐字保留
-- ============================================================

-- ---------- ods_his_data_governance_standard ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 20 条
ALTER TABLE ods_his_data_governance_standard
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN category_id bigint(20) NOT NULL COMMENT '所属目录ID',
  MODIFY COLUMN eng_name varchar(150) NOT NULL COMMENT '标准英文名称',
  MODIFY COLUMN cn_name varchar(300) NOT NULL COMMENT '标准中文名称',
  MODIFY COLUMN code_num int(11) NULL COMMENT '编码数',
  MODIFY COLUMN data_type varchar(6) NULL COMMENT '数据类型 (Almost NULL)',
  MODIFY COLUMN data_length int(11) NULL COMMENT '长度 (Almost NULL)',
  MODIFY COLUMN data_precision int(11) NULL COMMENT '精度（小数位数）（全0） (Almost NULL)',
  MODIFY COLUMN nullable int(11) NULL COMMENT '是否可为空（全0） (Almost NULL)',
  MODIFY COLUMN standard_code_id int(11) NULL COMMENT '标准码表ID（全2） (Almost NULL)',
  MODIFY COLUMN type int(11) NOT NULL COMMENT '标准类型',
  MODIFY COLUMN note varchar(900) NULL COMMENT '描述',
  MODIFY COLUMN project_id bigint(20) NOT NULL COMMENT '项目（租户）ID',
  MODIFY COLUMN status int(11) NOT NULL COMMENT '上线状态（全1）',
  MODIFY COLUMN version int(11) NULL COMMENT '版本号',
  MODIFY COLUMN deleted int(11) NULL COMMENT '删除标识',
  MODIFY COLUMN creator bigint(20) NULL COMMENT '创建者',
  MODIFY COLUMN create_time datetime NULL COMMENT '创建时间',
  MODIFY COLUMN updater bigint(20) NULL COMMENT '更新者',
  MODIFY COLUMN update_time datetime NULL COMMENT '更新时间';

-- ---------- ods_his_data_governance_standard_category ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 14 条
ALTER TABLE ods_his_data_governance_standard_category
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN type int(11) NOT NULL COMMENT '目录类型',
  MODIFY COLUMN parent_id bigint(20) NOT NULL COMMENT '父级ID',
  MODIFY COLUMN name varchar(300) NOT NULL COMMENT '目录名称',
  MODIFY COLUMN path varchar(1500) NOT NULL COMMENT '目录路径',
  MODIFY COLUMN order_no int(11) NOT NULL COMMENT '序号',
  MODIFY COLUMN note varchar(900) NULL COMMENT '描述（全）（无数据）',
  MODIFY COLUMN project_id bigint(20) NOT NULL COMMENT '项目（租户）ID',
  MODIFY COLUMN version int(11) NULL COMMENT '版本号',
  MODIFY COLUMN deleted int(11) NULL COMMENT '删除标识',
  MODIFY COLUMN creator bigint(20) NULL COMMENT '创建者（全10000）',
  MODIFY COLUMN create_time datetime NULL COMMENT '创建时间',
  MODIFY COLUMN updater bigint(20) NULL COMMENT '更新者（全10000）',
  MODIFY COLUMN update_time datetime NULL COMMENT '更新时间';

-- ---------- ods_his_data_governance_standard_code ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 11 条
ALTER TABLE ods_his_data_governance_standard_code
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN standard_id bigint(20) NOT NULL COMMENT '标准码表ID',
  MODIFY COLUMN data_id varchar(600) NULL COMMENT '码表数据ID',
  MODIFY COLUMN data_name varchar(600) NULL COMMENT '码表数据名称',
  MODIFY COLUMN project_id bigint(20) NOT NULL COMMENT '项目（租户）ID',
  MODIFY COLUMN version int(11) NULL COMMENT '版本号',
  MODIFY COLUMN deleted int(11) NULL COMMENT '删除标识',
  MODIFY COLUMN creator bigint(20) NULL COMMENT '创建者',
  MODIFY COLUMN create_time datetime NULL COMMENT '创建时间',
  MODIFY COLUMN updater bigint(20) NULL COMMENT '更新者',
  MODIFY COLUMN update_time datetime NULL COMMENT '更新时间';

-- ---------- ods_his_data_governance_standard_code_mapping ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 10 条
ALTER TABLE ods_his_data_governance_standard_code_mapping
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN ori_standard_code_id bigint(20) NOT NULL COMMENT '原始标准码表ID',
  MODIFY COLUMN map_standard_code_id bigint(20) NOT NULL COMMENT '映射标准码表ID',
  MODIFY COLUMN project_id bigint(20) NOT NULL COMMENT '项目（租户）ID（全10010）',
  MODIFY COLUMN version int(11) NULL COMMENT '版本号（全0）',
  MODIFY COLUMN deleted int(11) NULL COMMENT '删除标识（全0）',
  MODIFY COLUMN creator bigint(20) NULL COMMENT '创建者（全10000）',
  MODIFY COLUMN create_time datetime NULL COMMENT '创建时间',
  MODIFY COLUMN updater bigint(20) NULL COMMENT '更新者（全10000）',
  MODIFY COLUMN update_time datetime NULL COMMENT '更新时间';
