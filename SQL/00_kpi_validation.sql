-- Supplier Intelligence | KPI validation | MySQL 8.4
USE procurement_analytics;

-- Matches the Power BI definitions:
-- Total Spend: all order statuses, net of line discounts.
-- Total Orders: all distinct orders.
-- Active Suppliers: suppliers with supplier_status = 'Active'.
-- Average Delivered Order Value: net spend on Delivered orders / Delivered orders.

SELECT
    ROUND(SUM(pol.quantity * pol.unit_price *
        (1 - COALESCE(pol.discount_pct, 0) / 100)), 2) AS total_spend,
    COUNT(DISTINCT po.order_id) AS total_orders,
    (SELECT COUNT(DISTINCT supplier_id)
     FROM suppliers
     WHERE supplier_status = 'Active') AS active_suppliers,
    ROUND(
        SUM(CASE WHEN po.order_status = 'Delivered'
            THEN pol.quantity * pol.unit_price *
                 (1 - COALESCE(pol.discount_pct, 0) / 100)
            ELSE 0 END)
        / NULLIF(COUNT(DISTINCT CASE
            WHEN po.order_status = 'Delivered' THEN po.order_id END), 0),
        2
    ) AS average_delivered_order_value
FROM purchase_orders po
JOIN purchase_order_lines pol ON po.order_id = pol.order_id;

-- Reconciliation by order status
SELECT order_status, COUNT(DISTINCT order_id) AS order_count
FROM purchase_orders
GROUP BY order_status
ORDER BY order_status;

-- Reconciliation by supplier status
SELECT supplier_status, COUNT(*) AS supplier_count
FROM suppliers
GROUP BY supplier_status
ORDER BY supplier_status;
