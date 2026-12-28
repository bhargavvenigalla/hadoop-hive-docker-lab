# Hadoop & Hive Docker Lab | Data Engineering Case Study

**Docker Compose · Apache Hadoop HDFS · Apache Hive · SQL**

> **Provenance:** A rebuild of my earlier Docker/Hadoop/Hive/SQL project listed on [Linktree](https://linktr.ee/BhargavVenigalla). The original files were unavailable. This version was tested in GitHub Codespaces in December 2026.

## Overview
Two separate learning environments run with Docker Compose:

- **HDFS:** NameNode and DataNode containers
- **Hive:** HiveServer2 with an embedded Derby metastore

## Repository contents
| File | Purpose |
|---|---|
| `docker-compose.hadoop.yml` | Hadoop NameNode and DataNode |
| `hadoop.env` | Hadoop configuration |
| `docker-compose.hive.yml` | Standalone Apache Hive |
| `sql/sample_queries.sql` | Sample HiveQL statements |
| `docs/` | Setup and verification notes |
| `screenshots/` | Test evidence |

## Requirements
Docker with the Compose plugin (GitHub Codespaces or Docker Desktop) and free ports 9870, 10000 and 10002.

## Run HDFS
```bash
docker compose -f docker-compose.hadoop.yml up -d
docker compose -f docker-compose.hadoop.yml exec namenode hdfs dfsadmin -report
docker compose -f docker-compose.hadoop.yml down
```
While running, the NameNode UI is on port 9870.

## Run Hive
```bash
docker compose -f docker-compose.hive.yml up -d
docker compose -f docker-compose.hive.yml exec hive-server beeline -u "jdbc:hive2://localhost:10000/" -n hive
```
Exit Beeline with `!quit`, then stop Hive:
```bash
docker compose -f docker-compose.hive.yml down
```

## Verified results
- Both Hadoop containers healthy, with 1 live DataNode and no missing blocks
- File written to HDFS and read back
- Hive table created, 2 rows inserted and queried

## Evidence

### HDFS report
![HDFS report](screenshots/hdfs-report.png)

### NameNode UI
![NameNode UI](screenshots/namenode-ui.png)

### Hive query
![Hive query](screenshots/hive-query.png)

## Limitations
- Hadoop and Hive are not connected to each other.
- The embedded metastore is for testing, not production.

## References
- [Big Data Europe Hadoop Docker](https://github.com/big-data-europe/docker-hadoop)
- [Apache Hive Docker setup](https://hive.apache.org/docs/latest/admin/setting-up-hive-with-docker/)

## Author
Bhargav Venigalla · [GitHub](https://github.com/bhargavvenigalla) · [LinkedIn](https://www.linkedin.com/in/bhargav-venigalla/) · [Linktree](https://linktr.ee/BhargavVenigalla)