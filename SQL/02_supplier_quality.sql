-- Supplier Intelligence | Supplier Quality | MySQL 8.4
-- Demo thresholds, not official company standards:
-- Good <= 2.00%; Needs Monitoring >2.00% and <=2.50%;
-- High Defect Rate >2.50%; Limited Data when inspected units <1,000.

USE procurement_analytics;

CREATE OR REPLACE VIEW vw_supplier_quality AS
SELECT
    s.supplier_id,
    s.supplier_name,
    s.country,
    COUNT(DISTINCT qr.order_id) AS inspected_orders,
    ROUND(COALESCE(SUM(qr.inspected_quantity), 0), 2) AS inspected_units,
    ROUND(COALESCE(SUM(qr.defective_quantity), 0), 2) AS defective_units,
    ROUND(100.0 * SUM(qr.defective_quantity)
        / NULLIF(SUM(qr.inspected_quantity), 0), 2) AS defect_rate_pct,
    CASE
        WHEN COALESCE(SUM(qr.inspected_quantity), 0) < 1000
            THEN 'Limited Data'
        WHEN 100.0 * SUM(qr.defective_quantity)
             / NULLIF(SUM(qr.inspected_quantity), 0) <= 2.00
            THEN 'Good'
        WHEN 100.0 * SUM(qr.defective_quantity)
             / NULLIF(SUM(qr.inspected_quantity), 0) <= 2.50
            THEN 'Needs Monitoring'
        ELSE 'High Defect Rate'
    END AS quality_status
FROM suppliers s
LEFT JOIN purchase_orders po ON s.supplier_id = po.supplier_id
LEFT JOIN quality_records qr ON po.order_id = qr.order_id
GROUP BY s.supplier_id, s.supplier_name, s.country;

SELECT *
FROM vw_supplier_quality
ORDER BY defect_rate_pct DESC, inspected_units DESC, supplier_name;

-- Overall quality KPI
SELECT
    ROUND(100.0 * SUM(defective_quantity)
        / NULLIF(SUM(inspected_quantity), 0), 2) AS overall_defect_rate_pct,
    ROUND(SUM(inspected_quantity), 2) AS inspected_units,
    ROUND(SUM(defective_quantity), 2) AS defective_units
FROM quality_records;
