# Task 1: Multi-Table SQL Queries & Cohort Retention Analysis

**Internship:** Arrowstack Data Analytics Internship  
**Project Type:** Foundation / Core Industry Task  
**Tools Used:** MySQL 8.0  
**Duration:** Week 1–4

---

## Project Objective

Analyze an e-commerce database (customers, products, orders, order_items) to derive actionable business insights around revenue, customer value, city performance, acquisition channel effectiveness, product profitability, and customer retention.

---

## Dataset Description

| Table | Description |
|-------|-------------|
| `customers` | Customer master data (name, gender, city, acquisition channel, signup date) |
| `products` | Product catalog (name, category, unit_price, unit_cost) |
| `orders` | Order headers (customer_id, order_date, order_status, payment_method, shipping_fee) |
| `order_items` | Line items per order (product_id, quantity, unit_price) |

**Data Source:** The dataset files (`customers.csv`, `products.csv`, `orders.csv`) were imported into MySQL. The `order_items` table was generated/seeded directly inside the MySQL database.

---

## SQL Features Used

- Multi-table **INNER JOINs**
- **Window Functions** — `RANK()`, `LAG()`
- **CTEs** (WITH clause) for cohort analysis
- **Conditional Aggregation** — `CASE WHEN`
- **Date Functions** — `DATE_FORMAT`, `TIMESTAMPDIFF`
- **Aggregations** — `SUM`, `AVG`, `COUNT DISTINCT`

---

## Analysis Performed (9 Queries)

1. **Database Overview** — row counts per table
2. **Top 10 Customers by Revenue** — with `RANK()`
3. **City-wise Revenue** — revenue, orders, AOV per city
4. **Acquisition Channel Performance** — revenue per channel
5. **Product Category Profitability** — revenue, cost, profit margin
6. **Top 10 Best-Selling Products** — by units sold
7. **Month-over-Month Revenue Growth** — using `LAG()`
8. **Cohort Retention Analysis** — month 0 to month 3 retention
9. **Data Quality Validation** — orphans, negatives, duplicates

---

## Key Business Insights



## Key Business Insights

1. **Top City:** Karachi generates the highest overall revenue share (approx. ~43% of total completed revenue), followed by Lahore, largely due to the highest concentration of active customers.
2. **Best Acquisition Channel:** Organic leads in both total unique customers and total revenue contribution, while Referral brings a higher average revenue per returning customer.
3. **Top Category:** Electronics drives the highest total revenue and gross profit (with Home & Kitchen close behind in margin), making it the core revenue-driving category.
4. **Top Product:** High-ticket electronics (such as Smart Watch and Wireless Earbuds) and premium Home & Kitchen items (Air Fryer) generate the highest revenue per unit sold.
5. **Retention Drop-off:** Month 0 is 100% by definition, but Month 1 cohort retention drops significantly (under ~5–10% repeat purchase rate), indicating most customers are one-time buyers rather than repeat buyers.
6. **Best Growth Month:** Revenue shows strong upward trends in Q4 (October–December 2025), driven by seasonal holiday shopping and higher order volumes.
7. **Data Quality:** 0 orphan records and 0 negative/zero quantity or price issues found. The database passes integrity checks; however, a portion of orders are marked `Cancelled` or `Returned`, which are excluded from completed revenue calculations.
---

## Limitations

- Data is partially simulated (`order_items` is seeded).
- No timezone handling; dates assumed local.
- `order_items.unit_price` may differ from `products.unit_price` (captured at sale time).
- Cancelled/returned orders (if any) are not excluded from revenue — noted as future improvement.

---

## Future Improvements

1. Add RFM (Recency, Frequency, Monetary) segmentation.
2. Build Power BI / Tableau dashboard on top of these queries.
3. Add payment-method and delivery-time analysis.
4. Create stored procedures for monthly refresh.

---

## Repository Structure

```text
Task1_SQL_Project/
├── dataset/
│   ├── customers.csv
│   ├── products.csv
│   ├── orders.csv
│   └── order_items.csv   
├── sql_scripts/
│   └── task1_queries.sql
├── screenshots/
│   ├── 01_database_overview.png
│   ├── 02_top_customers.png
│   ├── 03_city_revenue.png
│   ├── 04_acquisition_channel.png
│   ├── 05_category_profit.png
│   ├── 06_top_products.png
│   ├── 07_mom_growth.png
│   ├── 08_cohort_retention.png
│   └── 09_data_validation.png
└── README.md
```
## Author

Mukesh Kumar
Data Analytics Intern @ Arrowstack
https://lnkd.in/p/d_QSarzt
