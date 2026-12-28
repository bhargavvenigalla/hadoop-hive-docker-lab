# Windows PowerShell walkthrough

1. Install Docker Desktop from the official Docker website if not installed. Enable Linux containers and start Docker Desktop.
2. Extract the project ZIP into `D:\PROJECTS\hadoop-hive-docker-lab`.
3. Open that folder in File Explorer, click its address bar, type `powershell` and press Enter.
4. Run `docker --version` and `docker compose version`.
5. Run `docker compose -f docker-compose.hadoop.yml config` to validate configuration.
6. Run `docker compose -f docker-compose.hadoop.yml up -d` to start HDFS; check `docker compose -f docker-compose.hadoop.yml ps` and http://localhost:9870 .
7. Run `docker compose -f docker-compose.hadoop.yml exec namenode hdfs dfs -ls /`.
8. Stop with `docker compose -f docker-compose.hadoop.yml down`.
9. Run `docker compose -f docker-compose.hive.yml up -d` and `docker compose -f docker-compose.hive.yml ps`.
10. Run `docker compose -f docker-compose.hive.yml exec hive-server beeline -u "jdbc:hive2://localhost:10000/" -n hive` and test `SHOW DATABASES;`.
11. Run SQL examples from `sql/sample_queries.sql` and capture genuine outputs.
12. Stop with `docker compose -f docker-compose.hive.yml down`.

Do not use `down -v` unless you deliberately want to remove named volumes. Docker images can be large; image pulls require internet access.
