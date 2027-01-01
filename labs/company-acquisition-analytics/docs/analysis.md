# Company acquisition analysis

The coursework asked which companies warranted further review for Uptown Top Ranking Inc. I compared product demand, company sales, revenue concentration and recorded payroll. The evidence below follows the original screenshot order. Each analysis links to the SQL extracted from the corresponding Zeppelin paragraph.

## Data preparation

I loaded the sales and employee CSVs from HDFS using `header=True` and `inferSchema=True`. I removed sales rows with null `ORDERNUMBER`, `CompanyID`, `REVENUE` or `PRODUCTLINE`. The saved counts were **2,823 sales records** and **249 employee records**. The employee projection retained the ID, first and last names, salary and company ID.

The Hive preview contained a header row with a null company ID and the literal value `Name`. The inner joins on company ID exclude that row. The saved notebook retains the original preview.

**1.** The Zeppelin notebook states the acquisition objective and lists the three inputs.

![The Zeppelin notebook states the acquisition objective and lists the three inputs.](../screenshots/01-objective.png)

**2.** PySpark reads the sales and employee files and prints the schemas.

![PySpark reads the sales and employee files and prints the schemas.](../screenshots/02-load-schemas.png)

**3.** The sales filter checks four fields. The employee projection retains five.

![The sales filter checks four fields. The employee projection retains five.](../screenshots/03-clean-records.png)

**4.** Spark creates the two temporary views and previews sales.

![Spark creates the two temporary views and previews sales.](../screenshots/04-temporary-views.png)

**5.** The employee preview confirms the selected columns.

![The employee preview confirms the selected columns.](../screenshots/05-employee-preview.png)

**6.** Spark reads the Hive table and creates Companyview.

![Spark reads the Hive table and creates Companyview.](../screenshots/06-hive-company.png)

**7.** The company preview shows a header row with a null ID.

![The company preview shows a header row with a null ID.](../screenshots/07-company-preview.png)

## Analysis and results

### 1. Revenue by product line

[SQL](../sql/01-revenue-by-product-line.sql) · [Saved table](../results/01-revenue-by-product-line.csv) · PDF pages 5–6

I summed `REVENUE` by product line across all sales records. Classic Cars led with **3,919,615,660 revenue units**, followed by Vintage Cars at **1,903,150,840**. Trains had the smallest total at **226,243,470**. Classic Cars represented about **39.1%** of the seven saved totals.

**8.** The revenue query groups by product line and sorts descending.

![The revenue query groups by product line and sorts descending.](../screenshots/08-product-line-totals.png)

**9.** The pie chart compares all seven product lines.

![The pie chart compares all seven product lines.](../screenshots/09-product-line-chart.png)

### 2. Sales by company and product line

[SQL](../sql/02-sales-by-company.sql) · [Saved table](../results/02-sales-by-company.csv) · PDF pages 6–8

I joined sales to the company view and summed `SALES` for each company and product line. The saved table contains **105 distinct pairs** across 15 companies and seven lines. Humber Technology Group’s Classic Cars total of **325,472.51** was the largest cell. The chart uses company names as categories, so the lines compare companies rather than changes over time.

**10.** The sales comparison joins on CompanyID and groups by company and line.

![The sales comparison joins on CompanyID and groups by company and line.](../screenshots/10-sales-query.png)

**11.** The result table shows company and product-line pairs.

![The result table shows company and product-line pairs.](../screenshots/11-sales-table.png)

**12.** The line chart compares sales by product line across companies.

![The line chart compares sales by product line across companies.](../screenshots/12-sales-chart.png)

### 3. Combined car revenue

[SQL](../sql/03-vehicle-revenue.sql) · [Saved table](../results/03-vehicle-revenue.csv) · PDF pages 8–10

I restricted the comparison to Classic Cars and Vintage Cars and ranked the companies by combined `REVENUE`. Modi Enterprises led at **451,048,770 revenue units**, followed by Humber Technology Group at **435,933,670** and Blackwell Inc at **414,682,170**.

**13.** The vehicle analysis selects Classic Cars and Vintage Cars.

![The vehicle analysis selects Classic Cars and Vintage Cars.](../screenshots/13-vehicle-scope.png)

**14.** The descending table places Modi Enterprises first.

![The descending table places Modi Enterprises first.](../screenshots/14-vehicle-ranking.png)

**15.** The bar chart ranks the combined revenue of the two lines.

![The bar chart ranks the combined revenue of the two lines.](../screenshots/15-vehicle-chart.png)

### 4. Payroll relative to revenue

[SQL](../sql/04-payroll-ratio.sql) · [Saved table](../results/04-payroll-ratio.csv) · PDF pages 10–12

