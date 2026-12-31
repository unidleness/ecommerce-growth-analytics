# E-commerce Growth Analytics
## Business Analysis Report

### 1. Project Background

This project analyzes historical e-commerce transaction data from the Olist public dataset. The purpose is to understand business performance, customer purchasing behavior, and repeat purchase patterns.

### 2. Analysis Objectives

- Analyze order and sales performance.
- Understand customer purchasing behavior.
- Identify repeat customers.
- Perform basic RFM customer segmentation.
- Develop data-driven customer growth strategies.

### 3. Data Source

Dataset: Olist Brazilian E-Commerce Public Dataset.

Main tables:
- `customers` (`customer_id`, `customer_unique_id`, location attributes)
- `orders` (`order_id`, `order_status`, purchase & delivery timestamps)
- `order_items` (`order_id`, `product_id`, `price`, `freight_value`)
- `products` (`product_id`, `product_category_name`, dimensions/weight)
- `order_payments` (`payment_type`, `payment_installments`, `payment_value`)
- `order_reviews` (`review_score`, comments, creation timestamps)

### 4. Analysis Methods

- SQL data querying and aggregation
- Multi-table joins
- Customer purchase frequency analysis
- Repeat purchase rate calculation
- RFM analysis
- Metabase data visualization

### 5. Key Findings

#### A. Overall Business & Fulfillment Performance
- **Total Orders:** `198,882`
- **Delivered Orders:** `192,956`
- **Product Revenue:** `26.4M`
- **Average Order Value (AOV):** `274.08`
- **High Fulfillment Success Rate:** According to the Order Status Distribution chart, `97.02%` of orders are successfully delivered, while only `2.98%` fall into "Other" statuses (e.g., canceled, unavailable, invoicing/processing). This indicates strong operational stability in fulfillment.

#### B. Revenue & Customer Growth Trends (2016-09 to 2018-08)
- **Rapid Scaling Phase (2016–2017):** Monthly revenue grew steadily from near zero in late 2016 to over `1.1M` by mid-2017, accompanied by consistent growth in monthly active customers.
- **Seasonal Peak in November 2017:** Revenue surged to a historical high of nearly `2.0M` in November 2017 (with monthly customers exceeding `7.0k`), likely driven by Q4 promotional events (e.g., Black Friday). December 2017 saw a temporary post-peak dip, followed by a strong rebound in January 2018.
- **Mature Plateau & Softening (2018):** From March to May 2018, revenue remained high around `1.8M–1.9M` with monthly customers steady near `6.5k–7.0k`. However, June to August 2018 shows a slight plateau/softening in both revenue (`~1.6M–1.7M`) and customer volume, signaling potential market saturation or the need for new acquisition and retention levers.

#### C. Data-Level Opportunities for Deeper Segmentation
- **Repeat Customer Identification:** The `customers` table distinguishes `customer_id` (order-level) from `customer_unique_id` (true entity), enabling accurate repeat purchase rate (RPR) and RFM segmentation.
- **AOV vs. Product Revenue Nuance:** AOV (`274.08`) is substantially higher than the ratio of Product Revenue to Total Orders (`26.4M / 198,882 ≈ 132.7`), suggesting AOV or payment metrics incorporate freight (`freight_value`), total payment value (`order_payments.payment_value`), or installment definitions that should be standardized.

### 6. Business Recommendations

1. **Boost Repeat Purchases via RFM Segmentation:**
   - Join `orders` and `customers` using `customer_unique_id` to segment high-value and recently active buyers.
   - Target one-time buyers from the 2017 growth surge with automated post-purchase cross-sell campaigns and loyalty incentives to raise Customer Lifetime Value (LTV).

2. **Capitalize on Q4 / November Peak Seasonality:**
   - Replicate the November 2017 peak by pre-planning inventory, seller capacity, and carrier logistics ahead of Q4 campaigns.
   - Provide limited-time installment promotions (`order_payments.payment_installments`) to stimulate high-ticket purchases during seasonal peaks.

3. **Address the Mid-2018 Growth Plateau:**
   - Investigate why customer acquisition slowed in Jun–Aug 2018 by analyzing geographic expansion opportunities (`customer_state`, `customer_city`) and category performance (`product_category_name`).
   - Reactivate dormant customers acquired in 2017 before they churn permanently.

4. **Reduce Non-Delivered Orders ("Other" 2.98%):**
   - Analyze the 2.98% non-delivered orders using `order_status` and timestamp differences (`order_purchase_timestamp` vs. `order_delivered_customer_date` vs. `order_estimated_delivery_date`).
   - Reduce cancellations and SLA breaches to protect fulfillment margins and customer trust.

5. **Optimize Freight & Product Mix:**
   - Correlate `freight_value`, product dimensions/weight (`product_weight_g`, `product_length_cm`, etc.), and `price` by category to identify low-margin shipping bottlenecks and promote high-margin, lighter products.

6. **Leverage Review Data for Retention:**
   - Monitor `order_reviews` (`review_score` and `review_answer_timestamp`) to identify delivery or product issues early, ensuring high satisfaction during peak periods.

### 7. Limitations

- The dataset contains historical transactions rather than current market data.
- Revenue metrics depend on the selected calculation definitions (e.g., Product Revenue vs. `order_payments.payment_value` including freight, and the discrepancy between aggregated Product Revenue and displayed AOV).
- Recommendations have not been validated through real-world A/B testing.
