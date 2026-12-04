
-- PROJECT 2: CUSTOMER ANALYSIS USING SQL
-- STEP 5: SALES AND REVENUE ANALYSIS

-- Query 1: Overall business KPIs

SELECT
    COUNT(DISTINCT InvoiceNo) AS total_orders,

    COUNT(DISTINCT CustomerID) AS total_customers,

    SUM(Quantity) AS total_units_sold,

    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue,

    ROUND(
        SUM(Quantity * UnitPrice) /
        COUNT(DISTINCT InvoiceNo),
        2
    ) AS average_order_value

FROM cleaned_online_retail;

-- Query 2: Monthly sales and revenue trends

SELECT
    strftime('%Y-%m', InvoiceDate) AS sales_month,

    COUNT(DISTINCT InvoiceNo) AS total_orders,

    SUM(Quantity) AS total_units_sold,

    ROUND(SUM(Quantity * UnitPrice), 2) AS monthly_revenue

FROM cleaned_online_retail

GROUP BY sales_month

ORDER BY sales_month;

-- Query 3: Country-wise sales and revenue analysis

SELECT
    Country,

    COUNT(DISTINCT InvoiceNo) AS total_orders,

    COUNT(DISTINCT CustomerID) AS total_customers,

    SUM(Quantity) AS total_units_sold,

    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue

FROM cleaned_online_retail

GROUP BY Country

ORDER BY total_revenue DESC;

-- Query 4: Top 10 products by revenue

SELECT
    StockCode,
    Description,

    SUM(Quantity) AS total_units_sold,

    COUNT(DISTINCT InvoiceNo) AS total_orders,

    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue

FROM cleaned_online_retail

GROUP BY StockCode, Description

ORDER BY total_revenue DESC

LIMIT 10;

-- Query 5: Investigate the highest-revenue product

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country,
    ROUND(Quantity * UnitPrice, 2) AS transaction_revenue

FROM cleaned_online_retail

WHERE StockCode = '23843'

ORDER BY Quantity DESC;

-- Query 6: Purchasing history of customer 16446

SELECT
    CustomerID,

    COUNT(DISTINCT InvoiceNo) AS total_orders,

    SUM(Quantity) AS total_units_purchased,

    ROUND(
        SUM(Quantity * UnitPrice), 2
    ) AS total_revenue,

    COUNT(DISTINCT StockCode) AS unique_products,

    MIN(InvoiceDate) AS first_purchase,

    MAX(InvoiceDate) AS last_purchase

FROM cleaned_online_retail

WHERE CustomerID = 16446

GROUP BY CustomerID;

-- Query 7: Top 10 customers by revenue

SELECT
    CustomerID,

    COUNT(DISTINCT InvoiceNo) AS total_orders,

    SUM(Quantity) AS total_units_purchased,

    ROUND(
        SUM(Quantity * UnitPrice), 2
    ) AS total_revenue

FROM cleaned_online_retail

GROUP BY CustomerID

ORDER BY total_revenue DESC

LIMIT 10;

-- Query 8: Repeat customer analysis

WITH customer_orders AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS total_orders
    FROM cleaned_online_retail
    GROUP BY CustomerID
)

SELECT
    COUNT(*) AS total_customers,

    SUM(
        CASE
            WHEN total_orders = 1 THEN 1
            ELSE 0
        END
    ) AS one_time_customers,

    SUM(
        CASE
            WHEN total_orders > 1 THEN 1
            ELSE 0
        END
    ) AS repeat_customers,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN total_orders > 1 THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS repeat_customer_percentage

FROM customer_orders;

-- Query 9: Customer order frequency distribution

WITH customer_orders AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS total_orders
    FROM cleaned_online_retail
    GROUP BY CustomerID
)

SELECT
    total_orders,

    COUNT(*) AS number_of_customers

FROM customer_orders

GROUP BY total_orders

ORDER BY total_orders;

-- Query 10: Identify the latest transaction date

SELECT
    MAX(InvoiceDate) AS latest_transaction_date,

    DATE(MAX(InvoiceDate)) AS latest_transaction_day,

    DATE(MAX(InvoiceDate), '+1 day') AS rfm_analysis_date

FROM cleaned_online_retail;

-- Query 11: Calculate customer-level RFM metrics

SELECT
    CustomerID,

    CAST(
        julianday('2011-12-10') -
        julianday(DATE(MAX(InvoiceDate)))
        AS INTEGER
    ) AS recency,

    COUNT(DISTINCT InvoiceNo) AS frequency,

    ROUND(
        SUM(Quantity * UnitPrice), 2
    ) AS monetary

FROM cleaned_online_retail

GROUP BY CustomerID

ORDER BY monetary DESC;

-- Query 12: Calculate RFM scores using NTILE

WITH rfm AS (
    SELECT
        CustomerID,

        CAST(
            julianday('2011-12-10') -
            julianday(DATE(MAX(InvoiceDate)))
            AS INTEGER
        ) AS recency,

        COUNT(DISTINCT InvoiceNo) AS frequency,

        ROUND(
            SUM(Quantity * UnitPrice), 2
        ) AS monetary

    FROM cleaned_online_retail
    GROUP BY CustomerID
),

