use black_friday;
# CREATING A STAGING TABLE TO STORE THE INITAL FLAT EXCEL DATASET RECORDS
CREATE TABLE staging_black_friday (
    User_ID INT,
    Product_ID VARCHAR(20),
    Gender VARCHAR(10),
    Age VARCHAR(10),
    Occupation INT,
    City_Category VARCHAR(10),
    Stay_In_Current_City_Years VARCHAR(10),
    Marital_Status INT,
    Product_Category_1 INT,
    Product_Category_2 INT,
    Product_Category_3 INT,
    Purchase INT
);
/* DATA INGESTION CSV -> STAGING TABLE
 EXECUTED IN COMMAND PROMPT
LOAD DATA LOCAL INFILE 'data/Black Friday ingestion.csv'
INTO TABLE staging_black_friday
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS; */

# DATA INGESTION STAGING TABLE -> CUSTOMERS
INSERT INTO customers (
    User_ID,
    Gender,
    Age,
    Occupation,
    City_Category,
    Stay_In_Current_City_Years,
    Marital_Status
)
SELECT DISTINCT
    User_ID,
    Gender,
    Age,
    Occupation,
    City_Category,
    Stay_In_Current_City_Years,
    Marital_Status
FROM staging_black_friday;

# DATA INGESTION STAGING TABLE -> PRODUCTS 
insert into Products(
Product_Id,
Product_Category_1,
Product_Category_2,
Product_Category_3
)
Select Distinct
Product_Id,
Product_Category_1,
Product_Category_2,
Product_Category_3
From staging_black_friday;

# DATA INGESTION STAGING TABLE -> TRANSACTIONS
insert into Transactions(
User_Id,
Product_Id,
Purchase
)
Select distinct
User_Id,
Product_Id,
Purchase
From staging_black_friday;
