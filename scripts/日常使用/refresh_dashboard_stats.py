# -*- coding: utf-8 -*-
"""
refresh_dashboard_stats.py —— 看板库统计刷新（连库只读，Doris）

对 metadata/ods_his_columns.tsv 里全部 523 表 / 11,905 列逐表跑只读聚合：
  - 表数据总量：COUNT(*)
  - 列空值占比：(COUNT(*) - COUNT(col)) / COUNT(*)

结果写入 data/metadata/db_stats.json，dashboard/build_html.py 重建时自动采用：
  - 覆盖表卡片上的行数（来自库内实时 COUNT(*)）
  - 字段清单新增「空值占比」列

用法：
  python refresh_dashboard_stats.py            # 全量刷新
  python refresh_dashboard_stats.py --resume   # 跳过已有完整结果的表（断点续跑）
只读账号，仅 SELECT 聚合，禁止 DML/DDL。
"""
import csv, json, os, subprocess, sys, time

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
META = os.path.join(ROOT, "data", "metadata")
TSV = os.path.join(META, "ods_his_columns.tsv")
OUT = os.path.join(META, "db_stats.json")
BATCH = 200        # 每批最多列数，防 SQL 过长
TIMEOUT = 300      # 单批超时（秒）
RESUME = "--resume" in sys.argv


def load_env():
    env = {}
    with open(os.path.join(ROOT, ".env"), encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if line and not line.startswith("#") and "=" in line:
                k, v = line.split("=", 1)
                env[k.strip()] = v.strip()
    return env


def run_sql(sql, env, timeout=TIMEOUT):
    cmd = [env.get("MYSQL_CLIENT_PATH", "mysql"),
           "-h", env["DB_HOST"], "-P", str(env["DB_PORT"]),
           "-u", env["DB_USER"], "-p" + env["DB_PASSWORD"],
           "--default-character-set=utf8mb4", "--batch", "--raw", env["DB_NAME"]]
    proc = subprocess.run(cmd, input=sql, capture_output=True, text=True,
                          encoding="utf-8", errors="replace", timeout=timeout)
    if proc.returncode != 0:
        raise RuntimeError(f"mysql error {proc.returncode}: {proc.stderr.strip()}")
    return [ln.split("\t") for ln in proc.stdout.splitlines()]


def main():
    env = load_env()
    # 列清单（快照真实列名/顺序）
    tables = {}
    with open(TSV, encoding="utf-8-sig", newline="") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            tables.setdefault(r["table_name"], []).append(r["column_name"])

    # 断点续跑：加载已有结果
    out = {"tables": {}, "errors": []}
    if RESUME and os.path.exists(OUT):
        out = json.load(open(OUT, encoding="utf-8"))
        out.setdefault("errors", [])

    done = 0
    n_tab = len(tables)
    t0 = time.time()
    for tname, cols in tables.items():
        have = out["tables"].get(tname)
        if RESUME and have and all(c in have["cols"] for c in cols):
            done += 1
            continue
        rec = {"rows": None, "cols": {}}
        ok = True
        for b in range(0, len(cols), BATCH):
            chunk = cols[b:b + BATCH]
            parts = ", ".join(f"COUNT(`{c}`) AS `n{i}`" for i, c in enumerate(chunk))
            sql = f"SELECT COUNT(*) AS total, {parts} FROM `{tname}`;"
            try:
                rows = run_sql(sql, env)
            except Exception as e:
                out["errors"].append({"table": tname, "batch": b, "error": str(e)[:200]})
                ok = False
                break
            if len(rows) < 2:
                out["errors"].append({"table": tname, "batch": b, "error": "empty result"})
                ok = False
                break
            vals = rows[1]
            try:
                total = int(vals[0])
            except (ValueError, IndexError):
                out["errors"].append({"table": tname, "batch": b, "error": "bad total"})
                ok = False
                break
            rec["rows"] = total
            for i, c in enumerate(chunk):
                try:
                    nn = int(vals[1 + i])
                except (ValueError, IndexError):
                    rec["cols"][c] = None
                    continue
                rec["cols"][c] = round((total - nn) / total, 6) if total else None
        out["tables"][tname] = rec
        done += 1
        if done % 25 == 0 or done == n_tab:
            print(f"[{done}/{n_tab}] {tname} rows={rec['rows']} err={len(out['errors'])} "
                  f"elapsed={time.time() - t0:.0f}s", flush=True)

    out["generated_at"] = time.strftime("%Y-%m-%d %H:%M")
    with open(OUT, "w", encoding="utf-8") as f:
        json.dump(out, f, ensure_ascii=False)
    print(f"written: {OUT}（{len(out['tables'])} 表，{len(out['errors'])} 个失败批次）")


if __name__ == "__main__":
    main()
