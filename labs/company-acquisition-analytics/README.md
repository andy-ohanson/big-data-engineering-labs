# Company Acquisition Analytics

For a Big Data midterm, I used Hadoop, Hive and Spark to compare **15 companies** for an acquisition screening exercise. I checked **2,823 valid sales records** and **249 employee records**, then built six analyses in Apache Zeppelin. The results show how the leading company changes with the measure used.

## Historical Execution Evidence

[**Original Zeppelin execution notebook (15-page PDF)**](notebooks/company-acquisition-analysis.pdf) · [Zeppelin JSON export](notebooks/company-acquisition-analysis.json) · [Detailed analysis and 25 screenshots](docs/analysis.md)

The PDF preserves the original pages, code, charts and conclusion. The JSON contains the saved paragraph sequence, queries and outputs. Both are redacted copies. The [analysis report](docs/analysis.md#evidence-and-privacy) explains the differences between the exports and the privacy edits.

## Data architecture and implementation

- **Storage.** I placed the company, sales and employee CSVs in Hadoop Distributed File System (HDFS) directories. Hive exposed the company data as `default.company`.
- **Preparation.** PySpark inferred the sales and employee schemas. I required an order number, company ID, revenue and product line on each sales row, then selected five employee fields.
- **Analysis.** I created `Salesview`, `Empview` and `Companyview` in Spark. I joined on company ID, grouped with Spark SQL and used Zeppelin to display tables and charts.

## Findings

| Business question | Recorded result |
| --- | --- |
| Which product line generated the most revenue? | Classic Cars led seven lines with **3,919,615,660 revenue units**. |
| How did sales vary across companies? | The comparison covered **105 company and product-line pairs**. Humber Technology Group recorded **325,472.51** in Classic Cars sales. |
| Who led in Classic and Vintage Cars combined? | Modi Enterprises recorded **451,048,770 revenue units**. |
| Which company had the lowest payroll-to-revenue ratio? | Blackwell Inc recorded **0.1927%**. The follow-up query ranked **13 employees** by salary. |
| Which company and line had the strongest quarter? | Humber Technology Group recorded **85,077,670 revenue units** for Classic Cars in **Q4 2003**. |

## Skills and limitations

The work demonstrates CSV ingestion, schema inspection, null filtering, SQL joins, aggregation, ranking, reconciliation and business intelligence visualization. The [six SQL queries](docs/analysis.md#analysis-and-results) use the original notebook text.

The source uses separate `SALES` and `REVENUE` fields. Currency, salary period and unit compatibility are unconfirmed. The ratios describe the supplied records. Profitability and acquisition value require expenses, liabilities, cash flow and valuation data. The raw datasets remain private. I reviewed the saved execution without rerunning it.
