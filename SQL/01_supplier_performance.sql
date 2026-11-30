-- Supplier Intelligence | Supplier Performance | MySQL 8.4
-- Assumes purchase_orders.expected_delivery_date exists.
-- OTD = delivered orders on/before expected date / delivered orders
--       with both expected and actual dates.
-- Variance = actual date - expected date (negative = early, positive = late).

USE procurement_analytics;

CREATE OR REPLACE VIEW vw_supplier_performance AS
SELECT
    s.supplier_id,
    s.supplier_name,
    s.country,
    COUNT(DISTINCT CASE
        WHEN d.delivery_status = 'Delivered'
         AND d.actual_delivery_date IS NOT NULL
        THEN po.order_id END) AS delivered_orders,
    COUNT(DISTINCT CASE
        WHEN d.delivery_status = 'Delivered'
         AND d.actual_delivery_date IS NOT NULL
         AND po.expected_delivery_date IS NOT NULL
        THEN po.order_id END) AS orders_with_delivery_dates,
    ROUND(
        100.0 * COUNT(DISTINCT CASE
            WHEN d.delivery_status = 'Delivered'
             AND d.actual_delivery_date IS NOT NULL
             AND po.expected_delivery_date IS NOT NULL
             AND d.actual_delivery_date <= po.expected_delivery_date
            THEN po.order_id END)
        / NULLIF(COUNT(DISTINCT CASE
            WHEN d.delivery_status = 'Delivered'
             AND d.actual_delivery_date IS NOT NULL
             AND po.expected_delivery_date IS NOT NULL
            THEN po.order_id END), 0), 2
    ) AS on_time_delivery_pct,
    ROUND(AVG(CASE
        WHEN d.delivery_status = 'Delivered'
         AND d.actual_delivery_date IS NOT NULL
         AND po.expected_delivery_date IS NOT NULL
        THEN DATEDIFF(d.actual_delivery_date, po.expected_delivery_date)
    END), 2) AS avg_delivery_delay_days
FROM suppliers s
LEFT JOIN purchase_orders po ON s.supplier_id = po.supplier_id
LEFT JOIN deliveries d ON po.order_id = d.order_id
GROUP BY s.supplier_id, s.supplier_name, s.country;

SELECT *
FROM vw_supplier_performance
ORDER BY on_time_delivery_pct DESC, delivered_orders DESC, supplier_name;
