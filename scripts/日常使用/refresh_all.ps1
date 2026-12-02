# 数据治理 · 一键刷新元数据 → 重新分类 → 重建看板
# 用法（仓库根）：powershell -ExecutionPolicy Bypass -File scripts\日常使用\refresh_all.ps1
# 只读账号，仅执行 SELECT，无任何写库操作。
# 配置从仓库根目录 .env 读取（.env 不提交）；密码告警走 stderr，用 2>$null 抑制。
# 每步独立 try/catch：单步失败不影响其余步骤，最后统一报告。
$ErrorActionPreference = "Continue"

# 强制以 UTF-8 捕获 mysql 客户端输出：Windows PowerShell 5.1 默认按系统 ANSI 码页(GBK)
# 解码原生程序 stdout，会把 UTF-8 中文解成乱码、吞掉字段分隔符导致列错位。
# pwsh7 默认已是 UTF-8，此设置幂等。
try { [Console]::OutputEncoding = [System.Text.Encoding]::UTF8 } catch {}
try { $OutputEncoding = [System.Text.Encoding]::UTF8 } catch {}

$root = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$meta = Join-Path $root "data\metadata"
New-Item -ItemType Directory -Force -Path $meta | Out-Null

# ---- 读取 .env ----
$envFile = Join-Path $root ".env"
if (Test-Path $envFile) {
    Get-Content $envFile -Encoding UTF8 | ForEach-Object {
        $line = $_.Trim()
        if ($line -and -not $line.StartsWith("#") -and $line.Contains("=")) {
            $i = $line.IndexOf("=")
            $k = $line.Substring(0, $i).Trim()
            $v = $line.Substring($i + 1).Trim()
            Set-Item -Path ("Env:" + $k) -Value $v
        }
    }
}

$mysql = $env:MYSQL_CLIENT_PATH
if (-not $mysql) { $mysql = "mysql" }
$conn = @("--host=$env:DB_HOST", "--port=$env:DB_PORT", "--user=$env:DB_USER",
          "--password=$env:DB_PASSWORD", "--default-character-set=utf8mb4")
$db = $env:DB_NAME
if (-not $db) { $db = "datacenter" }

$errs = @()

Write-Host "[1/4] 拉取表清单..." -ForegroundColor Cyan
try {
    $sqlTbl = @"
SELECT t.table_name, t.table_comment, t.table_rows, t.create_time,
       COUNT(c.column_name) AS col_cnt,
       SUM(CASE WHEN c.column_comment IS NULL OR c.column_comment='' THEN 1 ELSE 0 END) AS cols_no_comment
FROM information_schema.tables t
LEFT JOIN information_schema.columns c
  ON c.table_schema=t.table_schema AND c.table_name=t.table_name
WHERE t.table_schema='$db' AND t.table_name LIKE 'ods_his\_%'
GROUP BY t.table_name,t.table_comment,t.table_rows,t.create_time
ORDER BY t.table_name;
"@
    & $mysql @conn -D $db -B -e $sqlTbl 2>$null | Out-File -FilePath (Join-Path $meta "ods_his_tables.tsv") -Encoding utf8
    if ($LASTEXITCODE -ne 0) { throw "mysql 表清单拉取失败，退出码 $LASTEXITCODE" }
} catch { $errs += "[1/4] 表清单失败：$($_.Exception.Message)" }

Write-Host "[2/4] 拉取全量列清单..." -ForegroundColor Cyan
try {
    $sqlCol = @"
SELECT table_name, ordinal_position AS seq, column_name, column_type,
       is_nullable, column_default, column_comment
FROM information_schema.columns
WHERE table_schema='$db' AND table_name LIKE 'ods_his\_%'
ORDER BY table_name, ordinal_position;
"@
    & $mysql @conn -D $db -B -e $sqlCol 2>$null | Out-File -FilePath (Join-Path $meta "ods_his_columns.tsv") -Encoding utf8
    if ($LASTEXITCODE -ne 0) { throw "mysql 列清单拉取失败，退出码 $LASTEXITCODE" }
} catch { $errs += "[2/4] 列清单失败：$($_.Exception.Message)" }

Write-Host "[3/4] 重新分类..." -ForegroundColor Cyan
try {
    python (Join-Path $PSScriptRoot "classify_tables.py")
    if ($LASTEXITCODE -ne 0) { throw "分类脚本退出码 $LASTEXITCODE" }
} catch { $errs += "[3/4] 分类失败：$($_.Exception.Message)" }

Write-Host "[4/4] 重建看板 HTML..." -ForegroundColor Cyan
try {
    python (Join-Path $root "dashboard\build_html.py")
    if ($LASTEXITCODE -ne 0) { throw "看板构建退出码 $LASTEXITCODE" }
} catch { $errs += "[4/4] 看板失败：$($_.Exception.Message)" }

if ($errs.Count -gt 0) {
    Write-Host ""
    Write-Host "有步骤失败（其余步骤已继续执行）：" -ForegroundColor Red
    $errs | ForEach-Object { Write-Host "  $_" -ForegroundColor Red }
    exit 1
}
Write-Host ""
Write-Host "完成。日常工作 xlsx 不自动重建（CSV 为真源，避免覆盖人工结果）。" -ForegroundColor Yellow
