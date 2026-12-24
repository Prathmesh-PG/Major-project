# Black Friday Sales Analysis

**An end-to-end data analytics project exploring customer purchasing behaviour, product performance and geographic sales patterns to generate evidence-based business insights and strategic recommendations.**

## Project Overview

The Black Friday Sales Analysis project focuses on understanding customer purchasing behaviour and identifying the customer segments, product categories and geographic markets contributing most to sales.

Using a dataset of over 550,000 transaction records, the project follows an end-to-end analytical workflow involving Excel, SQL, Python, statistical analysis and Power BI.

The analysis aims to move beyond overall sales figures to understand customer value, purchasing frequency, product category contribution and geographic differences, ultimately translating analytical findings into actionable business recommendations.

## Business Problem

Retail businesses generate large volumes of transaction data during major shopping events such as Black Friday. However, understanding overall sales alone does not provide sufficient insight into:

- Which customer segments contribute most to sales?
- Which product categories generate the highest transaction and sales contribution?
- How does customer value differ across geographic markets?
- What distinguishes high-value customers from other customers?
- Which observed customer differences are statistically supported?
- How can these findings support future marketing, inventory and customer-retention strategies?

The project addresses these questions through structured data analysis and business interpretation.

## Project Objectives

1. Analyse customer purchasing behaviour across demographic characteristics.
2. Evaluate product category performance and sales concentration.
3. Examine geographic purchasing patterns across City Categories A, B and C.
4. Identify high-value customer characteristics and purchasing patterns.
5. Apply statistical tests to validate selected business hypotheses.
6. Develop an interactive Power BI dashboard to communicate analytical findings.
7. Translate insights into practical business recommendations.

## Dataset Overview

| Dataset Metric | Details |
|---|---:|
| Transaction Records | 550,068 |
| Distinct Customers | 5,891 |
| Distinct Products | 3,631 |
| Original Dataset Columns | 12 |
| Minimum Purchase | ₹12 |
| Maximum Purchase | ₹23,961 |

**Key dataset attributes include:**

- Customer demographics: Age, Gender, Occupation and Marital Status.
- Geographic characteristics: City Category and Stay in Current City Years.
- Product information: Product ID and Product Category fields.
- Transaction information: User ID and Purchase amount.

## Tools & Technologies

| Tool / Technology | Purpose |
|---|---|
| Microsoft Excel | Data validation and quality assessment |
| MySQL | Relational database design, ingestion and validation |
| Python | Data cleaning, feature engineering and exploratory analysis |
| Pandas & NumPy | Data manipulation and numerical analysis |
| Matplotlib & Seaborn | Data visualisation |
| SciPy | Statistical hypothesis testing |
| Jupyter Notebook | Analytical development and documentation |
| Microsoft Power BI | Interactive dashboard development |
| DAX & Power Query | Data modelling, calculations and transformation |

## Analytical Workflow

The project was completed through the following stages:

1. **Business Understanding & Analytical Planning** — Defined the business problem, analytical objectives, KPIs and business hypotheses.
2. **Data Validation — Excel** — Assessed dataset quality, missing values, duplicates, purchase validity and potential outliers.
3. **SQL Database Design & Creation** — Designed and created the relational database structure.
4. **SQL Data Ingestion & Validation** — Loaded transaction data into SQL tables and performed validation checks.
5. **SQL to Python Connection & Validation** — Connected the SQL database to Python and validated data availability and consistency.
6. **Python Cleaning, Transformation & EDA** — Performed data quality assessment, feature engineering, descriptive statistics and exploratory analysis.
7. **Statistical Analysis** — Applied hypothesis tests to evaluate selected differences in customer purchasing behaviour.
8. **Power BI Dashboard Development** — Built an interactive seven-page dashboard to communicate key analytical findings.
9. **Strategic Insights & Recommendations** — Converted the findings into five key insights and five strategic recommendations.
10. **Documentation & Presentation** — Consolidated the project into an executive report and presentation.

## Key Business Insights

### 1. Customer Volume Does Not Equal Customer Value

- City B represents 28.98% of customers but contributes 41.52% of sales.
- City B has a high-value customer rate of 37.55%.
- City C represents 53.28% of customers but contributes 32.65% of sales, with a high-value customer rate of 6.28%.

**Insight:** Geographic strategies should consider customer value and purchasing behaviour rather than customer volume alone.

### 2. Sales Are Concentrated in a Few Product Categories

- Product Categories 1, 5 and 8 account for approximately 72.7% of sales.
- These categories contribute approximately 73.7% of transactions.
- Transaction Count and Total Sales have a correlation of 0.9175.

**Insight:** Maintaining the availability of dominant product categories is important for protecting sales performance.

### 3. High-Value Customers Are Frequency- and Breadth-Driven

- High-value customers average 263.20 purchases compared with 50.88 for other customers.
- Their average category breadth is 14.19 compared with 8.50.
- Average Purchase is relatively similar between the two groups.

**Insight:** Purchase frequency and broader category engagement are important characteristics associated with high-value customer status.

### 4. The 26–35 Age Group Is the Strongest Observed Customer Segment

- Represents approximately 34.85% of customers.
- Has the highest observed average Total Spend of approximately ₹990K.
- Has the highest Purchase Count of approximately 107.
- Has a high-value customer rate of approximately 24.99%.

