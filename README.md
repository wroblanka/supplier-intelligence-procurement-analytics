# Supplier Intelligence – Procurement Analytics

**A data analytics portfolio project focused on supplier performance, purchasing spend, quality analysis and cost optimization using MySQL and Power BI.**

This project demonstrates how procurement data can be transformed into actionable business insights to support supplier management, performance monitoring and cost optimization decisions.
<img width="1328" height="745" alt="Screenshot 2026-11-30 184320" src="https://github.com/user-attachments/assets/fd33cf11-9bd9-4b5a-a255-cb1542043fef" />

---

## Project Overview

The objective of this project is to build an analytical solution that provides a consolidated view of supplier performance and purchasing activity.

The solution combines SQL-based data analysis in MySQL with an interactive Power BI dashboard.

It focuses on four key areas:

- Purchasing spend analysis
- Supplier delivery performance
- Supplier quality monitoring
- Cost optimization and savings opportunities

The project uses a fictional dataset created for portfolio and demonstration purposes. It does not contain confidential company or Align Technology data.

## Business Questions

The analysis was designed to answer the following business questions:

1. Where is the purchasing budget being spent?
2. Which suppliers have the highest financial impact?
3. Which suppliers consistently meet delivery commitments?
4. Which suppliers show potential quality issues?
5. Where are the biggest cost-saving opportunities?
6. Which suppliers should be prioritized for further investigation or negotiation?

---

## Dashboard Overview

The Power BI report consists of four analytical pages.

### 1. Supplier Intelligence – Executive Overview

Provides a high-level overview of purchasing spend and the supplier base.

Key metrics and analysis:
- Total purchasing spend
- Active supplier base
- Number of purchase orders
- Average delivered order value
- Spend analysis by supplier and product category
- Purchasing trends over time

**Business value:** Helps identify spending concentration, key suppliers and purchasing patterns that may require further investigation.

<img width="1328" height="745" alt="Screenshot 2026-11-30 184320" src="https://github.com/user-attachments/assets/02718a9c-1e3f-42da-9bcc-328e862b12a3" />


### 2. Supplier Performance

Evaluates supplier delivery reliability and operational performance.

Key metrics and analysis:
- On-Time Delivery (OTD)
- Average delivery variance in days
- Supplier performance comparison
- Supplier scorecard
- Supplier performance by location

**Business value:** Helps identify suppliers with delivery issues and supports supplier performance reviews and operational risk assessment.

<img width="1321" height="745" alt="Screenshot 2026-11-30 184739" src="https://github.com/user-attachments/assets/d471c1f7-8b92-45e8-9933-64f47b37bf4a" />

### 3. Supplier Quality

Monitors supplier quality using inspection results and defect rates.

Key metrics and analysis:
- Defect rate
- Inspected units
- Defective units
- Supplier quality comparison
- Quality status classification
- Suppliers with the highest defect rates

**Business value:** Helps identify suppliers requiring closer quality monitoring or corrective actions.

<img width="1322" height="746" alt="Screenshot 2026-11-30 184930" src="https://github.com/user-attachments/assets/a953ea3e-ee21-464c-bb12-a1d9d704273d" />

### 4. Cost Optimization

Identifies potential savings opportunities by comparing supplier prices for the same products.

Key metrics and analysis:
- Estimated potential savings
- Products analyzed
- Suppliers with high cost opportunities
- Supplier price benchmarking
- Weighted average unit price comparison
- Supplier cost and performance prioritization

**Business value:** Helps procurement teams identify potential negotiation opportunities while considering supplier delivery performance and quality.

<img width="1322" height="746" alt="Screenshot 2026-11-30 184948" src="https://github.com/user-attachments/assets/a0b59fac-1551-4c50-9271-cf5f5a5227ee" />

---

## Data Model & Database

The project uses a relational MySQL database named `procurement_analytics`.

The database contains the following main tables:

| Table | Description |
|---|---|
| `suppliers` | Supplier information and attributes |
| `products` | Product details and categories |
| `purchase_orders` | Purchase order information and dates |
| `purchase_order_lines` | Products, quantities, prices and discounts within orders |
| `deliveries` | Actual delivery dates and delivered quantities |
| `quality_records` | Inspection quantities and defect information |

