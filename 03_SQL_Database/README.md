# SQL Database Design, Ingestion & Integration

## 1. Overview

This stage establishes a relational database structure for the Black Friday Sales Analysis project and creates a connection between the SQL database and Python for further analysis.

MySQL was used to design the database, store the customer, product and transaction data, perform data validation and support the analytical workflow.

## 2. Database Design

A relational database structure was created with the following tables:

- `customers` – Stores customer demographic information.
- `products` – Stores product identifiers and category information.
- `transactions` – Stores individual purchase transaction records.
- `staging_black_friday` – Used as the staging table for initial data ingestion.

The database structure separates customer, product and transaction information to support organised data storage and analysis.

## 3. SQL Implementation

The SQL workflow covered:

- Creation of the Black Friday database.
- Creation of relational tables with appropriate data types.
- Definition of primary keys and foreign-key relationships.
- Design and documentation of the database structure.
- Creation of a staging table for data ingestion.
- Loading the dataset into the SQL environment.
- Transferring records from the staging table into the analytical tables.

## 4. Data Ingestion & Validation

The dataset was ingested into MySQL and validated before being used for further analysis.

Validation activities included:

- Checking record counts after ingestion.
- Comparing staging and final table row counts.
- Checking for missing and duplicate records.
- Validating purchase values.
- Reviewing categorical distributions.
- Performing SQL sanity checks to assess data integrity.

**Successful ingestion:** 550,068 transaction records.

## 5. SQL-to-Python Integration

A connection between MySQL and Python was established using:

- Python
- Pandas
- SQLAlchemy
- PyMySQL
- Jupyter Notebook

The connection enabled SQL tables to be queried and loaded into Pandas DataFrames for further processing and analysis.

The extracted customer, product and transaction datasets were checked for schema and record-count consistency.

## 6. Project Files

| File | Description |
|---|---|
| `Schema_Design_Script.sql` | Database and table creation scripts |
| `Data_Ingestion_Script.sql` | SQL data ingestion workflow |
| `Data_Validation_and_Sanity_Checks.sql` | SQL validation and sanity-check queries |
| `ER_Diagram.png` | Visual representation of the relational database structure |
| `Python_SQL_Connection.ipynb` | Python-to-MySQL connection and data extraction |
| `Python_SQL_Connection.html` | HTML export of the connection notebook |

## 7. Tools & Technologies

- **MySQL:** Relational database creation and management.
- **SQL:** Database design, ingestion and validation.
- **Python:** Database connectivity and data extraction.
- **Pandas:** DataFrame creation and data handling.
- **SQLAlchemy & PyMySQL:** Database connectivity libraries.
- **Jupyter Notebook:** Development and documentation of the connection workflow.

## 8. Outcome

A structured MySQL database was successfully created and populated with the Black Friday dataset. SQL validation checks were performed, and a Python-to-MySQL connection was established to support the subsequent data cleaning, transformation and exploratory analysis stages.
