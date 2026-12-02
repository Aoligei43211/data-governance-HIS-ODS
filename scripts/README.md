# scripts/ 脚本说明

本目录是仓库的正式脚本集，按**使用场景**分为两大类文件夹：`日常使用/` 与 `一次性工具/`。全部脚本使用**基于脚本位置的相对路径**（不依赖在哪个目录下执行，只要在仓库内即可），只做只读查询或本地文件生成，不直接修改数据库。

执行示例一律从仓库根目录运行：

```powershell
# 日常使用
python scripts\日常使用\<脚本名>.py
powershell -ExecutionPolicy Bypass -File scripts\日常使用\refresh_all.ps1
# 一次性工具
python scripts\一次性工具\<脚本名>.py
```

## 日常使用/ —— 人工工作流中直接使用的脚本

> 这一类是什么：日常做表、复核、刷新、重建看板时要跑的脚本，产出或校验主产物。什么时候用：每次「重拉元数据 / 生成分类 CSV / 出染色工作簿 / 拆回 CSV / 重建看板 / 校验产物」时按需调用。

| 脚本 | 用途 | 输入 | 输出 | 依赖 |
|---|---|---|---|---|
| `refresh_all.ps1` | **一键刷新**：连 Doris 拉表清单与列清单 → 重新分类 → 重建看板。密码、主机等从仓库根 `.env` 读取，不硬编码 | 仓库根 `.env` | `data/metadata/ods_his_tables.tsv`、`ods_his_columns.tsv`；`ods_his_tables_classified.csv`；`dashboard/ods_his表分类与注释治理看板.html` | 本机 MySQL 客户端（路径可配）、Python |
| `classify_tables.py` | 表分类器：按东华模块前缀与表名关键词把表分到 21 个业务分类（一键刷新链路的一环，也支持单独跑） | `data/metadata/ods_his_tables.tsv` | `data/metadata/ods_his_tables_classified.csv`、`data/metadata/tables.json` | 无 |
| `build_sheet_csvs.py` | 按 21 个业务分类把**本轮要做**的字段拆成分类 CSV（**CSV 是真源**，10 列标准：表名 表注释 列序 类型 列名 现有注释 建议注释 空值占比 置信度 依据来源）。已做过的表整表剔除，范围读 `数治_补充注释/已做工作表注释/剩余表清单.json`（497 表 / 10,162 字段；可用环境变量 `SCOPE_JSON` 覆盖）。重跑只刷新元数据派生列与空值占比，已填写的工作列按表名+列名保留 | `data/metadata/`、空值占比 json、剩余表清单 | `data/sheets/<分类名>.csv` × 21 | 无 |
| `csv_to_xlsx.py` | 把 21 个分类 CSV 合成染色工作簿：CSV 10 列 + 第 11 列「抽样数据示例」（拼 `rounds/R*_samples.json`）；空值占比按百分比格式显示；按「置信度」现算三档（绿 p≥0.90 / 黄 0.60≤p<0.90 / 红 p<0.60，整行刷背景色）。注意：当前工作簿由 `数治_补充注释/scripts/build_rounds_xlsx.py` 生成（底表 + rounds 叠加），本脚本用于纯 CSV 场景 | `data/sheets/*.csv`、`rounds/*_samples.json` | 仓库外 `注释重做任务/ods_his注释补充工作底稿.xlsx` | openpyxl |
| `xlsx_to_csv.py` | `csv_to_xlsx.py` 的逆操作：把 21 个分类 sheet 拆回分类 CSV（人工在 xlsx 里审查改完后，用此脚本同步回 CSV 真源）。**丢弃第 11 列「抽样数据示例」**，只写 10 列真源 | `注释重做任务/rounds/ods_his注释补充工作底稿.xlsx`（或任意路径参数） | `data/sheets/<sheet名>.csv` | openpyxl |
| `refresh_dashboard_stats.py` | **看板库统计刷新**：连 Doris 对 metadata 全部 523 表逐表只读聚合，算**表数据总量**（COUNT(*)）与**列空值占比**（(COUNT(*) − COUNT(col)) / COUNT(*)），写 `data/metadata/db_stats.json`；`build_html.py` 重建看板时自动采用（覆盖表卡片行数为库内实时值、字段清单新增「空值占比」列）。支持 `--resume` 断点续跑 | 仓库根 `.env`、`data/metadata/ods_his_columns.tsv` | `data/metadata/db_stats.json` | 本机 MySQL 客户端 |
| `verify_sheets.py` | 校验：分类 CSV 的行数与字段集合必须与**范围内**元数据完全一致（默认剔除已做表）；空值占比缺失统计；三档染色规则生效 | `data/metadata/`、`data/sheets/`、剩余表清单 | 控制台结论 | openpyxl |

