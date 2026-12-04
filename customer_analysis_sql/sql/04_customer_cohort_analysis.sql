
-- Query 1: Identify each customer's first purchase month

SELECT
    CustomerID,
    MIN(DATE(InvoiceDate)) AS first_purchase_date,
    STRFTIME('%Y-%m', MIN(DATE(InvoiceDate))) AS cohort_month
FROM cleaned_online_retail
GROUP BY CustomerID
ORDER BY cohort_month, CustomerID;


-- Query 2: Customer purchase activity by month

SELECT
    CustomerID,
    STRFTIME('%Y-%m', MIN(InvoiceDate)) AS purchase_month,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    ROUND(SUM(Quantity * UnitPrice), 2) AS monthly_revenue
FROM cleaned_online_retail
GROUP BY
    CustomerID,
    STRFTIME('%Y-%m', InvoiceDate)
ORDER BY
    CustomerID,
    purchase_month;


-- Query 3: Calculate customer cohort index

WITH customer_cohorts AS (
    SELECT
        CustomerID,
        MIN(STRFTIME('%Y-%m', InvoiceDate)) AS cohort_month
    FROM cleaned_online_retail
    GROUP BY CustomerID
),

customer_activity AS (
    SELECT
        CustomerID,
        STRFTIME('%Y-%m', InvoiceDate) AS purchase_month,
        COUNT(DISTINCT InvoiceNo) AS total_orders,
        ROUND(SUM(Quantity * UnitPrice), 2) AS monthly_revenue
    FROM cleaned_online_retail
    GROUP BY
        CustomerID,
        STRFTIME('%Y-%m', InvoiceDate)
)

SELECT
    a.CustomerID,
    c.cohort_month,
    a.purchase_month,
    (
        (CAST(SUBSTR(a.purchase_month, 1, 4) AS INTEGER) -
         CAST(SUBSTR(c.cohort_month, 1, 4) AS INTEGER)) * 12
        +
        (CAST(SUBSTR(a.purchase_month, 6, 2) AS INTEGER) -
         CAST(SUBSTR(c.cohort_month, 6, 2) AS INTEGER))
    ) AS cohort_index,
    a.total_orders,
    a.monthly_revenue
FROM customer_activity a
JOIN customer_cohorts c
    ON a.CustomerID = c.CustomerID
ORDER BY
    c.cohort_month,
    a.CustomerID,
    cohort_index;


-- Query 4: Customer cohort retention counts

WITH customer_cohorts AS (
    SELECT
        CustomerID,
        MIN(STRFTIME('%Y-%m', InvoiceDate)) AS cohort_month
    FROM cleaned_online_retail
    GROUP BY CustomerID
),

customer_activity AS (
    SELECT DISTINCT
        CustomerID,
        STRFTIME('%Y-%m', InvoiceDate) AS purchase_month
    FROM cleaned_online_retail
),

cohort_activity AS (
    SELECT
        a.CustomerID,
        c.cohort_month,
        a.purchase_month,
        (
            (CAST(SUBSTR(a.purchase_month, 1, 4) AS INTEGER) -
             CAST(SUBSTR(c.cohort_month, 1, 4) AS INTEGER)) * 12
            +
            (CAST(SUBSTR(a.purchase_month, 6, 2) AS INTEGER) -
             CAST(SUBSTR(c.cohort_month, 6, 2) AS INTEGER))
        ) AS cohort_index
    FROM customer_activity a
    JOIN customer_cohorts c
        ON a.CustomerID = c.CustomerID
)

SELECT
    cohort_month,
    cohort_index,
    COUNT(DISTINCT CustomerID) AS active_customers
FROM cohort_activity
GROUP BY
    cohort_month,
    cohort_index
ORDER BY
    cohort_month,
    cohort_index;


-- Query 5: Calculate cohort retention percentages

WITH customer_cohorts AS (
    SELECT
        CustomerID,
        MIN(STRFTIME('%Y-%m', InvoiceDate)) AS cohort_month
    FROM cleaned_online_retail
    GROUP BY CustomerID
),

customer_activity AS (
    SELECT DISTINCT
        CustomerID,
        STRFTIME('%Y-%m', InvoiceDate) AS purchase_month
    FROM cleaned_online_retail
),

cohort_activity AS (
    SELECT
        a.CustomerID,
        c.cohort_month,
        a.purchase_month,
        (
            (CAST(SUBSTR(a.purchase_month, 1, 4) AS INTEGER) -
             CAST(SUBSTR(c.cohort_month, 1, 4) AS INTEGER)) * 12
            +
            (CAST(SUBSTR(a.purchase_month, 6, 2) AS INTEGER) -
             CAST(SUBSTR(c.cohort_month, 6, 2) AS INTEGER))
        ) AS cohort_index
    FROM customer_activity a
    JOIN customer_cohorts c
        ON a.CustomerID = c.CustomerID
),

cohort_sizes AS (
    SELECT
        cohort_month,
        COUNT(*) AS cohort_size
    FROM customer_cohorts
    GROUP BY cohort_month
),

active_counts AS (
    SELECT
        cohort_month,
        cohort_index,
        COUNT(DISTINCT CustomerID) AS active_customers
    FROM cohort_activity
    GROUP BY cohort_month, cohort_index
)

SELECT
    a.cohort_month,
    a.cohort_index,
    s.cohort_size,
    a.active_customers,
    ROUND(
        a.active_customers * 100.0 / s.cohort_size,
        2
    ) AS retention_percentage
FROM active_counts a
JOIN cohort_sizes s
    ON a.cohort_month = s.cohort_month
ORDER BY
    a.cohort_month,
    a.cohort_index;


-- Query 6: Final cohort retention matrix (long-format output)

WITH customer_cohorts AS (
    SELECT
        CustomerID,
        MIN(STRFTIME('%Y-%m', InvoiceDate)) AS cohort_month
    FROM cleaned_online_retail
    GROUP BY CustomerID
),

customer_activity AS (
    SELECT DISTINCT
        CustomerID,
        STRFTIME('%Y-%m', InvoiceDate) AS purchase_month
    FROM cleaned_online_retail
),

cohort_activity AS (
    SELECT
        a.CustomerID,
        c.cohort_month,
        (
            (CAST(SUBSTR(a.purchase_month, 1, 4) AS INTEGER) -
             CAST(SUBSTR(c.cohort_month, 1, 4) AS INTEGER)) * 12
            +
            (CAST(SUBSTR(a.purchase_month, 6, 2) AS INTEGER) -
             CAST(SUBSTR(c.cohort_month, 6, 2) AS INTEGER))
        ) AS cohort_index
    FROM customer_activity a
    JOIN customer_cohorts c
        ON a.CustomerID = c.CustomerID
),

cohort_sizes AS (
    SELECT
        cohort_month,
        COUNT(*) AS cohort_size
    FROM customer_cohorts
    GROUP BY cohort_month
),

retention AS (
    SELECT
        cohort_month,
        cohort_index,
        COUNT(DISTINCT CustomerID) AS active_customers
    FROM cohort_activity
    GROUP BY cohort_month, cohort_index
)

SELECT
    r.cohort_month,
    r.cohort_index,
    ROUND(r.active_customers * 100.0 / s.cohort_size, 2)
        AS retention_percentage
FROM retention r
JOIN cohort_sizes s
    ON r.cohort_month = s.cohort_month
ORDER BY
    r.cohort_month,
    r.cohort_index;

