# Big Data Engineering Labs

I used Apache Sqoop to move relational data into Hadoop and checked the results against MySQL. In a separate HBase lab, I modeled product reviews and retrieved the previous rating after an update.

| Lab | Skills | Recorded result |
| --- | --- | --- |
| [Sqoop data ingestion](labs/sqoop-data-ingestion/README.md) | Batch ingestion, HDFS staging, Hive SQL, reconciliation | [200 actors](labs/sqoop-data-ingestion/screenshots/04-hive-actors.png) and [599 customers](labs/sqoop-data-ingestion/screenshots/05-hive-customers.png) matched the source counts in Hive. [HBase](labs/sqoop-data-ingestion/screenshots/07-hbase-lookup.png) also returned 200 actors. |
| [HBase product reviews](labs/hbase-product-reviews/README.md) | Row keys, column families, filtering, cell versions | The final scan returned three reviews. [Rating history](labs/hbase-product-reviews/screenshots/11-cell-history.png) showed the change from 5 to 4. |

These are results from my coursework in a Hadoop sandbox. Each lab links to the original commands and selected execution screenshots. The counts establish how many records arrived. The row lookups show how individual values survived an import or update.
