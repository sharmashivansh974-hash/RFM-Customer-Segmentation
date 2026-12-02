
CREATE TABLE rfm_customers (
    customer_id BIGINT,
    recency INT,
    frequency INT,
    monetary NUMERIC(15,2),
    r_score INT,
    f_score INT,
    m_score INT,
    rfm_score INT,
    segment VARCHAR(50)
);

CREATE TABLE rfm_segment_performance (
    segment VARCHAR(50),
    total_customers INT,
    total_revenue NUMERIC(15,2),
    average_revenue NUMERIC(15,2),
    average_frequency NUMERIC(10,2),
    average_recency NUMERIC(10,2),
    revenue_contribution_pct NUMERIC(10,2)
);

SELECT COUNT(*) FROM rfm_customers;

SELECT COUNT(*) FROM rfm_segment_performance;

SELECT COUNT(*) FROM rfm_customers;

SELECT
    segment,
    total_customers,
    total_revenue,
    average_revenue,
    average_frequency,
    average_recency,
    revenue_contribution_pct
FROM public.rfm_segment_performance
ORDER BY revenue_contribution_pct DESC;

SELECT
    segment,
    total_customers,
    total_revenue,
    average_revenue,
    average_frequency,
    average_recency,
    revenue_contribution_pct
FROM public.rfm_segment_performance
ORDER BY revenue_contribution_pct DESC;

SELECT
    customer_id,
    segment,
    recency,
    frequency,
    monetary,
    rfm_score
FROM public.rfm_customers
ORDER BY monetary DESC
LIMIT 10;

SELECT
    segment,
    total_customers,
    total_revenue,
    average_revenue,
    average_frequency,
    average_recency,
    revenue_contribution_pct
FROM public.rfm_segment_performance
ORDER BY revenue_contribution_pct DESC;

SELECT
    customer_id,
    segment,
    recency,
    frequency,
    monetary,
    rfm_score
FROM public.rfm_customers
ORDER BY monetary DESC
LIMIT 10;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score,
    segment
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY monetary DESC
LIMIT 20;

SELECT
    segment,
    total_customers,
    total_revenue,
    average_revenue,
    average_frequency,
    average_recency,
    revenue_contribution_pct
FROM public.rfm_segment_performance
ORDER BY revenue_contribution_pct DESC;

SELECT
    customer_id,
    segment,
    recency,
    frequency,
    monetary,
    rfm_score
FROM public.rfm_customers
ORDER BY monetary DESC
LIMIT 10;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score,
    segment
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY monetary DESC
LIMIT 20;

SELECT
    COUNT(*) AS total_at_risk_customers,
    SUM(monetary) AS total_historical_revenue,
    AVG(monetary) AS average_customer_revenue,
    AVG(recency) AS average_recency,
    SUM(frequency) AS total_orders
FROM public.rfm_customers
WHERE segment = 'At Risk';

SELECT
    segment,
    total_customers,
    total_revenue,
    average_revenue,
    average_frequency,
    average_recency,
    revenue_contribution_pct
FROM public.rfm_segment_performance
ORDER BY revenue_contribution_pct DESC;

SELECT
    customer_id,
    segment,
    recency,
    frequency,
    monetary,
    rfm_score
FROM public.rfm_customers
ORDER BY monetary DESC
LIMIT 10;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score,
    segment
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY monetary DESC
LIMIT 20;

SELECT
    COUNT(*) AS total_at_risk_customers,
    SUM(monetary) AS total_historical_revenue,
    AVG(monetary) AS average_customer_revenue,
    AVG(recency) AS average_recency,
    SUM(frequency) AS total_orders
FROM public.rfm_customers
WHERE segment = 'At Risk';

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY
    monetary DESC,
    recency ASC
LIMIT 20;

SELECT
    segment,
    total_customers,
    total_revenue,
    average_revenue,
    average_frequency,
    average_recency,
    revenue_contribution_pct
