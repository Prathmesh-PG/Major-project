# Python Data Cleaning, Feature Engineering & Exploratory Data Analysis

## 1. Overview

This stage focuses on preparing the Black Friday dataset for deeper analysis using Python. Data extracted from the MySQL database was processed using Pandas to assess data quality, perform transformations, generate customer-level features, calculate descriptive statistics and explore purchasing patterns.

The objective was to understand customer behaviour, product-category performance and geographic sales patterns through structured analysis and visualisations.

## 2. Data Quality Assessment

A data quality assessment was performed on the extracted customer, product and transaction datasets.

Activities included:

- Reviewing dataset dimensions and column information.
- Assessing missing values across relevant columns.
- Checking duplicate records.
- Examining data types and data distributions.
- Reviewing categorical variables and their distributions.
- Assessing purchase-value validity.
- Documenting data quality observations and treatment decisions.

## 3. Data Cleaning & Feature Engineering

Data preparation and feature engineering were performed to support customer-level analysis.

Key activities included:

- Handling missing values in relevant analytical fields.
- Creating customer-level spending and purchasing metrics.
- Aggregating transaction data at the customer level.
- Calculating total customer spending.
- Calculating customer purchase counts.
- Calculating average purchase value per customer.
- Calculating product-category breadth for each customer.
- Converting customer city-tenure values into a numeric format.
- Creating a City Loyalty Index.
- Creating a High-Value Customer classification.

### Engineered Customer Features

| Feature | Description |
|---|---|
| Total_Spend | Total purchase value per customer |
| Purchase_Count | Number of transactions per customer |
| Average_Purchase | Average transaction value per customer |
| Category_Breadth | Number of distinct primary product categories purchased |
| Stay_Years_Numeric | Numeric representation of city tenure |
| City_Loyalty_Index | Derived customer city-tenure metric |
| High_Value_Customer | Customer classification based on spending |

## 4. Descriptive Statistics

Descriptive statistical analysis was performed to understand the distribution and characteristics of purchase and customer-level metrics.

Activities included:

- Calculating mean, median and standard deviation.
- Calculating minimum and maximum values.
- Calculating quartiles and interquartile ranges.
- Analysing purchase-value distributions.
- Analysing customer spending and purchase frequency.
- Examining product-category distributions.
- Summarising demographic and geographic distributions.
- Investigating potential outliers in relevant numerical features.

## 5. Exploratory Data Analysis (EDA)

Exploratory analysis was conducted to identify patterns and relationships across customers, products and geographic segments.

### Customer Analysis
- Analysed customer distributions across demographic groups.
- Examined spending and purchase frequency patterns.
- Investigated high-value customer characteristics.
- Compared customer purchasing behaviour across segments.

### Product Analysis
- Examined product-category distributions.
- Analysed sales and transaction contributions across product categories.
- Investigated category participation and customer category breadth.

### Geographic Analysis
- Compared purchasing patterns across City Categories A, B and C.
- Examined geographic differences in customer spending and purchasing activity.

### Visualisation
- Developed analytical charts to communicate distributions, comparisons and observed patterns.
- Used visualisations to support exploratory findings and identify areas for further investigation.

## 6. Tools & Technologies

- **Python:** Data processing and analytical workflow.
- **Pandas:** Data manipulation, cleaning and aggregation.
- **NumPy:** Numerical operations.
- **Matplotlib:** Data visualisation.
- **Seaborn:** Statistical visualisation.
- **Jupyter Notebook:** Development and documentation of analytical workflows.

## 7. Project Files

The folder contains separate notebooks and their HTML exports:

| Notebook | Purpose |
|---|---|
| `Data_Quality_Assessment.ipynb` | Data quality assessment and validation |
| `Feature_Engineering.ipynb` | Customer-level feature creation and transformations |
| `Descriptive_Statistics.ipynb` | Statistical summaries and distribution analysis |
| `EDA_and_Visualization.ipynb` | Customer, product and geographic exploratory analysis |

HTML exports are provided alongside the notebooks for convenient viewing without requiring a Jupyter environment.

## 8. Outcome

The Python analysis stage transformed the extracted SQL datasets into analytical DataFrames, developed customer-level features and generated descriptive and exploratory insights.

The resulting analytical outputs provided the foundation for the subsequent statistical hypothesis testing and Power BI dashboard development stages.
