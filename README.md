# End-To-End Business Intelligence Dashboard (Olist E-Commerce)

![End-To-End Business Intelligence Dashboard](End-To-End_BI_Dashboard.png)

**Live dashboard:** https://public.tableau.com/app/profile/kommu.sri.lakshmi/viz/End-To-EndBusinessIntelligenceDashboard/End-To-EndBusinessIntelligenceDashboard

## What I wanted to find out
How is this online store doing, which states and products bring in the most money, and do late deliveries hurt customer reviews?

## The data
I used the Brazilian E-Commerce Public Dataset by Olist from Kaggle. It's a public practice dataset with 9 linked tables (orders, order items, customers, products, payments, reviews, sellers, geolocation and a category translation file). The money is in Brazilian reais (R$).

The dataset is too big to upload here, so you can download it from Kaggle: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

## Tools I used
- **SQL (SQLite):** loaded all 9 files into a database, joined the tables and wrote the queries
- **Python (pandas, matplotlib):** checked whether late deliveries lead to lower review scores
- **Excel:** built pivot tables to double check my SQL totals
- **Tableau Public:** built the dashboard

## How I did it
1. Imported the 9 CSV files into a SQLite database with DB Browser for SQLite.
2. Joined orders, order items, customers and products into one view called `sales_data`, keeping only delivered orders (110,197 rows).
3. Wrote SQL queries for the main numbers, revenue by state, revenue by month and the top product categories. All of them are in `queries.sql`.
4. Exported the results as small CSV files and built the dashboard in Tableau, with a map of Brazil, a monthly revenue line and a top categories chart.
5. In Python, I joined the orders with the reviews and compared the average review score of late orders with on-time orders. The notebook is `olist_delivery_vs_reviews.ipynb`.
6. In Excel, I built pivot tables for revenue by category and by state. The totals matched my SQL results.

## Main numbers
- 96,478 delivered orders
- R$ 13.2 million in product revenue
- 12.5 days on average to deliver
- 7.9% of orders arrived after the estimated date

## What I found
- **São Paulo (SP) is by far the biggest market**, with about R$ 5.07 million. SP, RJ and MG together make up roughly 63% of revenue.
- **Late deliveries hurt reviews.** Late orders average 2.57 stars and on-time orders average 4.29, a gap of about 1.7 stars (7,700 late and 88,661 on-time orders with a review).
- **Some states have a much bigger late problem.** Alagoas (24.1%) and Maranhão (20.4%) have the highest late rates, compared to 7.9% overall.
- **The far north takes the longest to deliver** (Amazonas, Amapá and Roraima are around 26 to 28 days), but their late rate is low, so slow doesn't always mean late.
- **The top categories by revenue** are health & beauty (R$ 1.23M), watches & gifts (R$ 1.17M) and bed, bath & table (R$ 1.02M). Bed, bath & table has the most orders, but watches & gifts earns more per order.
- **Revenue grew through 2017**, peaked in November 2017 and then stayed high through 2018. The data ends in August 2018.

## What I would suggest
- Look at delivery partners and delivery promises in the states with the highest late rates, mainly Alagoas and Maranhão.
- Treat late deliveries as a customer satisfaction problem, since they cost about 1.7 review stars.
- Keep an eye on stock and delivery for the top categories, since they bring in most of the money.

## A few notes about the choices I made
- I only used delivered orders, so cancelled and unavailable orders are not counted.
- Revenue is the product price. Shipping cost is not included.
- The monthly chart starts in January 2017 because 2016 only has 267 orders in total (1 in September, 265 in October and 1 in December), compared with 750 in January 2017. The check query is in `queries.sql`.
- The Python and Excel parts are small checks on top of the SQL and Tableau work. They are not the main analysis.

## Files in this repository
- `End-To-End_BI_Dashboard.png`: screenshot of the dashboard
- `queries.sql`: all the SQL I wrote
- `olist_delivery_vs_reviews.ipynb`: the Python notebook
- `review_score_late_vs_ontime.png`: chart from the notebook
- `Excel_Pivot_Validation.xlsx`: Excel pivot tables
- `kpi_summary.csv`, `state_summary.csv`, `monthly_revenue.csv`, `top_categories.csv`: query results used in Tableau