FROM public.rfm_segment_performance
ORDER BY revenue_contribution_pct DESC;

SELECT
    customer_id,
    segment,
    recency,
    frequency,
    monetary,
    rfm_score
FROM public.rfm_customers
ORDER BY monetary DESC
LIMIT 10;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score,
    segment
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY monetary DESC
LIMIT 20;

SELECT
    COUNT(*) AS total_at_risk_customers,
    SUM(monetary) AS total_historical_revenue,
    AVG(monetary) AS average_customer_revenue,
    AVG(recency) AS average_recency,
    SUM(frequency) AS total_orders
FROM public.rfm_customers
WHERE segment = 'At Risk';

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY
    monetary DESC,
    recency ASC
LIMIT 20;

SELECT
    CASE
        WHEN recency <= 180 THEN '0-180 Days'
        WHEN recency <= 365 THEN '181-365 Days'
        WHEN recency <= 540 THEN '366-540 Days'
        ELSE 'Above 540 Days'
    END AS inactivity_period,

    COUNT(*) AS total_customers,

    ROUND(SUM(monetary), 2) AS total_revenue,

    ROUND(AVG(monetary), 2) AS average_revenue

FROM public.rfm_customers

WHERE segment = 'At Risk'

GROUP BY 1

ORDER BY 1;

SELECT
    segment,
    total_customers,
    total_revenue,
    average_revenue,
    average_frequency,
    average_recency,
    revenue_contribution_pct
FROM public.rfm_segment_performance
ORDER BY revenue_contribution_pct DESC;

SELECT
    customer_id,
    segment,
    recency,
    frequency,
    monetary,
    rfm_score
FROM public.rfm_customers
ORDER BY monetary DESC
LIMIT 10;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score,
    segment
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY monetary DESC
LIMIT 20;

SELECT
    COUNT(*) AS total_at_risk_customers,
    SUM(monetary) AS total_historical_revenue,
    AVG(monetary) AS average_customer_revenue,
    AVG(recency) AS average_recency,
    SUM(frequency) AS total_orders
FROM public.rfm_customers
WHERE segment = 'At Risk';

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY
    monetary DESC,
    recency ASC
LIMIT 20;

SELECT
    CASE
        WHEN recency <= 180 THEN '0-180 Days'
        WHEN recency <= 365 THEN '181-365 Days'
        WHEN recency <= 540 THEN '366-540 Days'
        ELSE 'Above 540 Days'
    END AS inactivity_period,

    COUNT(*) AS total_customers,

    ROUND(SUM(monetary), 2) AS total_revenue,

    ROUND(AVG(monetary), 2) AS average_revenue

FROM public.rfm_customers

WHERE segment = 'At Risk'

GROUP BY 1

ORDER BY 1;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    rfm_score,
    segment,

    CASE
        WHEN monetary >= 20000 THEN 'Very High Value'
        WHEN monetary >= 10000 THEN 'High Value'
        WHEN monetary >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_value_category

FROM public.rfm_customers

WHERE segment = 'At Risk'

ORDER BY monetary DESC

LIMIT 30;

SELECT
    segment,
    total_customers,
    total_revenue,
    average_revenue,
    average_frequency,
    average_recency,
    revenue_contribution_pct
FROM public.rfm_segment_performance
ORDER BY revenue_contribution_pct DESC;

SELECT
    customer_id,
    segment,
    recency,
    frequency,
    monetary,
    rfm_score
FROM public.rfm_customers
ORDER BY monetary DESC
LIMIT 10;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score,
    segment
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY monetary DESC
LIMIT 20;

SELECT
    COUNT(*) AS total_at_risk_customers,
    SUM(monetary) AS total_historical_revenue,
    AVG(monetary) AS average_customer_revenue,
    AVG(recency) AS average_recency,
    SUM(frequency) AS total_orders
