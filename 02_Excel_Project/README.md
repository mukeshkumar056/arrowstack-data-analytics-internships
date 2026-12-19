# Task 2: Advanced Excel Financial Modeling & Pivot Dashboard

**Internship:** Arrowstack Data Analytics Internship  
**Project Type:** Intermediate / Real-World Task  
**Tools Used:** Microsoft Excel (Tables, SUMIFS, Pivot Tables, Pivot Charts, Slicers)  
**Duration:** Week 3–4

---

## Project Objective

Build an interactive Excel financial model and executive dashboard from simulated e-commerce financial data to track Revenue, COGS, Operating Expenses, Tax, Gross Profit, Net Profit, Margins, and category/city/quarter performance.

---

## Dataset Description

| Field | Description |
|-------|-------------|
| `Date` | Transaction date (2025) |
| `Month` / `Quarter` | Time grouping (Jan–Dec / 2025-Q1 to Q4) |
| `City` | 6 cities (Karachi, Lahore, Islamabad, Faisalabad, Multan, Rawalpindi) |
| `Category` | 5 categories (Electronics, Fashion, Home & Kitchen, Beauty, Sports) |
| `Units_Sold` | Quantity sold |
| `Unit_Price` | Price per unit |
| `Revenue` | Units × Unit Price |
| `COGS` | Cost of Goods Sold |
| `Operating_Expense` | Operational cost |
| `Tax_Rate` / `Tax_Amount` | 15% tax calculation |
| `Gross_Profit` | Revenue − COGS |
| `Net_Profit` | Gross Profit − Operating Expense − Tax |
| `Payment_Method` | Card, COD, Credit Card, EasyPaisa, JazzCash |

**Total Records:** 72 rows (12 months × 6 rows)

---

## Workbook Structure (5 Sheets)

1. **`Raw_Data`** — Source table (`tblFinancial`) with 72 records
2. **`Financial_Model`** — KPI Summary & Quarter/Category SUMIFS calculations
3. **`Pivot_Tables`** — 5 Pivot Tables and linked Pivot Charts
4. **`Dashboard`** — Executive KPI Cards, Slicers, and visual charts
5. **`Formula_Checks`** — Validation formulas to verify model accuracy

---

## Excel Features Used

- Excel Tables (`Ctrl+T`) with structured references (`tblFinancial`)
- Conditional financial formulas: `SUM`, `SUMIFS`, `SUMPRODUCT`, `COUNTIF`, `COUNTA`, `COUNTBLANK`, `IF`, `IFERROR`
- **5 Pivot Tables + Pivot Charts** (Line, Bar, Column, Doughnut)
- **Interactive Slicers** (City, Payment_Method, Quarter, Category) connected to all Pivots
- Conditional Formatting for KPI emphasis and PASS/FAIL checks

---

## Analysis Performed

1. **Financial Model Summary:** Total Revenue, COGS, Gross Profit, Net Profit, Gross & Net Margins
2. **Quarter-wise Revenue:** Q1 to Q4 growth tracking
3. **Category Profitability:** Gross vs Net Profit by product category
4. **Monthly Trend:** Revenue and Net Profit line chart (Jan–Dec)
5. **City Revenue Ranking:** Bar chart across 6 cities
6. **Quarterly Revenue Growth:** Column chart showing Q4 peak
7. **Payment Method Share:** Doughnut chart distribution
8. **Interactive Dashboard:** Dynamic filtering via Slicers
9. **Data Quality Validation:** Formula cross-checks (all PASS)

---

## Key Business Insights

1. **Total Revenue:** PKR 65,443,000 generated across 12,075 units sold in 72 transactions.
2. **Total Net Profit:** PKR 5,127,325 with an overall Net Margin of 7.83%.
3. **Top Cities:** Islamabad generates the highest revenue (approx. PKR 14.5M), followed by Karachi (approx. PKR 13.9M) and Lahore (approx. PKR 12.8M).
4. **Top Category:** Electronics drives the highest Gross Profit (approx. PKR 3.4M) and Revenue, followed by Fashion in sales volume.
5. **Seasonal Growth:** Revenue shows consistent month-over-month growth from Jan (PKR 3.19M) to Dec (PKR 7.83M), with Q4 being the strongest quarter (PKR 21.6M+).
6. **Payment Mix:** Card, COD, Credit Card, EasyPaisa, and JazzCash show balanced distribution, with Card and COD contributing the largest shares.
7. **Data Integrity:** All validation checks (Revenue, Gross Profit, Net Profit formulas) passed with 0 negative values and 0 blank dates.

---

## Validation & Formula Evidence

- **Revenue Check:** `SUMPRODUCT(Units_Sold, Unit_Price) = SUM(Revenue)` → **PASS**
- **Gross Profit Check:** `SUM(Gross_Profit) = SUM(Revenue) - SUM(COGS)` → **PASS**
- **Net Profit Check:** `SUM(Net_Profit) = SUM(Gross_Profit) - SUM(Operating_Expense) - SUM(Tax_Amount)` → **PASS**
- **Negative Net Profit Rows:** 0
- **Blank Dates:** 0
- **Total Records:** 72
- **Total Revenue Cross-check:** PKR 65,443,000

Evidence screenshot: `/screenshots/05_formulas_evidence.png`

---

## Limitations

- Dataset is simulated for learning and portfolio purposes.
- Fixed 15% tax rate and flat operating expenses are assumed.
- Excludes returns/cancellations, discounts, and marketing spend beyond Operating_Expense.
- Gross vs Net Profit covers only COGS, OpEx, and Tax.

---

## Future Improvements

1. Integrate Power Query for automated CSV refresh.
2. Add What-If Data Tables for tax rate and pricing sensitivity.
3. Include customer-level LTV and return-rate modeling.
4. Migrate dashboard to Power BI for large-scale reporting.

---

## Repository Structure

```text
Task2_Excel_Project/
├── dataset/
│   └── financial_data_task2.csv
├── excel/
│   └── financial_model_dashboard.xlsx
├── screenshots/
│   ├── 01_raw_data.png
│   ├── 02_financial_model.png
│   ├── 03_pivot_tables.png
│   ├── 04_dashboard.png
│   └── 05_formulas_evidence.png
└── README.md

## Author

Mukesh Kumar
Data Analytics Intern @ Arrowstack
https://lnkd.in/p/d3CpP3Pa