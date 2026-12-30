# Superstore Profitability Analysis

## Project Objective
This project analyzes Sample Superstore sales data (2014–2017) to understand why high sales do not always lead to high profit, focusing on discounts, products, and regions.

## Data Source
Sample Superstore dataset from Kaggle (vivek468), downloaded in December 2026. Cleaned data: 9,993 rows.

## Tools
Excel, PostgreSQL, Python (Google Colab), R, Tableau, GitHub

## Dashboard
[View the interactive dashboard on Tableau Public](https://public.tableau.com/views/SuperstoreProfitabilityDashboard_17986271972360/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

## Key Findings
- Total sales were $2.30M with $286.4K profit (12.5% margin).
- Order lines discounted above 20% lost a combined $135.4K.
- Tables (-$17.7K) and Bookcases (-$3.5K) were the biggest loss makers.
- Central had the lowest regional margin (7.9%), compared with 14.9% in the West.

## Recommendations
1. Limit discounts to 20%.
2. Review pricing and discounts for Tables and Bookcases.
3. Investigate the causes of low margin in the Central region.

## Project Structure
- `notebooks/` – data collection, cleaning, and R analysis
- `excel/` – pivot table analysis
- `sql/` – PostgreSQL scripts
