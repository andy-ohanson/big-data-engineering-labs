# Spark Worldwide Sales Analytics

I used PySpark and Spark SQL in Apache Zeppelin to analyze **49 sales transactions across seven regions**. Sub-Saharan Africa led in total profit and units sold. Europe had the highest average profit per transaction. The choice of metric changed which region ranked first.

## Historical execution evidence

[**Zeppelin execution notebook (10 pages)**](notebooks/ZeppelinAssignment.pdf) · [**Completed report (15 pages)**](reports/Spark_Zeppelin_WorldSales_Submission.pdf)

The notebook preserves the original PySpark code, SQL queries, charts and saved outputs. The report includes the task descriptions, screenshots and interpretation. Both PDFs retain their original pages and searchable text with targeted privacy redactions. The report’s original checklist remains visible.

## Implementation and findings

I loaded a CSV from the Hadoop Distributed File System (HDFS) into a Spark DataFrame, inspected the inferred schema and filtered transactions on two conditions. I grouped records by region, wrote the counts back to HDFS and registered two temporary views for Spark SQL. I used Zeppelin to compare transaction counts, units and financial measures.

| Measure | Leading region | Recorded result |
| --- | --- | ---: |
| Transactions | Sub-Saharan Africa | 15 of 49 |
| Units sold | Sub-Saharan Africa | 81,582 of 243,662 |
| Total profit | Sub-Saharan Africa | 6,548,037.48 |
| Average profit per transaction | Europe | 501,285.25 |

I checked the report against the private CSV. Revenue minus cost equaled profit for all 49 records. The report labels average profit in USD. The source file remains private because redistribution permission is unconfirmed.

## Task evidence

The links open the original screenshots in capture order. Page numbers refer to the Zeppelin notebook.

| Task | Recorded work and result | Evidence |
| --- | --- | --- |
| 1. Load CSV | Read `hdfs:///tmp/worldsales/worldsales.csv` with headers and schema inference. Spark reported 49 rows. | [Load](screenshots/01-load.png) · p. 1 |
| 2. Inspect data | The notebook uses `z.show` and the report shows `show()`. Both display a preview. | [Preview](screenshots/02-preview.png) · pp. 1–2 |
| 3. Inspect schema | `printSchema()` showed 15 fields. Units were integers, financial fields were doubles and dates were strings. | [Schema](screenshots/03-schema.png) · p. 2 |
| 4. Filter | `Units_Sold > 8000` and `Unit_Cost > 500` selected two records, from Senegal and Swaziland. | [Matches](screenshots/04-filter.png) · pp. 2–3 |
| 5. Group by region | Seven regional counts summed to 49. Europe had 12 transactions. | [Counts](screenshots/05-region-counts.png) · p. 3 |
| 6. Create a DataFrame | Stored the grouped counts in `region_df` and confirmed seven rows. | [DataFrame](screenshots/06-regional-dataframe.png) · pp. 3–4 |
| 7. Export to HDFS | Used `coalesce(1)` and wrote a CSV with a header in overwrite mode. Reading it back returned seven rows. | [Write](screenshots/07-hdfs-export.png) · [Read-back](screenshots/07b-read-back.png) · p. 4 |
| 8. Register SQL views | Verified 49 rows in `Salesview` and seven in `Regionview`. | [View counts](screenshots/08-sql-views.png) · pp. 4–5 |
| 9. Compare transactions | Plotted counts from `Regionview` by region. The range was 2–15. | [Line chart](screenshots/09-transaction-chart.png) · pp. 5–6 |
| 10. Sum units | Ranked regions by units sold. Europe followed Sub-Saharan Africa with 67,424. | [Data grid](screenshots/10-units-sold.png) · pp. 6–7 |
| 11. Sum profit | Compared regional profit totals. Europe ranked second with 6,015,422.94. | [Bar chart](screenshots/11-profit-chart.png) · pp. 7–8 |
| 12. Compare financial totals | Sub-Saharan Africa led in revenue, cost and profit. | [Three-series chart](screenshots/12-financial-comparison.png) · pp. 8–9 |
| 13. Average profit | Europe led on average profit. Its 26.65% pie slice represents its share of the sum of regional averages. | [Pie chart](screenshots/13-average-profit.png) · pp. 9–10 |

## Evidence limits

The report flags a missing Task 1 screenshot and uses a placeholder input path. The actual screenshot on report page 2 and the executed notebook on page 1 establish the path and load result. For Task 7, the notebook confirms the write and the report shows the read-back. The directory listing is missing, so the number of `part-*.csv` files remains unverified.

Some notebook outputs carry an “outdated” label, and the printout clips some chart labels and table columns. The report and screenshots provide additional detail. The 49 records support a classroom comparison. A store location decision would also require local demand, operating costs and competition data.