Analytical SQL views were created to prepare data for reporting:

- `vw_supplier_performance`
- `vw_supplier_quality`
- `vw_cost_optimization`
- `vw_supplier_cost_risk`

The model combines purchasing, supplier, delivery and quality data to support a consistent analytical view.

---

## SQL Analysis

SQL was used to transform and aggregate raw data, calculate KPIs and prepare analytical datasets for Power BI.

Key techniques include:

- JOINs across multiple related tables
- GROUP BY and aggregate functions
- COUNT(DISTINCT) for unique order calculations
- CASE WHEN for conditional KPI calculations
- Common Table Expressions (CTEs)
- Window functions for supplier price benchmarking
- NULLIF to prevent division-by-zero errors
- Data aggregation and analytical views

The SQL scripts used in the project are available in the `SQL` folder.

---

## KPI Definitions & Methodology

### On-Time Delivery (OTD)

Measures the percentage of delivered orders received on or before the expected delivery date.

`OTD = On-time delivered orders / Total delivered orders × 100`

In this project, the calculation is based on distinct delivered orders.

### Defect Rate

Measures the percentage of inspected units identified as defective.

`Defect Rate = Defective units / Inspected units × 100`

### Weighted Average Unit Price

Used to compare supplier prices while accounting for differences in purchased quantities.

`Weighted Average Unit Price = Total Spend / Total Purchased Quantity`

### Potential Savings

Estimates the savings opportunity by comparing a supplier's weighted average unit price with the lowest observed weighted average price for the same product.

`Potential Savings = (Supplier Price - Benchmark Price) × Purchased Quantity`

The benchmark is based on the lowest observed supplier weighted average unit price for the same product in the analyzed dataset.

**Important:** Potential savings are estimates, not guaranteed savings. Before taking action, procurement teams should validate product specifications, quality, order volumes, contractual conditions, delivery terms and supplier capacity.

### Supplier Risk Classification

The demonstration dashboard uses illustrative thresholds to group suppliers by delivery and quality performance.

These thresholds are defined for this portfolio project and do not represent official company standards.

### Quality Classification

The demonstration model uses defect-rate thresholds and inspection volume to classify supplier quality performance. Suppliers with insufficient inspection volume are classified separately as `Limited Data`.

The thresholds are illustrative and should be validated against business requirements before being used operationally.

---

## Key Business Insights

The dashboard is designed to support several types of business decisions:

- Identify suppliers and categories with the highest purchasing spend.
- Investigate suppliers with low on-time delivery performance.
- Monitor defect rates and identify potential quality concerns.
- Compare supplier prices for the same products.
- Prioritize suppliers with both high savings potential and performance risks.
- Support fact-based supplier reviews and negotiation preparation.

The key principle is to evaluate suppliers using multiple dimensions rather than selecting suppliers based on price alone.

---

## Technologies Used

| Technology | Application |
|---|---|
| MySQL | Relational database, data analysis and SQL views |
| SQL | Data transformation, KPI calculations and benchmarking |
| Power BI | Interactive dashboard and data visualization |
| DAX | Measures and analytical calculations |
| Power Query | Data preparation and transformation |
| GitHub | Version control and project documentation |

---

## Project Structure

```text
supplier-intelligence-procurement-analytics/
│
├── SQL/
│   ├── 00_kpi_validation.sql
│   ├── 01_supplier_performance.sql
│   ├── 02_supplier_quality.sql
│   ├── 03_cost_optimization.sql
│
├── README.md
│
└── Supplier_Intelligence_Analytics.pbix
```

---

## Project Scope & Limitations

This is a fictional portfolio project created to demonstrate data analytics skills in a procurement context.

- The dataset is synthetic and created for demonstration purposes.
- Supplier risk and quality thresholds are illustrative.
- Price benchmarks are based on observed prices within the dataset.
- Potential savings are theoretical estimates and require business validation.
- The dashboard is not connected to a live procurement system.

The analysis demonstrates an approach to procurement reporting and decision support rather than an official procurement methodology.

---

## Author

**Ania Wróbel**

Business & Data Analyst | SQL | Power BI | Process Automation

[GitHub Profile](https://github.com/wroblanka)

