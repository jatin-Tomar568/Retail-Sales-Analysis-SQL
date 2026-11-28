# Retail Sales Analysis

A PostgreSQL portfolio project that uses retail transaction data to compare product categories, understand purchasing patterns, and identify peak sales months and transaction shifts.

The source CSV contains **2,000 transactions** dated January 1, 2022 through December 31, 2023. After cleaning, **1,997 transactions** remained, representing **911,720 in recorded sales**. The dataset does not specify a currency.

## Project files

| File | Contents |
| --- | --- |
| [retail_sales_analysis.sql](retail_sales_analysis.sql) | Table definition, inspection queries, cleaning statements, and ten business queries |
| [retail_sales.csv](retail_sales.csv) | Raw transaction data |
| [Retail_Sales_Project_Report.pdf](Retail_Sales_Project_Report.pdf) | SQL queries, verified results, and interpretations |

## Dataset and cleaning

Each row is a transaction identified by the primary key `transaction_id`. The dataset includes sale date and time, customer ID, gender, age, product category, unit price, quantity, cost of goods sold (COGS), and recorded total sale. On import, the CSV headers `transactions_id` and `quantiy` map by column position to `transaction_id` and `quantity`.

- Imported dates in day-month-year order and loaded empty numeric fields as SQL `NULL`.
- Removed 3 rows with missing unit price, quantity, COGS, and total sale. Their transaction IDs were 60, 309, and 394.
- Standardized 182 `M` labels and 193 `F` labels to `Male` and `Female`, respectively.
- Verified the 1,997 cleaned records, 911,720 overall sales, and absence of duplicate transaction IDs. All ten business-query outputs also matched independent calculations from the CSV.

## Business questions and results

| # | Business question | Verified result |
| --- | --- | --- |
| 1 | Which sales were made on November 5, 2022? | 11 transactions |
| 2 | Which November 2022 Clothing transactions had a quantity greater than 2? | 29 transactions |
| 3 | What were the total sales and transaction counts by category? | Electronics 313,810 / 684, Clothing 311,070 / 701, Beauty 286,840 / 612 |
| 4 | What was the average age on Beauty transactions? | 40.39 years across 612 transactions, with repeat customers counted on each transaction |
| 5 | Which transactions exceeded 1,000 in recorded sales? | 306 transactions, sorted by sale amount |
| 6 | How many transactions did each gender record in each category? | Beauty 316 Female / 296 Male, Clothing 348 Female / 353 Male, Electronics 354 Female / 330 Male |
| 7 | Which month had the highest sales in each year? | December 2022 at 72,880 and December 2023 at 69,145 |
| 8 | Who were the top five customers by total sales? | ID 3 at 38,440, ID 1 at 30,750, ID 5 at 30,405, ID 2 at 25,295, ID 4 at 23,580 |
| 9 | How many unique customers purchased in each category? | Clothing 149, Electronics 144, Beauty 141 |
| 10 | How many transactions occurred in each shift? | Evening 1,062, morning 558, afternoon 377 |

Electronics led total sales, while Clothing had the most transactions and the broadest customer reach. December led sales in both years covered by the CSV, and the evening shift accounted for 53.2% of cleaned transactions.

## Run locally

1. Place the three project files and this README in the same folder. Open a terminal in that folder and connect to a dedicated PostgreSQL database named `retail` using `psql -d retail`. Create the database first if needed.
2. Run only the `DROP TABLE IF EXISTS` and `CREATE TABLE` statements from `retail_sales_analysis.sql`. The drop statement removes any existing `retail_sales` table and its data.
3. In the same `psql` session, set the date format and import the CSV. The import skips the header and maps columns by position.

   ```sql
   SET DateStyle TO 'ISO, DMY';
   \copy retail_sales FROM 'retail_sales.csv' WITH (FORMAT csv, HEADER true)
   ```

4. Run the rest of `retail_sales_analysis.sql` starting at the first `SELECT * FROM retail_sales;`. Run the cleaning statements before the business queries. The first inspection should show 2,000 rows, and the inspection after deletion should show 1,997.

## SQL techniques

- Filtering by date, category, quantity, and sale amount
- Grouping and aggregation with `SUM`, `COUNT`, `COUNT(DISTINCT ...)`, and `AVG`
- Conditional updates and shift classification with `CASE`
- Monthly aggregation in a CTE and annual ranking with `RANK() OVER (PARTITION BY ...)`

The time windows use noon and 6:00 PM as boundaries. Morning is before noon, afternoon is noon to before 6:00 PM, and evening starts at 6:00 PM. The monthly ranking query returns only rank-one months and includes ties. Sales totals use the recorded `total_sale` column.

## Acknowledgment

This project was developed with guidance from an online SQL tutorial as part of my hands-on learning in data analytics. Through this project, I strengthened my understanding of SQL, data cleaning, exploratory data analysis, and business problem-solving.

[Project video tutorial](https://youtu.be/2DJ_LosMvjo?si=lrJjwMeDSVKROboK)
