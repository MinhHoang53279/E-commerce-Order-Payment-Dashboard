# Interview Prep

## 30-Second Version

I built an `E-commerce Order & Payment Dashboard` in Power BI to track order volume, revenue, payment success, order status, affiliate source quality, and regional performance. I used a business-driven dataset with `3,200` orders, then defined six core KPIs and built a dashboard to identify payment bottlenecks and operational risks.

## 90-Second Version

This project was designed to answer a practical business question: after orders come in from different channels, which payment methods, affiliate sources, and regions actually convert into successful revenue?

I worked with an order-level dataset containing `3,200` orders and `1,750` customers across six regions, four payment methods, and six acquisition sources. I intentionally structured the data so it reflects realistic e-commerce behavior, for example `MoMo` and bank transfer performing better than `COD`, and some affiliate channels generating higher volume but weaker payment quality.

In Power BI, I built six KPI cards: `Total Revenue`, `Total Orders`, `Successful Payments`, `Payment Success Rate`, `Average Order Value`, and `Total Customers`. I then added five visuals for monthly revenue trend, payment method mix, payment status breakdown, top products, and revenue by region.

The dashboard surfaced three strong business insights. First, `MoMo` had an `87.95%` payment success rate while `COD` was only `68.42%`, which suggests prepaid channels are more reliable. Second, `TikTok Affiliate` generated `659` orders but only `70.71%` payment success and an `18.21%` cancellation rate, indicating weaker traffic quality or more COD-heavy behavior. Third, `Ho Chi Minh City` had the highest realized revenue at `510,250,000 VND`, but also the highest cancelled order volume at `100` orders, which points to operational pressure in the highest-volume market.

## Why This Project Is Good For BI / Data / Operations Roles

- It is not only a visualization project. It connects traffic, payment, and order fulfillment into one operating view.
- It shows KPI definition discipline instead of only chart building.
- It demonstrates business reasoning around conversion quality, channel efficiency, and regional operations.
- It gives you room to talk about both reporting and action.

## Business Problem

An e-commerce team does not only need to know how many orders were placed. They need to know:

- which orders turn into successful payments
- which channels bring high-volume but low-quality traffic
- which payment methods are more reliable
- which regions drive revenue but also create cancellation risk

This dashboard was built to support those decisions.

## Project Scope

- `3,200` orders in `2025`
- `1,750` customers
- `6` regions
- `4` payment methods: `MoMo`, `SePay Bank Transfer`, `COD`, `Card`
- `6` acquisition sources: `Facebook Ads`, `TikTok Affiliate`, `KOL/KOC`, `Google Organic`, `Email`, `Direct`

## My Workflow

1. Defined the business questions and KPIs first.
2. Prepared an order-level dataset with realistic payment and order status behavior.
3. Built the dashboard in Power BI.
4. Cross-checked the logic using SQL-style aggregations.
5. Interpreted the dashboard as a business reporting tool, not just as a design exercise.

## KPI Logic You Should Be Ready To Explain

### `Total Revenue`

- Current dashboard definition: sum of orders with `payment_status = Success` and `order_status <> Cancelled`
- Interview nuance: in a real company, I would confirm whether returned orders should be excluded to calculate net revenue
- In this dataset, current dashboard revenue is `1,636,850,000 VND`, while revenue excluding both `Cancelled` and `Returned` orders is `1,552,990,000 VND`
- That `83,860,000 VND` gap is a useful example of why metric definitions matter

### `Total Orders`

- Counts all orders created
- Useful for measuring total demand before payment conversion filters

### `Successful Payments`

- Counts orders where payment was completed successfully
- Useful for checkout and payment performance

### `Payment Success Rate`

- `Successful Payments / Total Orders`
- Useful for comparing payment reliability across methods and channels

### `Average Order Value`

- `Total Revenue / Successful Payments`
- Useful for understanding order quality, not just order count

### `Total Customers`

- Distinct count of `customer_id`
- Useful for showing customer base size

## Key Insights To Say In Interviews

### 1. Prepaid methods were more reliable than COD

- `MoMo`: `87.95%` success rate
- `Card`: `87.15%`
- `SePay Bank Transfer`: `85.91%`
- `COD`: `68.42%`

Why it matters:
Higher prepaid success means better revenue realization and lower cancellation risk.

Business action:
Offer vouchers or free shipping incentives for prepaid methods.

### 2. TikTok Affiliate delivered volume, but lower-quality orders

- `TikTok Affiliate`: `659` orders
- Payment success rate: `70.71%`
- Cancellation rate: `18.21%`
- `43.40%` of TikTok Affiliate orders used `COD`

Why it matters:
High order volume does not always mean high-quality revenue. A channel can look strong on top-line orders but weak on realized conversion.

Business action:
Audit affiliate partners, landing pages, and promotion quality. Consider steering this traffic toward prepaid methods.

### 3. Ho Chi Minh City was the biggest revenue region, but also the biggest operations pressure point

- Realized revenue: `510,250,000 VND`
- Cancelled orders: `100`
- Cancellation rate: `9.75%`

Why it matters:
The highest-volume market usually deserves the deepest operational review because small improvements there create outsized impact.

