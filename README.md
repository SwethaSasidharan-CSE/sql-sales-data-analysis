# Sales Order Data Cleaning and Analysis (SQL Server)

A SQL project that cleans raw order data and then explores it to answer business questions about sales, profit, customers and product categories.

## Tables

| Table | Description | Key columns |
|---|---|---|
| `OrderList` | One row per order | `OrderID`, `OrderDate`, `CustomerName`, `OrderPriority`, location |
| `EachOrderBreakdown` | Products within each order | `OrderID`, `ProductName`, `Sales`, `Profit`, `Quantity`, `Discount`, `SubCategory` |

The tables are linked by `OrderID` (one order to many products).

## Data cleaning

- Added a primary key and foreign key to relate the two tables
- Split `City_State_Country` into `City`, `State` and `Country`
- Derived a `Category` column from the product name prefix (`OFS`, `FUR`, `TEC`)
- Removed the prefix from `ProductName`
- Removed duplicate rows
- Replaced missing `OrderPriority` values with `NA`

## Questions answered

**Beginner**
- What are the top 10 rows by sales?
- How many product lines are in each category?
- What is the total profit for each sub-category?

**Intermediate**
- Which customer has the highest total sales?
- Which calendar month has the highest average sales?
- What is the average quantity for customers whose names start with "S"?

**Advanced**
- How many new customers were acquired in 2014?
- What percentage of total profit does each sub-category contribute?
- What is the average sales value for customers with more than 10 orders?
- Which sub-category has the highest sales in each category?

## SQL concepts used

Joins, aggregations, `GROUP BY` and `HAVING`, subqueries, CTEs, window functions (`RANK`, `ROW_NUMBER`), string functions (`PARSENAME`, `CHARINDEX`, `LEFT`, `RIGHT`), `CASE` expressions and table constraints.

## Files

| Order | File | Purpose |
|---|---|---|
| 1 | `DataCleaning.sql` | Prepare the tables |
| 2 | `DataExploration_Beginner.sql` | Basic exploration |
| 3 | `DataExploration_Intermediate.sql` | Joins and aggregations |
| 4 | `Dataexploration_advanced.sql` | CTEs, subqueries and ranking |

## How to run

1. Install SQL Server and SQL Server Management Studio (SSMS).
2. Create a database and import the data as `OrderList` and `EachOrderBreakdown`.
3. Run `DataCleaning.sql` **once, one statement at a time**. It changes the tables, so it is not safe to re-run.
4. Run the exploration scripts in the order listed above.
