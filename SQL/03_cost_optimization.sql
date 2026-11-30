-- Supplier Intelligence | Cost Optimization | MySQL 8.4
-- Weighted average NET unit price per supplier/product includes discount_pct.
-- Benchmark = lowest observed weighted average net unit price for same product.
-- Potential savings = positive price gap * purchased quantity.
-- Delivered orders only. Estimated opportunity, not guaranteed savings.
-- Assumes products.product_category exists.

USE procurement_analytics;

CREATE OR REPLACE VIEW vw_cost_optimization AS
WITH supplier_prices AS (
    SELECT
        p.product_id,
        p.product_name,
        p.product_category,
        s.supplier_id,
        s.supplier_name,
        COUNT(DISTINCT po.order_id) AS number_of_orders,
        SUM(pol.quantity) AS total_quantity,
        SUM(pol.quantity * pol.unit_price *
            (1 - COALESCE(pol.discount_pct, 0) / 100)) AS total_spend,
        SUM(pol.quantity * pol.unit_price *
            (1 - COALESCE(pol.discount_pct, 0) / 100))
            / NULLIF(SUM(pol.quantity), 0) AS weighted_avg_unit_price
    FROM purchase_order_lines pol
    JOIN purchase_orders po ON pol.order_id = po.order_id
    JOIN suppliers s ON po.supplier_id = s.supplier_id
    JOIN products p ON pol.product_id = p.product_id
    WHERE po.order_status = 'Delivered'
    GROUP BY p.product_id, p.product_name, p.product_category,
             s.supplier_id, s.supplier_name
),
benchmarks AS (
    SELECT
        sp.*,
        MIN(sp.weighted_avg_unit_price)
            OVER (PARTITION BY sp.product_id) AS best_market_price
    FROM supplier_prices sp
)
SELECT
    product_id, product_name, product_category,
    supplier_id, supplier_name, number_of_orders, total_quantity,
    ROUND(total_spend, 2) AS total_spend,
    ROUND(weighted_avg_unit_price, 2) AS avg_unit_price,
    ROUND(best_market_price, 2) AS best_market_price,
    ROUND(weighted_avg_unit_price - best_market_price, 2) AS price_gap,
    ROUND(100.0 * (weighted_avg_unit_price - best_market_price)
        / NULLIF(best_market_price, 0), 2) AS price_premium_pct,
    ROUND(GREATEST(weighted_avg_unit_price - best_market_price, 0)
        * total_quantity, 2) AS potential_savings
FROM benchmarks;

-- Reconcile total savings opportunity
SELECT
    ROUND(SUM(potential_savings), 2) AS total_potential_savings,
    COUNT(DISTINCT product_id) AS products_analyzed,
    COUNT(DISTINCT supplier_id) AS suppliers_analyzed
FROM vw_cost_optimization;

-- Largest product/supplier opportunities
SELECT product_name, supplier_name, number_of_orders, total_quantity,
       avg_unit_price, best_market_price, price_gap,
       price_premium_pct, potential_savings
FROM vw_cost_optimization
ORDER BY potential_savings DESC
LIMIT 20;
