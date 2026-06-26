/* ============================================================
   SQL DATA ANALYTICS PROJECT
   Dataset: Dataset_for_Data_Analytics.xlsx (1,200 e-commerce orders)
   Goal: Extract insights using SELECT, WHERE, ORDER BY, GROUP BY,
         and aggregations (COUNT, SUM, AVG)

   Table: orders
   Columns: OrderID, Date, CustomerID, Product, Quantity, UnitPrice,
            ShippingAddress, PaymentMethod, OrderStatus, TrackingNumber,
            ItemsInCart, CouponCode, ReferralSource, TotalPrice
   ============================================================ */


/* ------------------------------------------------------------
   1. BASIC SELECT
   Preview the dataset structure
------------------------------------------------------------ */
SELECT *
FROM orders
LIMIT 10;


/* ------------------------------------------------------------
   2. COUNT — Total number of orders
------------------------------------------------------------ */
SELECT COUNT(*) AS total_orders
FROM orders;


/* ------------------------------------------------------------
   3. SUM — Total revenue generated
------------------------------------------------------------ */
SELECT SUM(TotalPrice) AS total_revenue
FROM orders;


/* ------------------------------------------------------------
   4. AVG — Average order value across all orders
------------------------------------------------------------ */
SELECT ROUND(AVG(TotalPrice), 2) AS avg_order_value
FROM orders;


/* ------------------------------------------------------------
   5. GROUP BY + SUM + COUNT — Revenue and order count by product
   Insight: Identifies top-performing products by total revenue
------------------------------------------------------------ */
SELECT
    Product,
    COUNT(*)            AS order_count,
    SUM(TotalPrice)      AS total_revenue
FROM orders
GROUP BY Product
ORDER BY total_revenue DESC;


/* ------------------------------------------------------------
   6. GROUP BY + AVG — Average order value per product
   Insight: Shows which product has the highest average spend
------------------------------------------------------------ */
SELECT
    Product,
    ROUND(AVG(TotalPrice), 2) AS avg_order_value
FROM orders
GROUP BY Product
ORDER BY avg_order_value DESC;


/* ------------------------------------------------------------
   7. WHERE — Filter cancelled orders, sorted by value
   Insight: Surfaces the highest-value cancelled orders (lost revenue)
------------------------------------------------------------ */
SELECT
    OrderID,
    Product,
    TotalPrice,
    OrderStatus
FROM orders
WHERE OrderStatus = 'Cancelled'
ORDER BY TotalPrice DESC
LIMIT 10;


/* ------------------------------------------------------------
   8. WHERE — Filter high-value orders (> 2000)
   Insight: Identifies premium/bulk orders worth investigating
------------------------------------------------------------ */
SELECT
    OrderID,
    Product,
    Quantity,
    UnitPrice,
    TotalPrice
FROM orders
WHERE TotalPrice > 2000
ORDER BY TotalPrice DESC;


/* ------------------------------------------------------------
   9. GROUP BY + COUNT — Orders by payment method
   Insight: Shows customer payment preferences
------------------------------------------------------------ */
SELECT
    PaymentMethod,
    COUNT(*) AS num_orders
FROM orders
GROUP BY PaymentMethod
ORDER BY num_orders DESC;


/* ------------------------------------------------------------
   10. GROUP BY (date function) + SUM — Revenue trend by year
   Insight: Tracks revenue growth/decline year over year
------------------------------------------------------------ */
SELECT
    strftime('%Y', Date) AS order_year,
    SUM(TotalPrice)       AS total_revenue,
    COUNT(*)              AS num_orders
FROM orders
GROUP BY order_year
ORDER BY order_year;


/* ------------------------------------------------------------
   11. GROUP BY + SUM + COUNT — Revenue by referral source
   Insight: Identifies the most effective marketing channel
------------------------------------------------------------ */
SELECT
    ReferralSource,
    COUNT(*)         AS num_orders,
    SUM(TotalPrice)   AS total_revenue
FROM orders
GROUP BY ReferralSource
ORDER BY total_revenue DESC;


/* ------------------------------------------------------------
   12. CASE WHEN + GROUP BY — Coupon usage impact on order value
   Insight: Compares orders with vs. without a coupon applied
------------------------------------------------------------ */
SELECT
    CASE
        WHEN CouponCode IS NULL THEN 'No Coupon'
        ELSE CouponCode
    END                          AS coupon_used,
    COUNT(*)                     AS num_orders,
    ROUND(AVG(TotalPrice), 2)    AS avg_order_value
FROM orders
GROUP BY coupon_used
ORDER BY num_orders DESC;


/* ------------------------------------------------------------
   13. GROUP BY (multiple columns) + HAVING — Filtered aggregation
   Insight: Finds Product/Status combinations with significant
            order volume (40+ orders), useful for spotting
            products with high cancellation/return rates
------------------------------------------------------------ */
SELECT
    Product,
    OrderStatus,
    COUNT(*) AS num_orders
FROM orders
GROUP BY Product, OrderStatus
HAVING COUNT(*) >= 40
ORDER BY num_orders DESC;


/* ------------------------------------------------------------
   14. WHERE + ORDER BY + LIMIT — Top 5 single most expensive orders
------------------------------------------------------------ */
SELECT
    OrderID,
    Product,
    Quantity,
    UnitPrice,
    TotalPrice,
    Date
FROM orders
ORDER BY TotalPrice DESC
LIMIT 5;


/* ------------------------------------------------------------
   15. WHERE (date range) — Orders placed in 2024
------------------------------------------------------------ */
SELECT
    OrderID,
    Date,
    Product,
    TotalPrice
FROM orders
WHERE Date BETWEEN '2024-01-01' AND '2024-12-31'
ORDER BY Date;
