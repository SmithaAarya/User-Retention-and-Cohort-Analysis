**Customer Cohort \& Retention Analysis using SQL**



***Project Overview***



Understanding customer retention is critical for product and business growth.

This project performs cohort analysis on retail transaction data to study customer purchasing behavior and measure retention over time.



Using SQL-based data analysis, the project identifies customer cohorts based on their first purchase date and tracks how frequently they return in subsequent months. This helps reveal patterns in customer engagement and retention.





***Objectives***



\* Clean and prepare raw transaction data

\* Identify customer cohorts based on first purchase date

\* Measure monthly customer retention

\* Analyze customer behavior and purchase patterns

\* Generate business insights from transactional data



***Dataset***



Dataset used: Online Retail Dataset



The dataset contains retail transaction data including:



\* Invoice number

\* Product details

\* Quantity purchased

\* Purchase timestamp

\* Customer ID

\* Country



Total records analyzed: 541,909 transactions





***Tools and Technologies***



\* MySQL

\* SQL

\* Excel (Data inspection)

\* GitHub (Project documentation)





***Key Analysis Performed***



***Data Cleaning***



\* Removed records with missing customer identifiers

\* Verified dataset time range and transaction consistency



***Customer Cohort Identification***



Customers were grouped based on the month of their first purchase.



***Example:***



| CustomerID | Cohort Month |

| ---------- | ------------ |

| 12346      | 2010-12      |

| 12347      | 2011-01      |



***Retention Tracking***



Customer activity was tracked month-by-month after their first purchase to determine retention.



***Example Cohort Table:***



| Cohort Month | Month 0 | Month 1 | Month 2 |

| ------------ | ------- | ------- | ------- |

| 2010-12      | 100%    | 38%     | 27%     |

| 2011-01      | 100%    | 42%     | 31%     |



This table shows how many customers return after their initial purchase.





***Business Insights Generated***



Additional analysis was performed to understand:



\* Top revenue-generating countries

\* Highest spending customers

\* Monthly revenue trends

\* Most popular products





***Key Insights***



\* Customer retention drops significantly after the first purchase month.

\* A large percentage of customers make only one purchase, highlighting opportunities to improve repeat engagement.

\* Certain months show higher customer acquisition, indicating possible seasonal trends.

\* A small group of customers contributes a large portion of total revenue.





**Project Structure**



CohortAnalysis

│

├── dataset

│   └── online\_retail.csv

│

├── SQL\_Queries

│   └── query.sql

│

└── README.md





***Why This Project Matters***



Customer retention is one of the most important metrics for product and business growth.



Through SQL-based analysis, this project demonstrates how data can be used to:



\* understand customer behavior

\* identify retention patterns

\* support data-driven decision making



***Skills Demonstrated***



\* SQL data cleaning and transformation

\* Cohort analysis

\* Customer retention analysis

\* Business insight generation

\* Analytical thinking and data interpretation



***Author***



Smitha M B

Computer Science Student | Aspiring Product Analyst



Interested in using data to understand user behavior and support product decisions.

