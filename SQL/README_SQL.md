# SQL scripts – Supplier Intelligence

MySQL 8.4 scripts for the Supplier Intelligence procurement analytics portfolio project.

## Files
- `00_kpi_validation.sql` – validates the headline Power BI KPIs.
- `01_supplier_performance.sql` – creates supplier-level OTD and delivery variance.
- `02_supplier_quality.sql` – creates supplier-level defect rate and quality status.
- `03_cost_optimization.sql` – creates product-level price benchmarks and estimated savings.

## Execution order
Run the four `.sql` files in numeric order in MySQL Workbench, connected to `procurement_analytics`.

## Schema notes to verify before running
- `01_supplier_performance.sql` assumes `purchase_orders.expected_delivery_date`.
- `03_cost_optimization.sql` assumes `products.product_category`.
- Existing project schema also uses `deliveries.actual_delivery_date`, `deliveries.delivery_status`,
  `quality_records.inspected_quantity`, `quality_records.defective_quantity`,
  and `purchase_order_lines.discount_pct`.

The scripts do not create or replace source tables and do not insert data. They create or replace analytical views only.

## Metric definitions
- Spend = quantity × unit price × (1 − discount percentage / 100).
- OTD = delivered orders received on/before expected date divided by delivered orders with both dates.
- Delivery variance = actual date minus expected date; negative means early.
- Defect rate = defective units divided by inspected units.
- Potential savings compares each supplier's weighted average net unit price with the lowest observed weighted average net unit price for the same product.

Data and quality thresholds are illustrative. Potential savings are estimates, not guaranteed savings. Validate specifications, quality, volumes, contractual terms, delivery conditions and supplier capacity before taking action.
