# Bookstore Database Script

This repository contains a PostgreSQL script to create and analyze a small bookstore dataset.

## Files

- `books_orders_analysis.sql` :
  - Creates tables: `Books`, `Customers`, `Orders`
  - Imports data via `COPY ... CSV HEADER`
  - Runs common queries and advanced analytics

## Usage

1. Place CSV files in the paths used by the SQL script (or update the path in SQL):
   - `C:\Users\Samad\Downloads\Books.csv`
   - `C:\Users\Samad\Downloads\Customers.csv`
   - `C:\Users\Samad\Downloads\Orders.csv`

2. Connect to your PostgreSQL database with psql:

```powershell
psql -h localhost -U youruser -d yourdb
```

3. Run the script:

```sql
\i 'C:\tmp\books_orders_analysis.sql'
```

4. Verify data:

```sql
SELECT COUNT(*) FROM Books;
SELECT COUNT(*) FROM Customers;
SELECT COUNT(*) FROM Orders;
```

## Queries included

Basic queries:
- Fiction books
- Books published after 1950
- Canada customers
- November 2023 orders
- Total stock, most expensive book, and low-stock book
- Customers ordering more than quantity 1
- Orders greater than $20
- Distinct genres
- Total revenue

Advanced analytics:
- Total books sold by genre
- Average fantasy price
- Customers with >2 orders
- Most frequently ordered book
- Top 3 fantasy books by price
- Quantity sold by author
- Cities for orders >$30
- Highest-spending customer
- Remaining stock after orders

## Git workflow

```powershell
cd C:\path\to\repo
git add README.md books_orders_analysis.sql
git commit -m "Add bookstore SQL and README"
git push origin main
```

## Notes

- Adjust `COPY` paths if needed for your environment.
- Ensure PostgreSQL has permission to read the CSV files.