FROM public.rfm_customers
WHERE segment = 'At Risk';

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY
    monetary DESC,
    recency ASC
LIMIT 20;

SELECT
    CASE
        WHEN recency <= 180 THEN '0-180 Days'
        WHEN recency <= 365 THEN '181-365 Days'
        WHEN recency <= 540 THEN '366-540 Days'
        ELSE 'Above 540 Days'
    END AS inactivity_period,

    COUNT(*) AS total_customers,

    ROUND(SUM(monetary), 2) AS total_revenue,

    ROUND(AVG(monetary), 2) AS average_revenue

FROM public.rfm_customers

WHERE segment = 'At Risk'

GROUP BY 1

ORDER BY 1;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    rfm_score,
    segment,

    CASE
        WHEN monetary >= 20000 THEN 'Very High Value'
        WHEN monetary >= 10000 THEN 'High Value'
        WHEN monetary >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_value_category

FROM public.rfm_customers

WHERE segment = 'At Risk'

ORDER BY monetary DESC

LIMIT 30;

SELECT
    CASE
        WHEN monetary >= 20000 THEN 'Very High Value'
        WHEN monetary >= 10000 THEN 'High Value'
        WHEN monetary >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_category,

    COUNT(*) AS total_customers,

    ROUND(SUM(monetary), 2) AS total_revenue,

    ROUND(AVG(monetary), 2) AS average_revenue,

    ROUND(AVG(recency), 2) AS average_inactivity_days

FROM public.rfm_customers

WHERE segment = 'At Risk'

GROUP BY 1

ORDER BY total_revenue DESC;

SELECT
    segment,
    total_customers,
    total_revenue,
    average_revenue,
    average_frequency,
    average_recency,
    revenue_contribution_pct
FROM public.rfm_segment_performance
ORDER BY revenue_contribution_pct DESC;

SELECT
    customer_id,
    segment,
    recency,
    frequency,
    monetary,
    rfm_score
FROM public.rfm_customers
ORDER BY monetary DESC
LIMIT 10;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score,
    segment
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY monetary DESC
LIMIT 20;

SELECT
    COUNT(*) AS total_at_risk_customers,
    SUM(monetary) AS total_historical_revenue,
    AVG(monetary) AS average_customer_revenue,
    AVG(recency) AS average_recency,
    SUM(frequency) AS total_orders
FROM public.rfm_customers
WHERE segment = 'At Risk';

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY
    monetary DESC,
    recency ASC
LIMIT 20;

SELECT
    CASE
        WHEN recency <= 180 THEN '0-180 Days'
        WHEN recency <= 365 THEN '181-365 Days'
        WHEN recency <= 540 THEN '366-540 Days'
        ELSE 'Above 540 Days'
    END AS inactivity_period,

    COUNT(*) AS total_customers,

    ROUND(SUM(monetary), 2) AS total_revenue,

    ROUND(AVG(monetary), 2) AS average_revenue

FROM public.rfm_customers

WHERE segment = 'At Risk'

GROUP BY 1

ORDER BY 1;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    rfm_score,
    segment,

    CASE
        WHEN monetary >= 20000 THEN 'Very High Value'
        WHEN monetary >= 10000 THEN 'High Value'
        WHEN monetary >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_value_category

FROM public.rfm_customers

WHERE segment = 'At Risk'

ORDER BY monetary DESC

LIMIT 30;

SELECT
    CASE
        WHEN monetary >= 20000 THEN 'Very High Value'
        WHEN monetary >= 10000 THEN 'High Value'
        WHEN monetary >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_category,

    COUNT(*) AS total_customers,

    ROUND(SUM(monetary), 2) AS total_revenue,

    ROUND(AVG(monetary), 2) AS average_revenue,

    ROUND(AVG(recency), 2) AS average_inactivity_days

FROM public.rfm_customers

WHERE segment = 'At Risk'

GROUP BY 1

ORDER BY total_revenue DESC;


