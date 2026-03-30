# Power BI Guide

## Measures

Assume the table name is `ecommerce_orders`.

```DAX
Total Revenue =
CALCULATE(
    SUM(ecommerce_orders[revenue]),
    ecommerce_orders[payment_status] = "Success",
    ecommerce_orders[order_status] <> "Cancelled"
)

Total Orders =
COUNTROWS(ecommerce_orders)

Successful Payments =
CALCULATE(
    COUNTROWS(ecommerce_orders),
    ecommerce_orders[payment_status] = "Success"
)

Payment Success Rate =
DIVIDE([Successful Payments], [Total Orders], 0)

Average Order Value =
DIVIDE([Total Revenue], [Successful Payments], 0)

Total Customers =
DISTINCTCOUNT(ecommerce_orders[customer_id])
```

## Visual Mapping

- `Revenue by Month`: line chart, Axis `order_date` by month, Values `[Total Revenue]`
- `Orders by Payment Method`: clustered column chart, Axis `payment_method`, Values `[Total Orders]`
- `Payment Status Breakdown`: donut chart, Legend `payment_status`, Values `[Total Orders]`
- `Top 10 Products by Revenue`: bar chart, Axis `product_name`, Values `[Total Revenue]`, Top N = 10
- `Revenue by Region`: bar map or clustered bar chart, Axis `region`, Values `[Total Revenue]`

## Ready-to-Tell Insights

- `MoMo` has the strongest payment performance at `87.95%` success rate, while `COD` is much lower at `68.42%`.
- `TikTok Affiliate` brings `659` orders but only `70.71%` payment success, which is weaker than `Google Organic` at `88.03%` and `Email` at `88.22%`.
- `Ho Chi Minh City` leads realized revenue at `510,250,000 VND`, but it also has the highest cancelled order volume with `100` cancelled orders.

## Layout Suggestion

- Top row: 6 KPI cards
- Middle row: `Revenue by Month` and `Payment Status Breakdown`
- Bottom row: `Orders by Payment Method`, `Top 10 Products by Revenue`, `Revenue by Region`
