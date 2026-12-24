use black_friday;
show tables;

# SCHEMA VALIDATION
describe customers;
describe products;
describe transactions;

# INGESTION VALIDATION

-- 1. Staging row count
SELECT COUNT(*) AS staging_rows
FROM staging_black_friday;

-- 2. Customers row count
SELECT COUNT(*) AS customer_rows
FROM customers;

-- 3. Products row count
SELECT COUNT(*) AS product_rows
FROM products;

-- 4. Transactions row count
SELECT COUNT(*) AS transaction_rows
FROM transactions;

-- Check duplicate User_IDs in customers
SELECT
    User_ID,
    COUNT(*) AS occurrence_count
FROM customers
GROUP BY User_ID
HAVING COUNT(*) > 1;

-- Check duplicate Product_IDs in products
SELECT
    Product_ID,
    COUNT(*) AS occurrence_count
FROM products
GROUP BY Product_ID
HAVING COUNT(*) > 1;

-- Check duplicate User_ID + Product_ID combinations
SELECT
    User_ID,
    Product_ID,
    COUNT(*) AS occurrence_count
FROM transactions
GROUP BY User_ID, Product_ID
HAVING COUNT(*) > 1;

-- Check NULLs in customer attributes
SELECT
    SUM(User_ID IS NULL) AS null_user_id,
    SUM(Gender IS NULL) AS null_gender,
    SUM(Age IS NULL) AS null_age,
    SUM(Occupation IS NULL) AS null_occupation,
    SUM(City_Category IS NULL) AS null_city_category,
    SUM(Stay_In_Current_City_Years IS NULL) AS null_stay_years,
    SUM(Marital_Status IS NULL) AS null_marital_status
FROM customers;

-- Check NULLs in product attributes
SELECT
    SUM(Product_ID IS NULL) AS null_product_id,
    SUM(Product_Category_1 IS NULL) AS null_category_1,
    SUM(Product_Category_2 IS NULL) AS null_category_2,
    SUM(Product_Category_3 IS NULL) AS null_category_3
FROM products;

SELECT
    SUM(User_ID IS NULL) AS null_user_id,
    SUM(Product_ID IS NULL) AS null_product_id,
    SUM(Purchase IS NULL) AS null_purchase
FROM transactions;

-- Check invalid purchase values
SELECT COUNT(*) AS invalid_purchase_values
FROM transactions
WHERE Purchase < 0;

SELECT
    MIN(Purchase) AS minimum_purchase,
    MAX(Purchase) AS maximum_purchase,
    AVG(Purchase) AS average_purchase
FROM transactions;

-- Compare staging count and Transaction count
SELECT
    (SELECT COUNT(*) FROM staging_black_friday) AS staging_count,
    (SELECT COUNT(*) FROM transactions) AS transaction_count;
    
-- Compare Distinct Customers across Staging Table and Customers
SELECT
    (SELECT COUNT(DISTINCT User_ID)
     FROM staging_black_friday) AS staging_customers,

    (SELECT COUNT(*)
     FROM customers) AS final_customers;
     
-- Compare Distinct Products across Staging Table and Products
SELECT
    (SELECT COUNT(DISTINCT Product_ID)
     FROM staging_black_friday) AS staging_products,

    (SELECT COUNT(*)
     FROM products) AS final_products;
     
-- Check Category Distribution
SELECT
    Product_Category_1,
    COUNT(*) AS transaction_count
FROM staging_black_friday
GROUP BY Product_Category_1
ORDER BY Product_Category_1;     

SELECT
    Product_Category_2,
    COUNT(*) AS transaction_count
FROM staging_black_friday
GROUP BY Product_Category_2
ORDER BY Product_Category_2;

SELECT
    Product_Category_3,
    COUNT(*) AS transaction_count
FROM staging_black_friday
GROUP BY Product_Category_3
ORDER BY Product_Category_3;

-- Final Validation Check 
SELECT
    (SELECT COUNT(*) FROM staging_black_friday) AS staging_rows,
    (SELECT COUNT(*) FROM customers) AS customers,
    (SELECT COUNT(*) FROM products) AS products,
    (SELECT COUNT(*) FROM transactions) AS transactions;