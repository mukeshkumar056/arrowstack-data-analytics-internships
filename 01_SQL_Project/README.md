# Task 1: Multi-Table SQL Queries & Cohort Retention Analysis

**Internship:** Arrowstack Data Analytics Internship  
**Project Type:** Foundation / Core Industry Task  
**Tools Used:** MySQL 8.0  
**Duration:** Week 1–2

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

*(Aap apne screenshots dekh kar yahan numbers fill kar sakte hain)*

1. **Top City:** [City name] generates PKR [X] in revenue — [Y]% of total.
2. **Best Acquisition Channel:** [Channel] brings highest revenue per customer (PKR [X]).
3. **Top Category:** [Category] drives [X]% of revenue with [Y]% profit margin.
4. **Top Product:** [Product] sold [X] units generating PKR [Y] revenue.
5. **Retention Drop-off:** Month 1 retention is [X]% — most customers don't return.
6. **Best Growth Month:** [Month] saw [X]% revenue growth over previous month.
7. **Data Quality:** [X] invalid records found across validation checks.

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

## Author

[Mukesh Kumar]
Data Analytics Intern @ Arrowstack
[link]