> 看板构建脚本 `dashboard/build_html.py` 与模板 `template.html` 不在本目录：它们随看板放在 `dashboard/` 下（看板自包含），读取 `data/metadata/` 生成看板 HTML，由 `refresh_all.ps1` 调用，属于本类「人工工作流直接使用」的脚本。
>
> 2026-11 起 `build_html.py` 还会解析 `sql/注释DDL/*.sql` 的 `COMMENT`，与元数据快照按「表名+列名」对账，把结果写进页面 payload 的 `sql_meta`（语句数 / 业务 / 占位 / 命中列 / 未命中列 / 漂移表）。看板的「已写 SQL 列」「SQL 覆盖表」「SQL 缺列」全部来自这份台账，**不再用 Doris `column_comment` 当进度**。因此新增或修改 SQL 后要重跑一次 `python dashboard\build_html.py`，否则看板数字会落后于脚本。
>
> 2026-12 起 `build_html.py` 额外读取 `data/metadata/db_stats.json`（由 `refresh_dashboard_stats.py` 连库生成）：表卡片行数改用库内实时 COUNT(*)（缺统计时回退快照行数），展开的字段清单新增「空值占比」列，顶部时间栏显示「库统计快照」。想看最新行数/空值占比时，先跑 `refresh_dashboard_stats.py` 再跑 `build_html.py`。

## 一次性工具/ —— 工作过程中的工具 / 一次性脚本

> 这一类是什么：为某次特定工作写的工具或一次性脚本——历史工作流遗留、一次性归位整理、专项校验、连库取证查询。什么时候用：只在对应场景复现或复核时跑，日常做表不碰。

| 脚本 | 用途 | 输入 | 输出 | 依赖 |
|---|---|---|---|---|
| `merge_sql_by_category.py` | **一次性归位**：把 `sql/注释DDL/` 下散装注释 SQL 按看板 21 个分类归位为 `NN_分类名.sql` 系列文件。只做位置整理、不改写 COMMENT 内容；原文件归档到 `_合并前原稿/` | `sql/注释DDL/*.sql`（非 NN_ 开头）、`data/metadata/` 分类 | `sql/注释DDL/NN_分类名.sql` × 21；归档原文件 | 无 |
| `verify_sql_split.py` | **专项校验**：校验归位结果——源文件的每个注释变体在归位文件中可寻（被替代的只能是纯括号尾注）、归位无凭空生成、表与分类文件对应一致、命名序号正确 | `sql/注释DDL/`、`_合并前原稿/`、`data/metadata/` | 控制台结论 | 无 |
| `build_workbook.py` | 历史工具：生成旧版「ods_his 注释补充工作底稿.xlsx」，供人工填写建议注释（新流程已迁移到分类 CSV 真源，本脚本保留兼容旧工作流） | `data/metadata/` | `data/ods_his注释补充工作底稿.xlsx` | openpyxl |
| `gen_alter_sql.py` | 读染色工作簿（10/11 列中文表头，兼容旧英文表头）生成注释 DDL：只生成「建议注释非空且与现有注释不同、不含待补充」的语句；类型按底稿回填，可空性从 `ods_his_columns.tsv` 查；括号尾注不计入比较；0 条时显式报错 | 仓库外 `注释重做任务/ods_his注释补充工作底稿.xlsx`（可用参数指定） | `sql/注释DDL/generated/02_列注释.sql`、按分类拆分的 `列注释_<分类>.sql` | openpyxl |
| `query/qfor211.py` | 查询取证：查询指定表（默认 `ods_his_ss_user`）所有 `_dr` 结尾的指针字段，取前 20 行样本导出 Excel（含字段清单与非空示例值）。连接信息从仓库根 `.env` 读取 | 仓库根 `.env` | `data/query_results/qfor211_<表>_DR.xlsx` | sqlalchemy、pymysql、openpyxl |
| `query/sullrate.py` | 取证统计：统计同一批 `_dr` 指针字段的**全表**空值行数与占比，按空值等级染色。复用 qfor211 的连接配置与字段清单 | 仓库根 `.env` | `data/query_results/sullrate_<表>_DR.xlsx` | 同 qfor211（复用其模块） |
| `query/calc_null_rate.py` | **全量空值占比**：对 metadata 中 523 张表全部字段连库按表 COUNT 算空值率（空值率 = (COUNT(*) − COUNT(col)) / COUNT(*)），结果 json 供 `build_sheet_csvs.py` 填「空值占比」列。断点续跑 | 仓库根 `.env`、`data/metadata/ods_his_columns.tsv` | 仓库外 `_本地工作底稿_不上传/data/null_rate_results.json` | db_helper（mysql 客户端 stdin） |

## 通用约定

- **密钥安全**：所有连接信息从仓库根 `.env` 读取（`.env` 已被 `.gitignore` 排除），脚本内不内置任何默认密码或令牌；`.env.example` 提供模板。
- **只读原则**：所有连库操作为只读 SELECT 聚合，禁止 DML/DDL；大表使用 distinct 子查询并设较长超时。
- **相对路径**：脚本一律用 `__file__` / `$PSScriptRoot` 推导仓库根，不依赖执行目录；移动脚本位置后须同步修正推导层级（`scripts/日常使用/` 与 `scripts/一次性工具/` 内的 Python 脚本为 3 层 `dirname`，`query/` 子目录为 `parents[3]`）。
- **输出目录**：`data/` 下的 xlsx 与 `data/query_results/` 等日常产物已被 `.gitignore` 排除，不进仓库；只有 `deliverables/` 下的阶段性快照放行。
