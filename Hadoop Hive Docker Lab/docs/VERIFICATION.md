# Verification and evidence checklist

- [ ] `docker compose -f docker-compose.hadoop.yml config` succeeds
- [ ] Hadoop containers run without repeated restarts
- [ ] NameNode UI displays at localhost:9870
- [ ] `hdfs dfs -ls /` executes successfully
- [ ] Hive container runs and Beeline connects
- [ ] `SHOW DATABASES;` executes
- [ ] Example SQL creates and queries a table
- [ ] Capture authentic screenshots in `screenshots/`
- [ ] Record Docker version, image tags, and any environment-specific fixes

This reconstruction has not been executed on the user's machine by the assistant. Do not report checks as complete before verifying them.
