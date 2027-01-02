# Big Data Engineering Labs

These projects cover data ingestion, NoSQL modeling and business analytics. I used Apache Sqoop to move relational data into Hadoop, HBase to track product reviews and Spark SQL to compare companies for an acquisition screening exercise.

| Lab | Skills | Recorded result |
| --- | --- | --- |
| [Apache Pig Data Transformation](labs/pig-data-transformation/README.md) | Pig Latin, HDFS, batch processing, Hive, Spark SQL | I transformed text into word counts and classified 13 words with more than eight occurrences. [Pig commands](labs/pig-data-transformation/screenshots/01-pig-latin.png) · [Zeppelin report](labs/pig-data-transformation/reports/pigAssignment.pdf) |
| [HBase–Hive Integration](labs/hbase-hive-integration/README.md) | HiveQL, HDFS, HBase, NoSQL row keys, data validation | I mapped a Hive external table to HBase and verified 100 records through both interfaces. [Mapping](labs/hbase-hive-integration/screenshots/11-storage-mapping.png) · [Count and lookup](labs/hbase-hive-integration/screenshots/15-count-and-get.png) |
| [Spark Worldwide Sales Analytics](labs/spark-worldwide-sales/README.md) | PySpark, DataFrames, HDFS, Spark SQL, Zeppelin | I compared 49 transactions across seven regions. Sub-Saharan Africa led in total profit and Europe led in average profit per transaction. [Execution notebook](labs/spark-worldwide-sales/notebooks/ZeppelinAssignment.pdf) · [Report](labs/spark-worldwide-sales/reports/Spark_Zeppelin_WorldSales_Submission.pdf) |
| [Company Acquisition Analytics](labs/company-acquisition-analytics/README.md) | Hive, PySpark, Spark SQL, Zeppelin, business intelligence | I compared 15 companies using 2,823 valid sales records. Classic Cars led with 3,919,615,660 revenue units. [Historical notebook](labs/company-acquisition-analytics/notebooks/company-acquisition-analysis.pdf) · [Analysis report](labs/company-acquisition-analytics/docs/analysis.md) |
| [Sqoop data ingestion](labs/sqoop-data-ingestion/README.md) | Batch ingestion, HDFS staging, Hive SQL, reconciliation | [200 actors](labs/sqoop-data-ingestion/screenshots/04-hive-actors.png) and [599 customers](labs/sqoop-data-ingestion/screenshots/05-hive-customers.png) matched the source counts in Hive. [HBase](labs/sqoop-data-ingestion/screenshots/07-hbase-lookup.png) also returned 200 actors. |
| [HBase product reviews](labs/hbase-product-reviews/README.md) | Row keys, column families, filtering, cell versions | The final scan returned three reviews. [Rating history](labs/hbase-product-reviews/screenshots/11-cell-history.png) showed the change from 5 to 4. |

Each project links to the original queries or commands and recorded evidence from my Hadoop coursework.
