# E-commerce Order & Payment Dashboard

Power BI dashboard project for analyzing e-commerce orders, revenue, payment success, affiliate quality, and regional sales performance.

## Overview

This project was built to answer a practical business question: after orders are created, which ones actually turn into reliable revenue, and where are the bottlenecks across payment methods, affiliate channels, and sales regions?

The dashboard focuses on both commercial performance and operational quality. Instead of looking only at top-line order count, it tracks whether orders are successfully paid, where cancellations happen, and which channels generate higher-quality demand.

## Business Questions

- Which payment methods convert more reliably?
- Which affiliate sources bring high order volume but weaker payment quality?
- Which regions generate the most revenue and which also show higher cancellation pressure?
- Which products contribute the most to realized revenue?

## Tools

- `Power BI`
- `Excel`
- `SQL`

## Dataset Snapshot

- Total Orders: `3200`
- Total Customers: `1750`
- Successful Payments: `2616`
- Payment Success Rate: `81.75%`
- Realized Revenue: `1,636,850,000 VND`
- Average Order Value: `625,707 VND`

## Dashboard Scope

### KPI Cards

- `Total Revenue`
- `Total Orders`
- `Successful Payments`
- `Payment Success Rate`
- `Average Order Value`
- `Total Customers`

### Charts

- `Revenue by Month`
- `Orders by Payment Method`
- `Payment Status Breakdown`
- `Top 10 Products by Revenue`
- `Revenue by Region`

### Slicers

- `region`
- `payment_method`
- `affiliate_source`
- `category`

## Key Insights

### 1. Prepaid methods outperformed COD

- `MoMo`: `87.95%` payment success rate
- `Card`: `87.15%`
- `SePay Bank Transfer`: `85.91%`
- `COD`: `68.42%`

### 2. TikTok Affiliate drove volume but weaker conversion quality

- Orders: `659`
- Payment success rate: `70.71%`
- Cancellation rate: `18.21%`
- COD share in this channel: `43.40%`

### 3. Ho Chi Minh City led revenue but also had the most cancelled orders

- Realized revenue: `510,250,000 VND`
- Cancelled orders: `100`
- Cancellation rate: `9.75%`

## Repository Structure

- `data/ecommerce_orders.xlsx`: Excel dataset for Power BI import
- `data/ecommerce_orders.csv`: CSV version of the dataset
- `docs/data_dictionary.md`: column definitions
- `docs/powerbi_guide.md`: DAX measures, chart mapping, and insights
- `docs/powerbi_quick_build.md`: fastest path to build the dashboard page
- `docs/interview_prep.md`: project story, Q&A, KPI logic, and role-specific talking points
- `docs/interview_script_vi.md`: natural Vietnamese speaking script for interviews
- `docs/portfolio_description.md`: ready-to-use text for GitHub, portfolio, and LinkedIn
- `docs/one_day_checklist.md`: step-by-step checklist to finish the project in one day
- `sql/dashboard_queries_postgres.sql`: SQL queries for KPI validation and deeper analysis
- `powerbi/theme.json`: optional Power BI theme
- `scripts/generate_dataset.ps1`: reproducible dataset generator

## Quick Start

1. Import `data/ecommerce_orders.xlsx` or `data/ecommerce_orders.csv` into Power BI.
2. Set `order_date` to `Date/Time`.
3. Optionally import `powerbi/theme.json`.
4. Create the six DAX measures from `docs/powerbi_guide.md`.
5. Build the one-page dashboard using `docs/powerbi_quick_build.md`.

## SQL Validation

The file `sql/dashboard_queries_postgres.sql` includes KPI checks and analysis queries for:

- monthly revenue
- payment success by method
- affiliate source quality
- regional operations scorecard
- category performance
- repeat customers
- net revenue excluding returns

## Interview And Portfolio Prep

- `docs/interview_prep.md`: structured interview answers
- `docs/interview_script_vi.md`: natural Vietnamese version for speaking
- `docs/portfolio_description.md`: copy-ready content for GitHub, portfolio, and LinkedIn
- `docs/one_day_checklist.md`: execution order for finishing the project and posting it
