
-- PROJECT 2: CUSTOMER ANALYSIS USING SQL
-- STEP 3: DATA CLEANING

-- Create a cleaned table for customer analysis

DROP TABLE IF EXISTS cleaned_online_retail;

CREATE TABLE cleaned_online_retail AS

SELECT DISTINCT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CAST(CustomerID AS INTEGER) AS CustomerID,
    Country

FROM raw_online_retail

WHERE
    -- Remove missing customer IDs
    CustomerID IS NOT NULL

    -- Remove cancelled invoices
    AND InvoiceNo NOT LIKE 'C%'

    -- Keep only positive quantities
    AND Quantity > 0

    -- Keep only positive prices
    AND UnitPrice > 0;


-- Verify the cleaned dataset size

SELECT
    COUNT(*) AS cleaned_records
FROM cleaned_online_retail;


-- Display first 10 cleaned records

SELECT *
FROM cleaned_online_retail
LIMIT 10;


-- STEP 4: VALIDATE CLEANED DATA

-- Query 1: Check for missing CustomerIDs

SELECT
    COUNT(*) AS missing_customer_ids
FROM cleaned_online_retail
WHERE CustomerID IS NULL;


-- Query 2: Check for cancelled invoices

SELECT
    COUNT(*) AS cancelled_invoices
FROM cleaned_online_retail
WHERE InvoiceNo LIKE 'C%';


-- Query 3: Check for negative or zero quantities

SELECT
    COUNT(*) AS invalid_quantities
FROM cleaned_online_retail
WHERE Quantity <= 0;


-- Query 4: Check for negative or zero prices

SELECT
    COUNT(*) AS invalid_prices
FROM cleaned_online_retail
WHERE UnitPrice <= 0;


-- Query 5: Check for exact duplicate rows

-- Query 5: Check exact duplicate rows

SELECT
    COALESCE(SUM(duplicate_count - 1), 0)
    AS duplicate_records
FROM (
    SELECT COUNT(*) AS duplicate_count
    FROM cleaned_online_retail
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


-- Query 6: Count unique customers after cleaning

SELECT
    COUNT(DISTINCT CustomerID) AS unique_customers
FROM cleaned_online_retail;


-- Query 7: Count unique invoices after cleaning

SELECT
    COUNT(DISTINCT InvoiceNo) AS unique_invoices
FROM cleaned_online_retail;