rfm_scores AS (
    SELECT
        CustomerID,
        recency,
        frequency,
        monetary,

        NTILE(5) OVER (
            ORDER BY recency DESC
        ) AS r_score,

        NTILE(5) OVER (
            ORDER BY frequency ASC
        ) AS f_score,

        NTILE(5) OVER (
            ORDER BY monetary ASC
        ) AS m_score

    FROM rfm
)

SELECT
    *,
    CAST(r_score AS TEXT) ||
    CAST(f_score AS TEXT) ||
    CAST(m_score AS TEXT) AS rfm_score

FROM rfm_scores

ORDER BY monetary DESC;

-- Query 13: Customer segmentation using RFM scores

WITH rfm AS (
    SELECT
        CustomerID,

        CAST(
            julianday('2011-12-10') -
            julianday(DATE(MAX(InvoiceDate)))
            AS INTEGER
        ) AS recency,

        COUNT(DISTINCT InvoiceNo) AS frequency,

        ROUND(
            SUM(Quantity * UnitPrice), 2
        ) AS monetary

    FROM cleaned_online_retail
    GROUP BY CustomerID
),

rfm_scores AS (
    SELECT
        CustomerID,
        recency,
        frequency,
        monetary,

        NTILE(5) OVER (
            ORDER BY recency DESC
        ) AS r_score,

        NTILE(5) OVER (
            ORDER BY frequency ASC
        ) AS f_score,

        NTILE(5) OVER (
            ORDER BY monetary ASC
        ) AS m_score

    FROM rfm
),

customer_segments AS (
    SELECT
        *,

        CASE
            WHEN r_score >= 4
                 AND f_score >= 4
                 AND m_score >= 4
                THEN 'Champions'

            WHEN f_score >= 4
                 AND r_score >= 3
                THEN 'Loyal Customers'

            WHEN r_score >= 4
                 AND f_score BETWEEN 2 AND 3
                THEN 'Potential Loyalists'

            WHEN r_score = 5
                 AND f_score = 1
                THEN 'Recent Customers'

            WHEN m_score = 5
                THEN 'Big Spenders'

            WHEN r_score <= 2
                 AND f_score >= 3
                THEN 'At Risk'

            WHEN r_score = 1
                 AND f_score <= 2
                THEN 'Lost Customers'

            ELSE 'Others'

        END AS customer_segment

    FROM rfm_scores
)

SELECT
    customer_segment,

    COUNT(*) AS total_customers,

    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*) FROM customer_segments),
        2
    ) AS customer_percentage,

    ROUND(SUM(monetary), 2) AS total_revenue

FROM customer_segments

GROUP BY customer_segment

ORDER BY total_revenue DESC;

-- Query 14: Customer behaviour by segment

WITH rfm AS (
    SELECT
        CustomerID,

        CAST(
            julianday('2011-12-10') -
            julianday(DATE(MAX(InvoiceDate)))
            AS INTEGER
        ) AS recency,

        COUNT(DISTINCT InvoiceNo) AS frequency,

        ROUND(
            SUM(Quantity * UnitPrice), 2
        ) AS monetary

    FROM cleaned_online_retail
    GROUP BY CustomerID
),

rfm_scores AS (
    SELECT
        *,

        NTILE(5) OVER (
            ORDER BY recency DESC
        ) AS r_score,

        NTILE(5) OVER (
            ORDER BY frequency ASC
        ) AS f_score,

        NTILE(5) OVER (
            ORDER BY monetary ASC
        ) AS m_score

    FROM rfm
),

customer_segments AS (
    SELECT
        *,

        CASE
            WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4
                THEN 'Champions'
            WHEN f_score >= 4 AND r_score >= 3
                THEN 'Loyal Customers'
            WHEN r_score >= 4 AND f_score BETWEEN 2 AND 3
                THEN 'Potential Loyalists'
            WHEN r_score = 5 AND f_score = 1
                THEN 'Recent Customers'
            WHEN m_score = 5
                THEN 'Big Spenders'
            WHEN r_score <= 2 AND f_score >= 3
                THEN 'At Risk'
            WHEN r_score = 1 AND f_score <= 2
                THEN 'Lost Customers'
            ELSE 'Others'
        END AS customer_segment

    FROM rfm_scores
)

SELECT
    customer_segment,

    COUNT(*) AS total_customers,

    ROUND(AVG(recency), 2) AS avg_recency_days,

    ROUND(AVG(frequency), 2) AS avg_orders,

    ROUND(AVG(monetary), 2) AS avg_customer_spending,

    ROUND(SUM(monetary), 2) AS total_revenue

FROM customer_segments

GROUP BY customer_segment

ORDER BY total_revenue DESC;

