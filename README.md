# Task 6 - Sales Trend Analysis Using Aggregations

## Objective
Analyze monthly sales trends from the online_sales table by calculating:
- Total monthly revenue
- Total number of orders

## Steps
1. Created `online_sales` table
2. Inserted sample data
3. Used aggregation functions:
   - SUM(amount) → total revenue
   - COUNT(DISTINCT order_id) → total orders
4. Grouped data by month and year using `EXTRACT()` / `YEAR()` / `strftime()`
5. Ordered results chronologically

## Insights
- July had the highest revenue (₹1200)
- March and April were also strong months
- Sales show consistent monthly growth trend


Created By
SADDALA HARSHITHA
