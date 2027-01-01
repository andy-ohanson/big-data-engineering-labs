# Sqoop data ingestion

I compared three ingestion paths from MySQL’s Sakila sample database using Apache Sqoop 1.4.6 in a Hortonworks HDP 2.6.5 sandbox. I staged actors in the Hadoop Distributed File System (HDFS) before loading Hive, imported customers directly into Hive and used actor IDs as HBase row keys.

| Source | Destination | MySQL rows | Destination rows |
| --- | --- | ---: | ---: |
| `actor` | HDFS → Hive `default.actor` | 200 | 200 |
| `customer` | Hive `default.sqoop_customer` | 599 | 599 |
| `actor` | HBase `hbase_actor` | 200 | 200 |

## Implementation

The [original commands](scripts/sqoop-commands.sh) use Bash, MySQL and Sqoop. Run one section at a time in an isolated sandbox with the MySQL JDBC driver, HDFS, YARN, Hive and HBase. The [Sakila installation guide](https://dev.mysql.com/doc/sakila/en/sakila-installation.html) provides the sample database. The [MySQL license page](https://dev.mysql.com/doc/sakila/en/sakila-license.html) identifies the schema and data as New BSD. Obtain the files from MySQL.

1. Load the schema and sample data, count the source rows and preview the first three actors.
2. Import actors to `/tmp/dump_sqoop` with one mapper. Check the comma-separated output and create the Hive table with the same delimiter. Run the [Hive load](sql/actor-hive.sql) before the direct customer import.
3. Run the [Hive counts](sql/verify-hive.sql). In HBase Shell, [create the table](scripts/create-hbase.hbase) before the final Sqoop import, then [count and look up key 1](scripts/verify-hbase.hbase).

Use fresh destinations. Sakila setup can replace an existing database, and Hive’s `OVERWRITE` can replace table contents and move the staged files. The original sandbox used MySQL root and the Hive service account. For a new environment, use least-privilege accounts and verify the server certificate.

## What the checks established

The Hive load messages displayed zero in the table statistics. The subsequent `COUNT(*)` queries returned 200 and 599. Hive also warned about reduced precision for customer timestamps. Matching counts alone cannot establish field-level accuracy. I checked one actor against MySQL. The HBase lookup returned the same name and last-update value.

## Recorded evidence

The first six screenshots come from the original report at its embedded resolution. The last is the original standalone capture. Masks cover student and infrastructure identifiers.

**1.** MySQL counted 200 actors and 599 customers.

![MySQL counted 200 actors and 599 customers.](screenshots/01-source-counts.png)

**2.** Sqoop previewed actor IDs 1 through 3. Key 1 belongs to Penelope Guiness.

![Sqoop previewed actor IDs 1 through 3. Key 1 belongs to Penelope Guiness.](screenshots/02-actor-preview.png)

**3.** The HDFS job used one mapper and retrieved 200 records.

![The HDFS job used one mapper and retrieved 200 records.](screenshots/03-hdfs-import.png)

**4.** The Hive actor count returned 200 after the staged load.

![The Hive actor count returned 200 after the staged load.](screenshots/04-hive-actors.png)

**5.** The direct customer import produced a Hive count of 599.

![The direct customer import produced a Hive count of 599.](screenshots/05-hive-customers.png)

**6.** The HBase import reported 200 records and zero HDFS bytes written.

![The HBase import reported 200 records and zero HDFS bytes written.](screenshots/06-hbase-import.png)

**7.** HBase counted 200 rows. Key 1 returned the actor’s name and timestamp under details.

![HBase counted 200 rows. Key 1 returned the actor’s name and timestamp under details.](screenshots/07-hbase-lookup.png)
