# Run one section at a time in the VM.
# Source setup from the extracted sakila-db directory.
mysql -u root -p < sakila-schema.sql
mysql -u root -p < sakila-data.sql
mysql -u root -p -e "SELECT COUNT(*) AS actor_rows FROM sakila.actor; SELECT COUNT(*) AS customer_rows FROM sakila.customer;"
sqoop list-databases --connect jdbc:mysql://localhost/ --username root -P
sqoop list-tables --connect jdbc:mysql://localhost/sakila --username root -P
sqoop eval --connect jdbc:mysql://localhost/sakila --username root -P --query 'SELECT * FROM actor ORDER BY actor_id LIMIT 3'

# Staged actor import. Run sql/actor-hive.sql after this section.
sqoop import --connect jdbc:mysql://localhost/sakila --username root -P --table actor --target-dir /tmp/dump_sqoop -m 1
hdfs dfs -ls /tmp/dump_sqoop
hdfs dfs -cat /tmp/dump_sqoop/part-m-00000 | head -n 5
sqoop create-hive-table --connect jdbc:mysql://localhost/sakila --username root -P --table actor --fields-terminated-by ','

# Direct customer import.
sudo -u hive sqoop import --connect jdbc:mysql://localhost/sakila --username root -P --table customer --hive-import --hive-table sqoop_customer

# Run scripts/create-hbase.hbase in HBase Shell before this line.
sqoop import --connect jdbc:mysql://localhost/sakila --username root -P --table actor --hbase-table hbase_actor --column-family details --hbase-row-key actor_id -m 1
