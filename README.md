# Task-3-Karthik-Kannapiran
# SQL Data Analytics: E-Commerce Order Insights

## Overview
This project uses SQL to extract business insights from an e-commerce order dataset (1,200 transactions spanning January 2023 – June 2025). The analysis demonstrates core SQL fundamentals, filtering, sorting, grouping, and aggregation, applied to real questions about revenue, product performance, customer behaviour, and order status.

## Key Insights

| Insight | Finding |
|---------|---------|
| Total revenue | $1,264,761.96 across 1,200 orders |
| Average order value | $1,054.00 |
| Top revenue product | Chair ($195,620 across 178 orders) |
| Highest average order value | Laptop ($1,110.56 per order) |
| Revenue trend | Declined year-over-year: $552k (2023) → $480k (2024) → $232k (2025, partial) |
| Most-used payment method | Online (258 orders) |
| Top referral channel | Instagram ($275,285 in revenue, 259 orders) |
| Most-used coupon | FREESHIP (313 orders) |
| Highest cancellation pairing | Chair + Cancelled status (45 orders) |
| Highest single order value | $3,456.40 (Tablet, bulk quantity of 5) |

## Tools & Methods
- **Database:** SQLite
- **Language:** SQL
- **Techniques used:**
  - `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
  - `GROUP BY` with `COUNT`, `SUM`, `AVG`
  - `HAVING` for filtered aggregation
  - `CASE WHEN` for conditional grouping
  - Date functions (`strftime`) for year-based trend analysis

## Query Breakdown
| # | Query | Purpose |
|---|-------|---------|
| 1 | Basic SELECT | Preview dataset structure |
| 2 | COUNT | Total number of orders |
| 3 | SUM | Total revenue generated |
| 4 | AVG | Average order value |
| 5 | GROUP BY + SUM/COUNT | Revenue and order count by product |
| 6 | GROUP BY + AVG | Average order value per product |
| 7 | WHERE | Highest-value cancelled orders |
| 8 | WHERE | High-value orders above $2,000 |
| 9 | GROUP BY + COUNT | Orders by payment method |
| 10 | GROUP BY (date) + SUM | Revenue trend by year |
| 11 | GROUP BY + SUM/COUNT | Revenue by referral source |
| 12 | CASE WHEN + GROUP BY | Coupon usage vs. order value |
| 13 | GROUP BY + HAVING | Product/status pairs with high order volume |
| 14 | ORDER BY + LIMIT | Top 5 highest-value orders |
| 15 | WHERE (date range) | Orders placed within 2024 |

## Project Structure
```
├── sql_data_analysis.sql      # All 15 SQL queries
├── orders.db                  # SQLite database containing the dataset
├── Dataset_for_Data_Analytics.xlsx   # Original source data
└── README.md
```

## How to Run

**Option 1 — DB Browser for SQLite (no coding required)**
1. Download [DB Browser for SQLite](https://sqlitebrowser.org)
2. Open `orders.db`
3. Go to the **Execute SQL** tab
4. Paste any query from `sql_data_analysis.sql` and run it

**Option 2 — Python**
```python
import sqlite3
import pandas as pd

conn = sqlite3.connect("orders.db")
query = "SELECT Product, SUM(TotalPrice) FROM orders GROUP BY Product ORDER BY 2 DESC;"
result = pd.read_sql_query(query, conn)
print(result)
conn.close()
```

## Author
**Karthik Kannapiran**
MSc Data Science & Analytics, Maynooth University
[LinkedIn](https://www.linkedin.com/in/karthik-kannapiran-576540211) | kannapirankarthik2@gmail.com