WITH rfm AS (
    SELECT
        CustomerID,
        CAST(
            julianday('2011-12-10') -
            julianday(DATE(MAX(InvoiceDate)))
            AS INTEGER
        ) AS recency,
        COUNT(DISTINCT InvoiceNo) AS frequency,
        ROUND(SUM(Quantity * UnitPrice), 2) AS monetary
    FROM cleaned_online_retail
    GROUP BY CustomerID
),
rfm_scores AS (
    SELECT *,
        NTILE(5) OVER (ORDER BY recency DESC) AS r_score,
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
        NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
    FROM rfm
),
customer_segments AS (
    SELECT *,
        CASE
            WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4 THEN 'Champions'
            WHEN f_score >= 4 AND r_score >= 3 THEN 'Loyal Customers'
            WHEN r_score >= 4 AND f_score BETWEEN 2 AND 3 THEN 'Potential Loyalists'
            WHEN r_score = 5 AND f_score = 1 THEN 'Recent Customers'
            WHEN m_score = 5 THEN 'Big Spenders'
            WHEN r_score <= 2 AND f_score >= 3 THEN 'At Risk'
            WHEN r_score = 1 AND f_score <= 2 THEN 'Lost Customers'
            ELSE 'Others'
        END AS customer_segment
    FROM rfm_scores
)
SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    ROUND(
        100.0 * COUNT(*) / (SELECT COUNT(*) FROM customer_segments),
        2
    ) AS customer_percentage,
    ROUND(SUM(monetary), 2) AS total_revenue,
    ROUND(
        100.0 * SUM(monetary) /
        (SELECT SUM(monetary) FROM customer_segments),
        2
    ) AS revenue_percentage
FROM customer_segments
GROUP BY customer_segment
ORDER BY revenue_percentage DESC;


-- Query 14: Complete customer-level RFM segmentation

WITH rfm AS (
    SELECT
        CustomerID,
        CAST(
            julianday('2011-12-10') -
            julianday(DATE(MAX(InvoiceDate)))
            AS INTEGER
        ) AS recency,
        COUNT(DISTINCT InvoiceNo) AS frequency,
        ROUND(SUM(Quantity * UnitPrice), 2) AS monetary
    FROM cleaned_online_retail
    GROUP BY CustomerID
),

rfm_scores AS (
    SELECT
        *,
        NTILE(5) OVER (ORDER BY recency DESC) AS r_score,
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
        NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
    FROM rfm
),

customer_segments AS (
    SELECT
        *,
        CAST(r_score AS TEXT) ||
        CAST(f_score AS TEXT) ||
        CAST(m_score AS TEXT) AS rfm_score,

        CASE
            WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4
                THEN 'Champions'
            WHEN f_score >= 4 AND r_score >= 3
                THEN 'Loyal Customers'
            WHEN r_score >= 4 AND f_score BETWEEN 2 AND 3
                THEN 'Potential Loyalists'
            WHEN r_score = 5 AND f_score = 1
                THEN 'Recent Customers'
            WHEN m_score = 5
                THEN 'Big Spenders'
            WHEN r_score <= 2 AND f_score >= 3
                THEN 'At Risk'
            WHEN r_score = 1 AND f_score <= 2
                THEN 'Lost Customers'
            ELSE 'Others'
        END AS customer_segment

    FROM rfm_scores
)

SELECT
    CustomerID,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score,
    customer_segment
FROM customer_segments
ORDER BY monetary DESC;


-- Query 15: RFM segment summary

WITH rfm AS (
    SELECT
        CustomerID,
        CAST(
            julianday('2011-12-10') -
            julianday(DATE(MAX(InvoiceDate)))
            AS INTEGER
        ) AS recency,
        COUNT(DISTINCT InvoiceNo) AS frequency,
        ROUND(SUM(Quantity * UnitPrice), 2) AS monetary
    FROM cleaned_online_retail
    GROUP BY CustomerID
),

rfm_scores AS (
    SELECT
        *,
        NTILE(5) OVER (ORDER BY recency DESC) AS r_score,
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
        NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
    FROM rfm
),

customer_segments AS (
    SELECT
        *,
        CASE
            WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4
                THEN 'Champions'
            WHEN f_score >= 4 AND r_score >= 3
                THEN 'Loyal Customers'
            WHEN r_score >= 4 AND f_score BETWEEN 2 AND 3
                THEN 'Potential Loyalists'
            WHEN r_score = 5 AND f_score = 1
                THEN 'Recent Customers'
            WHEN m_score = 5
                THEN 'Big Spenders'
            WHEN r_score <= 2 AND f_score >= 3
                THEN 'At Risk'
            WHEN r_score = 1 AND f_score <= 2
                THEN 'Lost Customers'
            ELSE 'Others'
        END AS customer_segment
    FROM rfm_scores
)

SELECT
    customer_segment,
    COUNT(*) AS total_customers,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_segments), 2)
        AS customer_percentage,
    ROUND(SUM(monetary), 2) AS total_revenue,
    ROUND(
        SUM(monetary) * 100.0 /
        (SELECT SUM(monetary) FROM customer_segments),
        2
    ) AS revenue_percentage
FROM customer_segments
GROUP BY customer_segment
ORDER BY total_revenue DESC;

