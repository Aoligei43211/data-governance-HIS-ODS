-- ============================================================
-- 互联网医院 · 注释 DDL
-- 说明：本文件是该分类下注释 DDL 的归位载体，后续增量按
--       docs/03_SQL编写标准.md 追加到本文件。
-- 包含表（4）：ods_his_dhcwlpatbaseinfor、ods_his_dhcwlcodecfggroup、ods_his_dhcwlcodecfgsubgroup、ods_his_dhcwlcodecfgsubgroupitem
-- 列注释语句：30 条（范围内 30 + 范围外保留 0）
-- 归并来源：data/sheets/互联网医院.csv（2026-12-02 人工审定回填全量重建）；范围外已做表原语句逐字保留
-- ============================================================

-- ---------- ods_his_dhcwlpatbaseinfor ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhcwlpatbaseinfor
  MODIFY COLUMN pbi_rowid bigint(20) NOT NULL COMMENT '主键',
  MODIFY COLUMN pbi_admdr varchar(90) NULL COMMENT '就诊ID',
  MODIFY COLUMN pbi_code varchar(90) NULL COMMENT '指标代码',
  MODIFY COLUMN pbi_desc varchar(90) NULL COMMENT '指标名称',
  MODIFY COLUMN pbi_datavalue varchar(90) NULL COMMENT '指标数据值',
  MODIFY COLUMN pbi_dateflag varchar(90) NULL COMMENT '日期标志（全YGYYDate）',
  MODIFY COLUMN pbi_standardvalue varchar(90) NULL COMMENT '指标标准值 (ALL NULL)';

-- ---------- ods_his_dhcwlcodecfggroup ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhcwlcodecfggroup
  MODIFY COLUMN id bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN grp_code varchar(450) NULL COMMENT '配置组代码',
  MODIFY COLUMN grp_desc varchar(450) NULL COMMENT '配置组名称',
  MODIFY COLUMN grp_createdate date NULL COMMENT '创建日期',
  MODIFY COLUMN grp_createuse varchar(450) NULL COMMENT '创建人',
  MODIFY COLUMN grp_dim_dr int(11) NULL COMMENT '配置维度指针',
  MODIFY COLUMN grp_type_dr int(11) NULL COMMENT '配置组类型 (ALL NULL)指针',
  MODIFY COLUMN grp_createtime datetime NULL COMMENT '创建时间 (ALL NULL)';

-- ---------- ods_his_dhcwlcodecfgsubgroup ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 8 条
ALTER TABLE ods_his_dhcwlcodecfgsubgroup
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN SGrp_Code varchar(300) NULL COMMENT '子组代码',
  MODIFY COLUMN SGrp_Desc varchar(300) NULL COMMENT '子组名称',
  MODIFY COLUMN SGrp_Grp_Dr int(11) NULL COMMENT '所属配置组指针',
  MODIFY COLUMN SGrp_Sort int(11) NULL COMMENT '子组排序号',
  MODIFY COLUMN SGrp_TreeCode varchar(300) NULL COMMENT '子组树形编码',
  MODIFY COLUMN SGrp_PTreeCode varchar(300) NULL COMMENT '父级树形编码',
  MODIFY COLUMN SGrp_Level int(11) NULL COMMENT '子组层级';

-- ---------- ods_his_dhcwlcodecfgsubgroupitem ----------
-- 来源：data/sheets 分类 CSV（2026-12-02 人工审定回填）；本段语句 7 条
ALTER TABLE ods_his_dhcwlcodecfgsubgroupitem
  MODIFY COLUMN ID bigint(20) NOT NULL COMMENT '记录ID',
  MODIFY COLUMN SGrpIM_Item_DR int(11) NULL COMMENT '配置项指针',
  MODIFY COLUMN SGrpIM_Item_Code varchar(300) NULL COMMENT '配置项代码',
  MODIFY COLUMN SGrpIM_SGrp_Dr int(11) NULL COMMENT '所属子组指针',
  MODIFY COLUMN SGrpIM_Grp_Dr int(11) NULL COMMENT '所属配置组指针',
  MODIFY COLUMN SGrpIM_Sort int(11) NULL COMMENT '明细排序号',
  MODIFY COLUMN SGrpIM_ValueFlag varchar(300) NULL COMMENT '取值标志 (ALL NULL)';
