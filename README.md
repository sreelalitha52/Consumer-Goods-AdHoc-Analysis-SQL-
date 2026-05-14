# Consumer Goods Ad Hoc Analysis — SQL Server

## Project Overview
This project analyses sales, product and customer data for **AtliQ Hardware**, 
a computer hardware company selling products across multiple countries. 
The management team required data-driven answers to 10 key business questions 
to support strategic decision making.

## Tools Used
- **SQL Server** (SSMS)
- **SQL** — Joins, CTEs, Window Functions, Subqueries, Aggregations

## Database Tables
| Table | Description |
|-------|-------------|
| dim_customer | Customer details across markets and regions |
| dim_product | Product details by division, segment and category |
| dim_date | Date table with fiscal year and quarter |
| fact_gross_price | Product pricing by fiscal year |
| fact_manufacturing_cost | Manufacturing costs by product and year |
| fact_pre_invoice_deductions | Customer discount percentages |
| fact_sales_monthly | Monthly sales transactions |

## Business Questions Answered
1. Which markets does Atliq Exclusive operate in within the APAC region?
2. What is the percentage increase of unique products in 2021 vs 2020?
3. What is the unique product count for each segment?
4. Which segment had the most increase in unique products in 2021 vs 2020?
5. Which products have the highest and lowest manufacturing costs?
6. Top 5 customers with highest average pre invoice discount in India for 2021?
7. What is the gross sales amount for Atliq Exclusive each month?
8. Which quarter of 2020 had the maximum total sold quantity?
9. Which channel contributed the most gross sales in 2021 and what was its percentage?
10. Top 3 products in each division with highest sold quantity in 2021?

## Key SQL Concepts Used
- **JOINs** — Combining multiple tables
- **CTEs** — Common Table Expressions for cleaner queries
- **Window Functions** — RANK() OVER(PARTITION BY) for rankings
- **Subqueries** — Finding MAX and MIN values
- **Aggregations** — SUM, COUNT, AVG, ROUND
- **CASE WHEN** — Conditional logic

## Project Structure
atliq_hardware_queries.sql — All 10 business queries
- Screenshots/ 
- Q1_result.png 
- Q2_result.png
- Q3_result.png
- Q4_result.png
- Q5_result.png
- Q6_result.png
- Q7_result.png
- Q8_result.png
- Q9_result.png
- Q10_result.png
- README.md 
