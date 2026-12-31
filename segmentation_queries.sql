-- Decoding Customer Value: segmentation queries (PostgreSQL)
-- Customer Value Score = 60% purchase amount + 40% number of previous purchases.

-- Setup: create the table and load the cleaned data.
CREATE TABLE customer_data (
    customer_id            INTEGER PRIMARY KEY,
    age                    INTEGER,
    gender                 TEXT,
    item_purchased         TEXT,
    category               TEXT,
    purchase_amount_usd    INTEGER,
    location               TEXT,
    size                   TEXT,
    color                  TEXT,
    season                 TEXT,
    review_rating          DOUBLE PRECISION,
    subscription_status    TEXT,
    shipping_type          TEXT,
    discount_applied       TEXT,
    promo_code_used        TEXT,
    previous_purchases     INTEGER,
    payment_method         TEXT,
    frequency_of_purchases TEXT,
    customer_value_score   DOUBLE PRECISION,
    value_tier             TEXT,
    promo_dependency       INTEGER,  -- 1 = used a promotion
    satisfied_customer     INTEGER   -- 1 = review rating of 3.5 or higher
);

-- Run this line in psql from the project folder (or use Import/Export Data in pgAdmin):
-- \copy customer_data FROM 'cleaned dataset for sql.csv' WITH (FORMAT csv, HEADER true)

-- 1. Customers and average purchase by value tier
SELECT
    value_tier,
    COUNT(*) AS total_customers,
    ROUND(AVG(purchase_amount_usd), 2) AS avg_purchase
FROM customer_data
GROUP BY value_tier
ORDER BY avg_purchase DESC;

-- 2. Highest-scoring customer profiles
SELECT
    gender,
    category,
    payment_method,
    ROUND(AVG(customer_value_score)::numeric, 2) AS avg_value_score
FROM customer_data
GROUP BY gender, category, payment_method
ORDER BY avg_value_score DESC
LIMIT 10;

-- 3. Promotion use by value tier
SELECT
    value_tier,
    ROUND(AVG(promo_dependency), 2) AS avg_promo_dependency
FROM customer_data
GROUP BY value_tier;

-- 4. Satisfaction by value tier
SELECT
    value_tier,
    ROUND(AVG(review_rating)::numeric, 2) AS avg_rating,
    ROUND(AVG(satisfied_customer)::numeric, 2) AS satisfaction_rate
FROM customer_data
GROUP BY value_tier;

-- 5. States with the highest average value score
SELECT
    location,
    COUNT(*) AS total_customers,
    ROUND(AVG(customer_value_score)::numeric, 2) AS avg_value_score,
    ROUND(AVG(promo_dependency)::numeric, 2) AS promo_dependency
FROM customer_data
GROUP BY location
HAVING COUNT(*) > 20
ORDER BY avg_value_score DESC
LIMIT 10;

-- 6. Previous purchases and value score by category
SELECT
    category,
    ROUND(AVG(previous_purchases)::numeric, 2) AS avg_previous_purchases,
    ROUND(AVG(customer_value_score)::numeric, 2) AS avg_value
FROM customer_data
GROUP BY category
ORDER BY avg_previous_purchases DESC;