WITH customer_categories AS (
    SELECT
        customer_id,
        segment,
        monetary,
        recency,
        frequency,
        CASE
            WHEN monetary >= 20000 THEN 'Very High Value'
            WHEN monetary >= 10000 THEN 'High Value'
            WHEN monetary >= 5000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS customer_value_category
    FROM public.rfm_customers
)

SELECT
    segment,
    customer_value_category,
    COUNT(*) AS total_customers,
    ROUND(SUM(monetary), 2) AS total_revenue,
    ROUND(AVG(monetary), 2) AS average_revenue,
    ROUND(AVG(recency), 2) AS average_recency,
    ROUND(AVG(frequency), 2) AS average_frequency
FROM customer_categories
GROUP BY segment, customer_value_category
ORDER BY segment, total_revenue DESC;

SELECT
    segment,
    total_customers,
    total_revenue,
    average_revenue,
    average_frequency,
    average_recency,
    revenue_contribution_pct
FROM public.rfm_segment_performance
ORDER BY revenue_contribution_pct DESC;

SELECT
    customer_id,
    segment,
    recency,
    frequency,
    monetary,
    rfm_score
FROM public.rfm_customers
ORDER BY monetary DESC
LIMIT 10;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score,
    segment
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY monetary DESC
LIMIT 20;

SELECT
    COUNT(*) AS total_at_risk_customers,
    SUM(monetary) AS total_historical_revenue,
    AVG(monetary) AS average_customer_revenue,
    AVG(recency) AS average_recency,
    SUM(frequency) AS total_orders
FROM public.rfm_customers
WHERE segment = 'At Risk';

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY
    monetary DESC,
    recency ASC
LIMIT 20;

SELECT
    CASE
        WHEN recency <= 180 THEN '0-180 Days'
        WHEN recency <= 365 THEN '181-365 Days'
        WHEN recency <= 540 THEN '366-540 Days'
        ELSE 'Above 540 Days'
    END AS inactivity_period,

    COUNT(*) AS total_customers,

    ROUND(SUM(monetary), 2) AS total_revenue,

    ROUND(AVG(monetary), 2) AS average_revenue

FROM public.rfm_customers

WHERE segment = 'At Risk'

GROUP BY 1

ORDER BY 1;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    rfm_score,
    segment,

    CASE
        WHEN monetary >= 20000 THEN 'Very High Value'
        WHEN monetary >= 10000 THEN 'High Value'
        WHEN monetary >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_value_category

FROM public.rfm_customers

WHERE segment = 'At Risk'

ORDER BY monetary DESC

LIMIT 30;

SELECT
    CASE
        WHEN monetary >= 20000 THEN 'Very High Value'
        WHEN monetary >= 10000 THEN 'High Value'
        WHEN monetary >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_category,

    COUNT(*) AS total_customers,

    ROUND(SUM(monetary), 2) AS total_revenue,

    ROUND(AVG(monetary), 2) AS average_revenue,

    ROUND(AVG(recency), 2) AS average_inactivity_days

FROM public.rfm_customers

WHERE segment = 'At Risk'

GROUP BY 1

ORDER BY total_revenue DESC;


WITH customer_categories AS (
    SELECT
        customer_id,
        segment,
        monetary,
        recency,
        frequency,
        CASE
            WHEN monetary >= 20000 THEN 'Very High Value'
            WHEN monetary >= 10000 THEN 'High Value'
            WHEN monetary >= 5000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS customer_value_category
    FROM public.rfm_customers
)

SELECT
    segment,
    customer_value_category,
    COUNT(*) AS total_customers,
    ROUND(SUM(monetary), 2) AS total_revenue,
    ROUND(AVG(monetary), 2) AS average_revenue,
    ROUND(AVG(recency), 2) AS average_recency,
    ROUND(AVG(frequency), 2) AS average_frequency
