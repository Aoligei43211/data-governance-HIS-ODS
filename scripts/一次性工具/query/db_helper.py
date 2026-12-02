# -*- coding: utf-8 -*-
"""
db_helper.py —— E4 连库只读查询工具（Doris / mysql client）。

从仓库根 .env 读取连接参数，通过 mysql 客户端以 stdin 传 SQL
（--default-character-set=utf8mb4），返回解析后的行（list[list[str]]）。
只读账号，禁止 DML/DDL。
"""
import os, subprocess

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))


def load_env(path=None):
    env = {}
    p = path or os.path.join(ROOT, ".env")
    with open(p, encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line or line.startswith("#") or "=" not in line:
                continue
            k, v = line.split("=", 1)
            env[k.strip()] = v.strip()
    return env


def run_sql(sql, env=None, timeout=120):
    env = env or load_env()
    mysql = env.get("MYSQL_CLIENT_PATH", "mysql")
    cmd = [
        mysql,
        "-h", env["DB_HOST"],
        "-P", str(env["DB_PORT"]),
        "-u", env["DB_USER"],
        "-p" + env["DB_PASSWORD"],
        "--default-character-set=utf8mb4",
        "--batch",
        "--raw",
        env["DB_NAME"],
    ]
    proc = subprocess.run(
        cmd, input=sql, capture_output=True, text=True,
        encoding="utf-8", errors="replace", timeout=timeout,
    )
    if proc.returncode != 0:
        raise RuntimeError(f"mysql error {proc.returncode}: {proc.stderr.strip()}")
    lines = proc.stdout.splitlines()
    if not lines:
        return []
    rows = [ln.split("\t") for ln in lines]
    return rows


if __name__ == "__main__":
    r = run_sql("SELECT 1 AS ok;")
    print("connectivity:", r)
    r2 = run_sql("SELECT COUNT(*) AS n FROM ods_his_pa_person;")
    print("ods_his_pa_person rows:", r2)
