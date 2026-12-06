# Banking Transaction Analysis & MIS Dashboard

## Project overview
An Excel-based banking MIS and transaction analysis project built around a transaction dataset covering January–December 2025. The workbook combines transaction records with branch master data and monthly branch targets to explore transaction activity, processing outcomes, channel mix, and branch performance.

**Tools used:** Microsoft Excel  
**Techniques demonstrated:** Excel Tables, INDEX-MATCH, IF, TEXT, PivotTables, aggregation, dashboard charts and business reporting.

> **Dataset note:** The workbook's data dictionary describes `Account_ID` as a simulated account reference. Treat the dataset as practice/demo data, not production banking data. Do not represent it as confidential bank data or real customer information.

## Repository contents
| File | Description |
|---|---|
| `banking_data_analysis.xlsx` | Original workbook containing raw data, transformation formulas, pivot analysis and dashboard |
| `transactions.csv` | Export of the raw transaction table with Excel serial dates converted to ISO-style dates |
| `branch_master.csv` | Branch lookup/master data |
| `monthly_targets.csv` | Monthly target table for each branch |
| `data_dictionary.csv` | Field definitions and notes |
| `sql_analysis.sql` | Optional SQL queries to extend the project |
| `analysis_findings.md` | Summary of descriptive findings and interpretation cautions |

## Business questions
1. How many transactions were recorded during the reporting period?
2. What is the total recorded transaction value?
3. What proportion of transactions were successful, failed, or pending?
4. Which transaction channels account for the highest transaction value?
5. Which transaction types contribute the most transaction value?
6. How does activity vary by month?
7. Which branches and regions have the highest recorded transaction value?
8. What additional validation is needed before reporting target achievement?

## Workbook methodology
1. Start with the raw transaction table.
2. Use `Branch_ID` to bring branch name, region, manager label and city from the branch master using INDEX-MATCH.
3. Derive a month-year reporting field from the transaction date using TEXT.
4. Calculate successful transaction value using an IF condition on transaction status.
5. Calculate deposit value using an IF condition on transaction type.
6. Build PivotTables to summarise monthly performance, branch performance, channel performance, transaction status and transaction type.
7. Present selected summaries in the Excel MIS dashboard.

## Headline findings
The source workbook contains 5,000 transaction rows, 12 branches, 4 regions and dates spanning 1 January to 31 December 2025.

- Total recorded transaction value: **₹15,446,382.47**.
- Successful transactions: **4,703 (94.06%)**.
- Failed transactions: **210 (4.20%)**.
- Pending transactions: **87 (1.74%)**.
- Successful transaction value: **₹14,515,349.84**.
- UPI has the highest channel transaction value: **₹5,161,826.38**.
- Deposit is the most frequent transaction type: **1,145 transactions**.
- Mumbai Andheri has the highest branch transaction value: **₹1,991,473.79**.
- September has the highest monthly deposit value in the workbook's pivot summary: **₹419,589.16**.

See `analysis_findings.md` for interpretation and caveats.

## Data model
- `transactions.csv` is the transaction fact table.
- `branch_master.csv` is the branch dimension / lookup table, joined using `Branch_ID`.
- `monthly_targets.csv` contains branch-month target records, keyed by `Branch_ID` and `Month`.

## Important analytical caveats
- Transaction amount is not the same as revenue or profit. Do not describe the largest transaction-value branch as the most profitable branch.
- The target fields are named `Deposit_Target_INR` and `Transaction_Target`, but their units and business definitions are not explained clearly enough to calculate target achievement reliably. Confirm their meaning before making target-versus-actual claims.
- A failed or pending transaction's recorded amount is included in total attempted transaction value. The successful amount is a separate metric.
- This is a descriptive analysis of the supplied dataset; it does not establish causation or predict future performance.

## How to use
1. Open `banking_data_analysis.xlsx` in Microsoft Excel to inspect formulas, PivotTables and the dashboard.
2. Use the CSV files for independent analysis in SQL, Python, Power BI or another spreadsheet tool.
3. Run and adapt the queries in `sql_analysis.sql` after loading the CSV files into a SQL database.
4. Review `analysis_findings.md` before presenting conclusions.

## Suggested future improvements
- Rebuild the analysis in SQL and document query outputs.
- Build a Power BI dashboard with month, region, branch, channel and status filters.
- Validate target definitions and calculate achievement only after confirming units.
- Add exception analysis for failed and pending transactions.
- Add a data-quality report and reconciliation checks.

## Author
**[Anshul Pachlaniya]**  
Entry-level Data Analyst | Excel | SQL | Business Analysis