FROM customer_categories
GROUP BY segment, customer_value_category
ORDER BY segment, total_revenue DESC;

SELECT
    segment,
    total_customers,
    total_revenue,
    average_revenue,
    average_frequency,
    average_recency,
    revenue_contribution_pct
FROM public.rfm_segment_performance
ORDER BY revenue_contribution_pct DESC;

SELECT
    customer_id,
    segment,
    recency,
    frequency,
    monetary,
    rfm_score
FROM public.rfm_customers
ORDER BY monetary DESC
LIMIT 10;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score,
    segment
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY monetary DESC
LIMIT 20;

SELECT
    COUNT(*) AS total_at_risk_customers,
    SUM(monetary) AS total_historical_revenue,
    AVG(monetary) AS average_customer_revenue,
    AVG(recency) AS average_recency,
    SUM(frequency) AS total_orders
FROM public.rfm_customers
WHERE segment = 'At Risk';

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    rfm_score
FROM public.rfm_customers
WHERE segment = 'At Risk'
ORDER BY
    monetary DESC,
    recency ASC
LIMIT 20;

SELECT
    CASE
        WHEN recency <= 180 THEN '0-180 Days'
        WHEN recency <= 365 THEN '181-365 Days'
        WHEN recency <= 540 THEN '366-540 Days'
        ELSE 'Above 540 Days'
    END AS inactivity_period,

    COUNT(*) AS total_customers,

    ROUND(SUM(monetary), 2) AS total_revenue,

    ROUND(AVG(monetary), 2) AS average_revenue

FROM public.rfm_customers

WHERE segment = 'At Risk'

GROUP BY 1

ORDER BY 1;

SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    rfm_score,
    segment,

    CASE
        WHEN monetary >= 20000 THEN 'Very High Value'
        WHEN monetary >= 10000 THEN 'High Value'
        WHEN monetary >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_value_category

FROM public.rfm_customers

WHERE segment = 'At Risk'

ORDER BY monetary DESC

LIMIT 30;

SELECT
    CASE
        WHEN monetary >= 20000 THEN 'Very High Value'
        WHEN monetary >= 10000 THEN 'High Value'
        WHEN monetary >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_category,

    COUNT(*) AS total_customers,

    ROUND(SUM(monetary), 2) AS total_revenue,

    ROUND(AVG(monetary), 2) AS average_revenue,

    ROUND(AVG(recency), 2) AS average_inactivity_days

FROM public.rfm_customers

WHERE segment = 'At Risk'

GROUP BY 1

ORDER BY total_revenue DESC;


WITH customer_categories AS (
    SELECT
        customer_id,
        segment,
        monetary,
        recency,
        frequency,
        CASE
            WHEN monetary >= 20000 THEN 'Very High Value'
            WHEN monetary >= 10000 THEN 'High Value'
            WHEN monetary >= 5000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS customer_value_category
    FROM public.rfm_customers
)

SELECT
    segment,
    customer_value_category,
    COUNT(*) AS total_customers,
    ROUND(SUM(monetary), 2) AS total_revenue,
    ROUND(AVG(monetary), 2) AS average_revenue,
    ROUND(AVG(recency), 2) AS average_recency,
    ROUND(AVG(frequency), 2) AS average_frequency
FROM customer_categories
GROUP BY segment, customer_value_category
ORDER BY segment, total_revenue DESC;


SELECT
    segment,
    COUNT(*) AS total_customers,

    ROUND(SUM(monetary), 2) AS total_revenue,

    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage,

    ROUND(
        100.0 * SUM(monetary) /
        SUM(SUM(monetary)) OVER (),
        2
    ) AS revenue_contribution_pct,

    ROUND(AVG(monetary), 2) AS average_customer_value,

    ROUND(AVG(recency), 2) AS average_recency,

    ROUND(AVG(frequency), 2) AS average_frequency

FROM public.rfm_customers

GROUP BY segment

ORDER BY total_revenue DESC;