Business action:
Investigate address validation, confirmation flow, COD confirmation, and fulfillment SLA in high-volume regions.

### 4. Revenue showed year-end seasonality

- January realized revenue: `135,350,000 VND`
- December realized revenue: `165,300,000 VND`
- Growth from January to December: `22.13%`

Why it matters:
Demand and realized revenue both improved toward the end of the year, which can support forecasting and campaign planning.

## Example Recommendations

- Push prepaid adoption with channel-specific promotions.
- Build affiliate scorecards using both order volume and payment quality.
- Monitor cancellation hotspots by region weekly.
- Separate gross revenue and net realized revenue in a future dashboard version.

## Optional Deeper Metric If They Ask Further

- Repeat customers: `848`
- Repeat customer rate: `48.46%`

How to use it:
If an interviewer asks what I would analyze next, I can say the next step would be retention and repeat purchase behavior, because nearly half of customers already have at least two orders.

## How To Talk About The Simulated Dataset

Do not present it as random sample data.

Better way to say it:

I used a simulated but business-driven dataset because I did not have access to a real company database. Instead of generating random rows, I modeled realistic relationships between payment method, payment success, affiliate quality, and regional cancellation behavior so the dashboard could still support meaningful analysis.

Why this answer works:

- It shows honesty.
- It shows analytical intent.
- It keeps the focus on KPI design and business reasoning.

## CV Bullets You Can Use

### Version 1

- Built an interactive Power BI dashboard to monitor revenue, orders, payment success rate, and customer activity across `3,200` e-commerce orders.
- Analyzed payment outcomes, affiliate sources, and regional sales performance to identify conversion gaps and operational bottlenecks.
- Wrote SQL queries to validate KPIs and segment performance by payment method, channel, product, and region.

### Version 2

- Designed an e-commerce order and payment dashboard using `Power BI`, `Excel`, and `SQL` to track revenue, order volume, payment success, and sales performance.
- Identified business insights such as stronger prepaid payment performance, lower-quality affiliate traffic, and high-cancellation regions.
- Created KPI cards and management reporting views to support data-driven decision making.

## Questions Interviewers May Ask

### Why did you choose these KPIs?

I chose them because they cover both commercial performance and operational quality. `Total Orders` shows demand, `Total Revenue` and `AOV` show monetization, `Successful Payments` and `Payment Success Rate` show conversion quality, and `Total Customers` shows reach.

### Why is this more than a simple sales dashboard?

Because it connects acquisition, payment, and order operations. It is not only about revenue by month. It also helps identify why some orders do not convert into realized revenue.

### How did you validate your dashboard logic?

I cross-checked the Power BI measures against SQL-style aggregations and verified that the same KPI definitions produced the same totals.

### What was the main challenge?

The main challenge was defining metrics carefully. In e-commerce, a raw order count can be misleading if payment fails or the order is cancelled. I had to make sure the dashboard reflected business reality, not just raw activity.

### What would you improve next?

- Add a calendar table and period-over-period comparisons
- Add `gross revenue`, `realized revenue`, and `net revenue` separately
- Add customer retention and repeat purchase analysis
- Add fulfillment lead time and return analysis
- Add drill-through pages for affiliate and regional diagnostics

### What are the limitations of this project?

The dataset is simulated, not production data. I handled that by making the data business-driven instead of fully random, but in a real setting I would also validate assumptions with actual transaction logs and stakeholder definitions.

## Role-Specific Positioning

### If You Apply For BI / Dashboard Intern

Emphasize:

- KPI design
- data modeling mindset
- dashboard usability
- turning raw records into management reporting

### If You Apply For Data Analyst Intern

Emphasize:

- segmentation by payment method, affiliate source, and region
- root-cause style reasoning
- ability to connect metrics to business recommendations

### If You Apply For Operations Analyst Intern

Emphasize:

- payment success as an operational metric
- cancellation hotspots
- regional execution quality
- process improvement opportunities after order creation

## Suggested Answer For “Tell Me About One Project”

One project I am proud of is an `E-commerce Order & Payment Dashboard` that I built with Power BI, Excel, and SQL logic. The purpose was to monitor not just top-line sales, but also how well orders converted into successful payments across payment methods, affiliate sources, and regions.

I worked with an order-level dataset of `3,200` orders and defined six core KPIs: revenue, orders, successful payments, payment success rate, average order value, and total customers. Then I built visuals to track monthly revenue trend, payment breakdown, top products, and regional performance.

The biggest value of the project was the insights. For example, `MoMo` had a much higher success rate than `COD`, which suggests prepaid methods are more reliable. `TikTok Affiliate` generated strong order volume but weaker payment quality and higher cancellation, so I would not evaluate that channel based on order count alone. I also found that `Ho Chi Minh City` led revenue but also had the highest cancellation volume, which indicates a potential operational bottleneck in the biggest market.

This project helped me practice KPI definition, dashboard design, and business analysis in one workflow.

## Short English Pitch

I built an `E-commerce Order & Payment Dashboard` in Power BI to track revenue, order volume, payment success, affiliate performance, and regional sales. The project focused on business quality, not just top-line activity, so I used KPI definitions and SQL checks to identify which channels and payment methods actually converted into reliable revenue.