I aggregated payroll and revenue separately by company before joining the totals. This avoids repeating each salary for every sales row. I excluded nonpositive revenue and sorted the percentages from lowest to highest. Blackwell Inc ranked first. Its recorded salary total of 1,415,705 divided by revenue of 734,585,070, multiplied by 100, gives **0.1927%** to four decimal places.

**16.** The payroll comparison starts with separate salary and revenue totals.

![The payroll comparison starts with separate salary and revenue totals.](../screenshots/16-payroll-method.png)

**17.** The query joins company-level aggregates and orders by ratio.

![The query joins company-level aggregates and orders by ratio.](../screenshots/17-payroll-query.png)

**18.** Blackwell Inc has the lowest recorded ratio at 0.1927%.

![Blackwell Inc has the lowest recorded ratio at 0.1927%.](../screenshots/18-payroll-ratios.png)

**19.** The ascending bar chart compares the company ratios.

![The ascending bar chart compares the company ratios.](../screenshots/19-payroll-chart.png)

### 5. Employee salary ranking

[SQL](../sql/05-employee-ranking.sql) · PDF pages 12–13

I used the lowest-ratio company from the previous step to filter the employee view and sort by salary descending. The saved result contains **13 Blackwell Inc records**. Their salaries sum to the same company total used in the ratio. The individual identifiers, names and pay values are masked throughout the evidence.

**20.** The original query ranks Blackwell Inc employees by salary.

![The original query ranks Blackwell Inc employees by salary.](../screenshots/20-employee-query.png)

**21.** The continued ranking and interpretation retain the company context.

![The continued ranking and interpretation retain the company context.](../screenshots/21-employee-ranking.png)

### 6. Highest quarterly revenue

[SQL](../sql/06-highest-quarter.sql) · [Saved table](../results/06-highest-quarter.csv) · PDF pages 13–15

I grouped by company, product line, quarter and year, then sorted the sum of `REVENUE` descending and selected one row. **Humber Technology Group** recorded **85,077,670 revenue units** from **Classic Cars in Q4 2003**. This is a single company and product-line quarter. The query returns one row even if multiple groups tie.

**22.** The quarterly query groups by company, line, quarter and year.

![The quarterly query groups by company, line, quarter and year.](../screenshots/22-quarter-method.png)

**23.** The top row identifies Humber Technology Group, Classic Cars, Q4 2003.

![The top row identifies Humber Technology Group, Classic Cars, Q4 2003.](../screenshots/23-quarter-result.png)

**24.** The interpretation records 85,077,670 revenue units for the quarter.

![The interpretation records 85,077,670 revenue units for the quarter.](../screenshots/24-quarter-interpretation.png)

**25.** The final conclusion describes the results as screening indicators.

![The final conclusion describes the results as screening indicators.](../screenshots/25-conclusion.png)

## Checks and limitations

I compared the saved notebook results with the submission report and the five aggregate CSVs. The following checks use the saved values without executing the queries again.

- The seven product-line totals and 15 company revenue totals each sum to **10,032,628,850 revenue units**.
- The two car lines sum to **5,822,766,500 revenue units**, matching the combined company ranking.
- Each of the 15 reported payroll percentages agrees with its saved totals to four decimal places.
- In the five-row preview, `REVENUE` is 1,000 times `SALES`. The same numerical relationship holds for the saved company and product-line totals. This observation establishes no currency or conversion rule. I retained each field’s original scale.

The salary period, expense coverage and compatibility of the units are unknown. Revenue alone cannot establish profit. A purchase decision would require operating costs, liabilities, cash flow and valuation.

## Evidence and privacy

The [PDF](../notebooks/company-acquisition-analysis.pdf) is the original 15-page Zeppelin printout with targeted redactions. Some columns and chart labels were already clipped by the browser, and some results were marked outdated. The screenshots and [JSON export](../notebooks/company-acquisition-analysis.json) provide the corresponding saved tables. The JSON has 31 paragraphs, including 30 finished paragraphs and a final empty `READY` paragraph. The later conclusion appears in the PDF and screenshot 25.

The public copies mask student and infrastructure identifiers, the notebook address, a personal name in the scenario, order identifiers, customer details and individual employee information. The JSON preserves paragraph order, code, statuses, chart settings and aggregate results. Sensitive fields in saved previews and the salary ranking are marked `[redacted]`. The notebook ID was replaced and session metadata removed. The PDF retains searchable text outside the redactions.

All 25 screenshots came from the Word evidence document in original order and at original dimensions. The five aggregate CSVs came from the portfolio archive. The SQL files preserve the original query bodies without Zeppelin’s `%sql` interpreter directive. The source datasets, private academic submission and assignment materials stay outside the repository.
