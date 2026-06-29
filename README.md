# Retail Sales SQL Analysis

A beginner-to-intermediate SQL portfolio project analyzing a fictional retail sales dataset. Includes 15+ queries of increasing complexity and an Excel summary dashboard.

## Skills Demonstrated
- SQL (SQLite-compatible syntax)
- Aggregations, GROUP BY, HAVING
- JOINs (INNER, LEFT)
- Window Functions (ROW_NUMBER, RANK, SUM OVER, LAG)
- Common Table Expressions (CTEs)
- Excel (pivot tables, charts, summary dashboard)

## Dataset
The project uses three tables:
- **customers** – customer info (id, name, city, segment)
- **products** – product catalog (id, name, category, cost, price)
- **sales** – transaction records (id, date, customer_id, product_id, quantity)

Sample data is provided in `data/seed.sql`. The schema and data load into any SQLite database.

## How to Run

### Option 1: SQLite CLI
```bash
sqlite3 retail.db < data/seed.sql
sqlite3 retail.db < queries/analysis.sql
```

### Option 2: DB Browser for SQLite (GUI)
1. Download [DB Browser for SQLite](https://sqlitebrowser.org/)
2. Open a new database called `retail.db`
3. Run `data/seed.sql` to create and populate tables
4. Run queries from `queries/analysis.sql` one section at a time

### Option 3: Any SQL environment
The SQL is standard enough to run in PostgreSQL or MySQL with minor adjustments (e.g., date functions).

## Excel Dashboard
Open `excel/sales_dashboard.xlsx` to see:
- Monthly revenue pivot table
- Sales by category chart
- Top customers summary

The Excel file was built from query results exported as CSV. See `excel/export_notes.md` for reproduction steps.

## Project Structure
```
retail-sales-sql/
├── README.md
├── data/
│   └── seed.sql          # Schema + sample data
├── queries/
│   └── analysis.sql      # All 15+ queries with comments
└── excel/
    └── export_notes.md   # How the Excel dashboard was built
```

## Query Index
| # | Query | Concept |
|---|-------|---------|
| 1 | Total revenue | Basic aggregation |
| 2 | Revenue by category | GROUP BY |
| 3 | Top 5 products by revenue | ORDER BY + LIMIT |
| 4 | Customer order counts | JOIN + GROUP BY |
| 5 | Customers with no orders | LEFT JOIN |
| 6 | Average order value | Subquery |
| 7 | Monthly revenue trend | Date functions |
| 8 | High-value customers | HAVING |
| 9 | Product profit margin | Calculated column |
| 10 | Revenue by city | JOIN + GROUP BY |
| 11 | Running revenue total | Window SUM OVER |
| 12 | Rank products by revenue | RANK() |
| 13 | Month-over-month change | LAG() |
| 14 | Top customer per category | ROW_NUMBER() + CTE |
| 15 | Cohort: first purchase month | CTE + JOIN |
| 16 | Category revenue share % | CTE + window |

---
*Built as a portfolio project. Data is fictional.*