use superstore_final;
SELECT *
FROM superstore_final
LIMIT 10;

DESCRIBE superstore_final;

-- Total Sales & Profit by Category
SELECT category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_final
GROUP BY category
ORDER BY total_sales DESC;

-- Loss-Making Sub-Categories
SELECT sub_category,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_final
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit;

-- Regional Performance Analysis
SELECT region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_final
GROUP BY region
ORDER BY total_profit DESC;

-- Impact of Discount on Profit
SELECT
    CASE
        WHEN discount >= 0.3 THEN 'High Discount'
        ELSE 'Low Discount'
    END AS discount_group,
    ROUND(AVG(profit), 2) AS avg_profit
FROM superstore_final
GROUP BY discount_group;

-- Percentage of Loss-Making Orders
SELECT
    ROUND(
        SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS loss_order_percentage
FROM superstore_final;

-- Most Profitable Customer Segment
SELECT segment,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_final
GROUP BY segment
ORDER BY total_profit DESC;

-- Top 5 Loss-Making Sub-Categories
SELECT sub_category,
    ROUND(SUM(profit), 2) AS total_loss
FROM superstore_final
GROUP BY sub_category
ORDER BY total_loss
LIMIT 5;




