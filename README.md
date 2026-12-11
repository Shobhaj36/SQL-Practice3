# Jomato SQL Practice

SQL practice exercises on a restaurant dataset (**Jomato**), written for **Microsoft SQL Server (T-SQL)** and run in **SQL Server Management Studio (SSMS)**.

The scripts cover user-defined functions, stored procedures, transactions, window functions, CTEs, loops, views, triggers, and `ROLLUP`.

## Setup

1. Install SQL Server and SSMS.
2. Create a database (e.g. `abc`) and select it in SSMS.
3. Download `Jomato.csv`.
4. Open `SQL_Practice3.sql` and change the path in `BULK INSERT` to your file location:
   ```sql
   BULK INSERT dbo.Jomato
   FROM 'C:\path\to\Jomato.csv'
   WITH (
       FORMAT = 'CSV',
       FIRSTROW = 2,
       CODEPAGE = '65001',
       FIELDTERMINATOR = ',',
       ROWTERMINATOR = '0x0a',
       TABLOCK
   );
   ```
5. Run `SQL_Practice3.sql`

## Practice Questions

1. Create a stored procedure to display the restaurant name, type and cuisine where table booking is available.
2. Create a transaction that updates the cuisine type "Cafe" to "Cafeteria", check the result, then roll it back.
3. Generate a row number column and find the top 5 areas with the highest rating.
4. Use a `WHILE` loop to display the numbers 1 to 50.
5. Create a `TopRating` view to store the top 5 highest-rated restaurants.
6. Create a trigger that displays a message whenever a new record is inserted.

## Tools Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
