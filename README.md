# Supplier Intelligence – Procurement Analytics

**A data analytics portfolio project focused on supplier performance, purchasing spend, quality analysis and cost optimization using MySQL and Power BI.**

---
<img width="1328" height="745" alt="image" src="https://github.com/user-attachments/assets/b451cafe-13a6-400e-ad21-a4c64723eaaa" />

## Project Overview

This project demonstrates how procurement data can be transformed into actionable business insights.

The goal is to provide a consolidated view of supplier performance, identify potential cost-saving opportunities, monitor product quality and support data-driven procurement decisions.

The solution combines SQL-based data analysis with an interactive Power BI dashboard.

## Business Questions

The dashboard is designed to help answer the following questions:

- How much are we spending, and which suppliers and categories account for the largest share?
- Which suppliers consistently deliver on time?
- Which suppliers have the highest defect rates?
- Where are the biggest potential cost-saving opportunities?
- Which suppliers require further investigation based on cost and performance?

## Dashboard Overview

The Power BI report consists of four analytical pages:

### 1. Supplier Intelligence – Executive Overview
- Total purchasing spend
- Active supplier base
- Number of purchase orders
- Average delivered order value
- Spend analysis by supplier and product category
- Purchasing trends over time
<img width="1328" height="745" alt="Screenshot 2026-11-30 184320" src="https://github.com/user-attachments/assets/9834f829-5575-4211-b569-f46d6a16628c" />

### 2. Supplier Performance
- On-Time Delivery (OTD)
- Average delivery variance
- Supplier performance comparison
- Identification of suppliers with potential delivery risks
<img width="1321" height="745" alt="Screenshot 2026-11-30 184739" src="https://github.com/user-attachments/assets/4cf70b5d-dc74-4059-8f9f-83dd5129b794" />

### 3. Supplier Quality
- Defect rate analysis
- Inspected and defective quantities
- Supplier quality comparison
- Quality status classification
- Identification of suppliers requiring monitoring
<img width="1322" height="746" alt="image" src="https://github.com/user-attachments/assets/bfe67fff-c2a4-48dd-bd55-678c694afb1c" />

### 4. Cost Optimization
- Estimated potential savings
- Supplier price benchmarking
- Weighted average unit price comparison
- Supplier cost and performance prioritization
- Identification of negotiation opportunities
<img width="1322" height="746" alt="image" src="https://github.com/user-attachments/assets/ea67f6c5-1064-43af-a962-d9dc2074a676" />

## Tools & Technologies

| Technology | Application |
|---|---|
| MySQL 8.4 | Data storage, SQL analysis and analytical views |
| SQL | Joins, aggregations, CTEs, CASE WHEN, window functions |
| Power BI | Interactive dashboards and data visualization |
| DAX | Business metrics and KPI calculations |
| Power Query | Data preparation and transformation |
| GitHub | Project documentation and version control |

## Key Metrics & Methodology

**On-Time Delivery (OTD)**

Percentage of delivered orders received on or before the expected delivery date.

`OTD = On-time delivered orders / Total delivered orders × 100`

**Defect Rate**

Percentage of defective units compared to the total number of inspected units.

`Defect Rate = Defective units / Inspected units × 100`

**Potential Savings**

Estimated savings based on the difference between a supplier's weighted average unit price and the lowest observed weighted average price for the same product, multiplied by the purchased quantity.

`Potential Savings = Price Gap × Purchased Quantity`

These metrics are used to identify performance gaps, assess supplier risk and highlight areas for further procurement analysis.

## Key Business Insights

The analysis supports several procurement activities:

- Identifying suppliers with high purchasing spend and potential delivery risks.
- Highlighting products with significant price differences across suppliers.
- Identifying suppliers with quality issues that may require corrective actions.
- Supporting supplier negotiations with data-driven price benchmarks.
- Prioritizing opportunities based on both financial impact and supplier performance.

## Data & Assumptions

The project uses a fictional procurement dataset created for portfolio and demonstration purposes.

The data includes suppliers, products, purchase orders, order lines, deliveries and quality inspection records.

The cost-saving figures represent estimated opportunities, not confirmed or guaranteed savings.

Supplier risk categories and quality thresholds are illustrative assumptions created for this project. They do not represent official company policies or procurement standards.

## Repository Structure

```text
supplier-intelligence-procurement-analytics/
│
├── SQL/
│   ├── 01_executive_overview.sql
│   ├── 02_delivery_performance.sql
│   ├── 03_supplier_quality.sql
│   └── 04_cost_optimization.sql
│
├── README.md
│
└── Supplier_Intelligence_Analytics.pbix
```

## Project Objective

This project demonstrates my ability to combine business understanding, SQL analysis and Power BI development to turn procurement data into meaningful insights.

It reflects my interest in data-driven decision-making, supplier analytics and continuous improvement of business processes.
