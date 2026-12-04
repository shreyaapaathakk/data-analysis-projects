
-- PROJECT 2: CUSTOMER ANALYSIS USING SQL
-- STEP 1: BASIC DATA EXPLORATION

-- Query 1: Check the table structure
PRAGMA table_info(raw_online_retail);


-- Query 2: Check total number of records
SELECT
    COUNT(*) AS total_records
FROM raw_online_retail;


-- Query 3: Display the first 10 records
SELECT *
FROM raw_online_retail
LIMIT 10;


-- Query 4: Check the number of unique customers
SELECT
    COUNT(DISTINCT CustomerID) AS unique_customers
FROM raw_online_retail;


-- Query 5: Check the number of unique invoices
SELECT
    COUNT(DISTINCT InvoiceNo) AS unique_invoices
FROM raw_online_retail;


-- Query 6: Check the number of countries
SELECT
    COUNT(DISTINCT Country) AS total_countries
FROM raw_online_retail;


-- STEP 2: DATA QUALITY INVESTIGATION

-- Query 7: Check missing values in each column
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN InvoiceNo IS NULL THEN 1 ELSE 0 END) AS missing_invoice,
    SUM(CASE WHEN StockCode IS NULL THEN 1 ELSE 0 END) AS missing_stockcode,
    SUM(CASE WHEN Description IS NULL THEN 1 ELSE 0 END) AS missing_description,
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS missing_quantity,
    SUM(CASE WHEN InvoiceDate IS NULL THEN 1 ELSE 0 END) AS missing_date,
    SUM(CASE WHEN UnitPrice IS NULL THEN 1 ELSE 0 END) AS missing_price,
    SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS missing_customer,
    SUM(CASE WHEN Country IS NULL THEN 1 ELSE 0 END) AS missing_country
FROM raw_online_retail;


-- Query 8: Check duplicate records
SELECT
    COUNT(*) - COUNT(DISTINCT
        InvoiceNo || StockCode || Description || Quantity ||
        InvoiceDate || UnitPrice || CustomerID || Country
    ) AS duplicate_records
FROM raw_online_retail;


-- Query 9: Identify cancelled invoices
SELECT
    COUNT(DISTINCT InvoiceNo) AS cancelled_invoices
FROM raw_online_retail
WHERE InvoiceNo LIKE 'C%';


-- Query 10: Check negative and zero quantities
SELECT
    SUM(CASE WHEN Quantity < 0 THEN 1 ELSE 0 END) AS negative_quantity,
    SUM(CASE WHEN Quantity = 0 THEN 1 ELSE 0 END) AS zero_quantity
FROM raw_online_retail;


-- Query 11: Check negative and zero prices
SELECT
    SUM(CASE WHEN UnitPrice < 0 THEN 1 ELSE 0 END) AS negative_prices,
    SUM(CASE WHEN UnitPrice = 0 THEN 1 ELSE 0 END) AS zero_prices
FROM raw_online_retail;


-- Query 12: Check the date range
SELECT
    MIN(InvoiceDate) AS first_transaction,
    MAX(InvoiceDate) AS last_transaction
FROM raw_online_retail;


-- Query 13: Calculate exact duplicate rows correctly

SELECT
    COALESCE(SUM(duplicate_count - 1), 0)
    AS exact_duplicate_rows
FROM (
    SELECT COUNT(*) AS duplicate_count
    FROM raw_online_retail
    GROUP BY
        InvoiceNo,
        StockCode,
        Description,
        Quantity,
        InvoiceDate,
        UnitPrice,
        CustomerID,
        Country
    HAVING COUNT(*) > 1
);


-- Query 14: Display some exact duplicate records

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country,
    COUNT(*) AS occurrence_count
FROM raw_online_retail
GROUP BY
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
HAVING COUNT(*) > 1
ORDER BY occurrence_count DESC
LIMIT 10;
