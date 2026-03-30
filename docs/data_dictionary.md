# Data Dictionary

| Column | Description |
| --- | --- |
| `order_id` | Unique order identifier |
| `order_date` | Order timestamp |
| `customer_id` | Unique customer identifier |
| `region` | Sales region or city |
| `product_name` | Product purchased |
| `category` | Product category |
| `quantity` | Units ordered |
| `unit_price` | Price per unit in VND |
| `revenue` | Gross order value in VND, calculated as `quantity * unit_price` |
| `payment_method` | Payment channel used by the customer |
| `payment_status` | Payment outcome: `Success`, `Pending`, or `Failed` |
| `order_status` | Order lifecycle status: `Completed`, `Processing`, `Shipped`, `Cancelled`, or `Returned` |
| `affiliate_source` | Customer acquisition source or affiliate channel |

## Included Values

- `payment_method`: `MoMo`, `SePay Bank Transfer`, `COD`, `Card`
- `payment_status`: `Success`, `Pending`, `Failed`
- `order_status`: `Completed`, `Processing`, `Shipped`, `Cancelled`, `Returned`
- `affiliate_source`: `Facebook Ads`, `TikTok Affiliate`, `KOL/KOC`, `Google Organic`, `Email`, `Direct`
- `region`: `Ho Chi Minh City`, `Ha Noi`, `Da Nang`, `Can Tho`, `Hai Phong`, `Binh Duong`