**Insight:** This segment represents an important audience for future customer targeting and campaign planning.

### 5. Statistical Testing Supports Selected Segmentation Differences

- Gender differences in Average Purchase were statistically significant.
- City Category differences in Purchase Count were statistically significant.
- Age Group differences in Total Spend were statistically significant.
- Female marital-status differences in Purchase Count were not statistically significant.

**Insight:** Customer segmentation should prioritise variables supported by statistical evidence.

## Statistical Analysis Summary

| Hypothesis | Statistical Test | P-value | Result |
|---|---|---:|---|
| Gender and Average Purchase | Welch's t-test | 8.50 × 10⁻⁵⁹ | Significant |
| City Category and Purchase Count | One-way ANOVA | 9.92 × 10⁻²⁰⁹ | Significant |
| Age Group and Total Spend | One-way ANOVA | 2.43 × 10⁻²⁰ | Significant |
| Female Marital Status and Purchase Count | Welch's t-test | 0.3976 | Not significant |

## Power BI Dashboard

The final Power BI report contains seven analytical pages:

1. **Executive Overview** — Overall KPIs and sales distribution.
2. **Customer Behaviour & Segmentation** — Customer demographics, spending and purchase frequency.
3. **Product Category Performance** — Product category sales and transaction comparisons.
4. **Geographic Performance** — City-level customers, transactions and sales.
5. **High Value Customer Analysis** — High-value customer counts, sales contribution, purchase frequency and category breadth.
6. **Statistical Analysis** — Statistical findings and hypothesis-test results.
7. **Interactive Filters** — Centralised slicers and filtering options for exploring the report.

The dashboard includes interactive filtering and synced slicers across analytical pages.

## Strategic Recommendations

Based on the analytical findings, five recommendations were developed:

1. **Develop a differentiated City B vs City C strategy** — Protect high-value customers in City B while improving customer value and engagement in City C.
2. **Protect dominant product categories** — Prioritise inventory availability and demand monitoring for Categories 1, 5 and 8.
3. **Build cross-selling and purchase-frequency strategies** — Encourage repeat purchasing and broader product-category engagement.
4. **Prioritise the 26–35 segment** — Use its observed purchasing profile to guide future campaign and product targeting.
5. **Use evidence-based customer segmentation** — Focus on age, city, purchasing behaviour, customer value and category breadth rather than unsupported demographic assumptions.

## Repository Structure

The repository is organised into eight main folders:

```text
Capstone-Project/
│
├── README.md
│
├── 01_Business_Understanding/
│   └── Business context, objectives, KPIs and hypotheses
│
├── 02_Data_Validation_Excel/
│   └── Original and validated Excel datasets
│
├── 03_SQL_Database/
│   └── SQL scripts, database documentation,
│       ER diagram and SQL-Python connection
│
├── 04_Python_Analysis/
│   └── Data quality assessment, feature engineering,
│       descriptive statistics and EDA
│
├── 05_Statistical_Analysis/
│   └── Statistical tests and hypothesis evaluation
│
├── 06_Power_BI_Dashboard/
│   └── Power BI report and dashboard screenshots
│
├── 07_Strategic_Insights/
│   └── Strategic insights and recommendations
│
└── 08_Executive_Report_and_Presentation/
    └── Executive report and presentation
```

Each folder contains its own README explaining the work and relevant project files.

## How to Navigate This Repository

For a quick understanding of the project, follow this order:

1. Start with this README for the overall project overview.
2. Review the Executive Report for the detailed methodology and findings.
3. View the Executive Presentation for a concise visual summary.
4. Explore the Power BI dashboard for interactive analysis.
5. Review the Python notebooks for data preparation and exploratory analysis.
6. Explore the SQL scripts for database design, ingestion and validation.
7. Review the Excel validation workbooks and supporting documentation.
8. Explore the statistical analysis and strategic recommendations.

## Analytical Limitations

- The dataset is observational; statistical significance and correlation do not establish causation.
- Direct campaign variables are insufficient to establish causal promotional ROI.
- Transaction dates and times are unavailable, so true time-based repeat-purchase behaviour cannot be established.
- Customer spending and purchase-frequency measures are right-skewed, and legitimate high-value observations were retained.
- ANOVA identifies whether at least one group mean differs but does not identify every differing pair without additional pairwise testing.
- Category 19 is an extreme low-value observation and was retained for investigation rather than automatically removed.
- Category breadth is associated with high-value customer status, but causality has not been established.

## Final Conclusion

The Black Friday Sales Analysis moves the business from a volume-only view of sales towards a value-based, evidence-driven strategy.

The strongest opportunities identified through the analysis are:

- Protecting the product categories that already drive revenue.
- Differentiating geographic strategies based on customer value.
- Increasing customer engagement through purchase frequency and broader category participation.
- Using statistically supported customer characteristics for more focused segmentation.

**Final Strategic Direction:**

> Protect what already drives revenue, develop the value of underperforming customer bases, and use validated behavioural evidence to target the next Black Friday more precisely.

---

## Author

**Prathmesh Gaikwad**  
Data Analytics  
**Project:** Black Friday Sales Analysis
