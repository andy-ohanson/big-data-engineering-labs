# HBase–Hive Integration

I used HiveQL to inspect product records in Hadoop and mapped an HBase table to an external Hive table. I verified **100 records** in Hive and HBase, then checked a single row across both interfaces to confirm that its quantity and decimal price survived the integration.

[Execution report (10 pages)](reports/hbase-hive-execution.pdf) · [HBase mapping](screenshots/11-storage-mapping.png) · [Native HBase count and lookup](screenshots/15-count-and-get.png)

## Implementation

1. **HDFS and Hive.** I inspected the CSV in `/tmp/product/` and previewed five rows in `raw_hive_product`. After a Hive parse error and an empty preview, I used a typed projection from the raw table into `ext_hive_product`. The captured query casts IDs and quantities to `INT` and prices to `DOUBLE`, preserving fractional prices in the displayed rows.
2. **HBase mapping.** I created `Product` with the `details` column family. Hive’s `SHOW CREATE TABLE` output confirms that `ext_hbase_product` uses `HBaseStorageHandler` and `HBaseSerDe`. The string ID maps to the row key. The other five fields map to `details:item`, `details:fullname`, `details:quantity`, `details:price` and `details:item_type`.
3. **Verification.** I compared the Hive counts with the native HBase count and scan. The lookup for key `1` returned five cells. Its quantity of **3**, price of **38.94** and category of **Storage & Organization** agreed with the source. The scan order `1, 10, 100, 11` illustrates how string keys sort.

## Recorded commands

These commands appear in the screenshots. The report preserves the original query text and output, including intermediate errors.

```sql
SELECT COUNT(*) FROM ext_hive_product;
SHOW CREATE TABLE ext_hbase_product;
select * from default.ext_hbase_product LIMIT 5;
select count(*) from default.ext_hbase_product;
```

```text
create 'Product', 'details'
describe 'Product'
count 'Product'
get 'Product', '1'
scan 'Product', {COLUMNS => 'details:fullname'}
scan 'Product', {COLUMNS => 'details:fullname', LIMIT => 5}
```

## Execution evidence

| Stage | Original captures in order | Observed result |
| --- | --- | --- |
| HDFS | [Directory](screenshots/01-hdfs-directory.png) · [File preview](screenshots/02-source-preview.png) | One CSV listed, 8,254 bytes. |
| Hive | [Session](screenshots/03-hive-session.png) · [Databases](screenshots/04-databases.png) · [Raw preview](screenshots/05-raw-hive-preview.png) | Five records displayed. A replacement character in one item name indicates a possible encoding issue. |
| Typed staging | [Load attempt](screenshots/06-typed-load.png) · [Count query](screenshots/07-count-query.png) · [Result](screenshots/08-hive-count.png) | The later Hive count returned 100. |
| HBase and Hive | [Table creation](screenshots/09-product-table.png) · [Definition](screenshots/10-show-create.png) · [Mapping](screenshots/11-storage-mapping.png) | `Product` was enabled with one column family. |
| Read-back | [Hive preview](screenshots/12-mapped-preview.png) · [Hive count](screenshots/13-mapped-count.png) · [Scan tail](screenshots/14-scan-tail.png) · [Count and key lookup](screenshots/15-count-and-get.png) | The mapped Hive table and native HBase both returned 100 rows. |
| Column projection | [Full-name scan](screenshots/16-fullname-scan.png) · [Count and limited scan](screenshots/17-fullname-count.png) | The projection returned 100 rows. The limited scan returned five. |

## Evidence limits

The private CSV contains 100 distinct IDs. Matching counts and a sample lookup support the integration, but they cannot establish equality across every field. The screenshots show the populated destination without capturing the Hive-to-HBase insert statement or its completion log. The full initial Hive table definition is also outside the visible capture.

The source contains **21** rows labeled `Paper`. No screenshot shows an executed HBase value filter for this category. The recorded `fullname` scan selects a column across rows.

The report copy retains all ten pages and 17 screenshots. I removed instructor instructions and masked personal names, student and infrastructure identifiers. The raw data and original submissions remain private. I reviewed the saved evidence without rerunning the lab.
