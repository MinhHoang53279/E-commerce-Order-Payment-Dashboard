# Power BI Quick Build

## Goal

Build one clean dashboard page in `30-45` minutes using `data/ecommerce_orders.xlsx` or `data/ecommerce_orders.csv`.

## Before You Start

1. Open Power BI Desktop.
2. Import `data/ecommerce_orders.xlsx` or `data/ecommerce_orders.csv`.
3. Rename the table to `ecommerce_orders`.
4. Set data types:
   - `order_date`: Date/Time
   - `quantity`, `unit_price`, `revenue`: Whole Number

## Optional Theme

Import `powerbi/theme.json` from `View` -> `Browse for themes`.

## Create Measures

Copy the six DAX measures from `docs/powerbi_guide.md`.

## Page Layout

Use canvas `16:9`.

```text
---------------------------------------------------------------
| Title                          | region | affiliate | payment |
---------------------------------------------------------------
| Revenue | Orders | Success | Rate | AOV | Customers         |
---------------------------------------------------------------
| Revenue by Month                    | Payment Status        |
---------------------------------------------------------------
| Orders by Payment | Top 10 Products | Revenue by Region    |
---------------------------------------------------------------
```

## Build Order

1. Add page title: `E-commerce Order & Payment Dashboard`.
2. Add slicers for `region`, `affiliate_source`, `payment_method`.
3. Add 6 KPI cards:
   - `Total Revenue`
   - `Total Orders`
   - `Successful Payments`
   - `Payment Success Rate`
   - `Average Order Value`
   - `Total Customers`
4. Add line chart for `Revenue by Month`.
5. Add donut chart for `Payment Status Breakdown`.
6. Add column chart for `Orders by Payment Method`.
7. Add bar chart for `Top 10 Products by Revenue`.
8. Add bar chart for `Revenue by Region`.

## Visual Settings

- Background: `#F7F9FC`
- Card/chart background: white
- Primary color: `#2563EB`
- Success color: `#10B981`
- Warning color: `#F59E0B`
- Risk color: `#EF4444`
- Use rounded corners and light shadow only if it stays clean
- Keep chart titles short and left-aligned

## Sorting Tips

- Sort `Top 10 Products by Revenue` by `[Total Revenue]` descending.
- Sort `Revenue by Region` by `[Total Revenue]` descending.
- For the monthly chart, use the `order_date` hierarchy and show month across 2025.

## Final Check

Before exporting screenshots, confirm these three patterns are visible:

1. `MoMo` outperforms `COD` on payment success.
2. `TikTok Affiliate` drives volume but has weaker payment quality.
3. `Ho Chi Minh City` leads revenue but also shows high cancellation pressure.
