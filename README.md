# Hadoop & Hive Docker Lab | Data Engineering Case Study

**Docker Compose · Apache Hadoop HDFS · Apache Hive · SQL · Data Infrastructure**

> **Provenance:** A new, documented reconstruction inspired by my earlier Docker/Hadoop/Hive/SQL project listed on [Linktree](https://linktr.ee/BhargavVenigalla). The original project files were unavailable. This package has not yet been validated against a running Docker installation; do not present it as a verified historical deployment.

## Executive summary
This lab explores two complementary data-engineering components: an HDFS cluster with NameNode/DataNode containers, and a standalone Hive SQL environment. Both are packaged for repeatable local experiments using Docker Compose.

## Business context
Distributed storage and SQL-based analytical systems are foundational concepts in data platforms. This lab demonstrates infrastructure configuration, service validation, container operations, and SQL querying without requiring a managed cloud account.

## Architecture and scope

**Lab A: HDFS** → NameNode + DataNode; HDFS service and health checks.

**Lab B: Hive SQL** → HiveServer2 with embedded Derby metastore; SQL tables and queries.

**Important:** These are **separate learning environments**, not a claimed production-integrated Hadoop/Hive cluster. Hive's embedded metastore is temporary unless external persistence is configured.

## Repository contents
| File | Purpose |
| --- | --- |
| `docker-compose.hadoop.yml` | Hadoop NameNode and DataNode |
| `hadoop.env` | Hadoop configuration |
| `docker-compose.hive.yml` | Standalone Apache Hive service |
| `sql/sample_queries.sql` | Sample HiveQL statements |
| `docs/WINDOWS_SETUP.md` | Beginner-friendly PowerShell instructions |
| `docs/VERIFICATION.md` | Real evidence checklist and limitations |
| `screenshots/` | Genuine screenshots after successful local execution |

## Requirements
- Windows with Docker Desktop running Linux containers
- Docker Compose plugin (`docker compose version`)
- Sufficient free RAM/disk for Hadoop and Hive container images
- Ports `9870`, `10000`, `10002` available

## Quick start: HDFS

```powershell
docker compose -f docker-compose.hadoop.yml config
docker compose -f docker-compose.hadoop.yml up -d
docker compose -f docker-compose.hadoop.yml ps
```

Open the NameNode web UI at http://localhost:9870 . Once healthy, test the HDFS command:

```powershell
docker compose -f docker-compose.hadoop.yml exec namenode hdfs dfs -ls /
```

Stop the HDFS lab:

```powershell
docker compose -f docker-compose.hadoop.yml down
```

## Quick start: Hive

```powershell
docker compose -f docker-compose.hive.yml config
docker compose -f docker-compose.hive.yml up -d
docker compose -f docker-compose.hive.yml ps
```

Start the SQL client:

```powershell
docker compose -f docker-compose.hive.yml exec hive-server beeline -u "jdbc:hive2://localhost:10000/" -n hive
```

Try `SHOW DATABASES;`, then paste commands from `sql/sample_queries.sql` into Beeline.

Stop Hive:

```powershell
docker compose -f docker-compose.hive.yml down
```

## Validation status
The Compose files and SQL examples are included as a **reconstruction starter**. No real container-start logs, query outputs, or performance benchmarks were available at generation time. Capture genuine evidence using the checklist in `docs/VERIFICATION.md` after running them.

## Limitations
- Hadoop and Hive labs are not connected to one another.
- The Hive embedded metastore is intended for testing, not durable production use.
- Container image availability, host resources and platform compatibility must be checked locally.
- No invented performance results, business savings, or historical deployment claims.

## Source references
- [Big Data Europe Hadoop Docker](https://github.com/big-data-europe/docker-hadoop)
- [Apache Hive Docker setup](https://hive.apache.org/docs/latest/admin/setting-up-hive-with-docker/)

## Author
**Bhargav Venigalla** · [GitHub](https://github.com/bhargavenigalla) · [LinkedIn](https://www.linkedin.com/in/bhargav-venigalla/) · [Linktree](https://linktr.ee/BhargavVenigalla)
