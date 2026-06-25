This project focuses on preparing and organizing raw Mutual Fund datasets for analysis by performing data cleaning, validation, and database design using SQL.

The raw datasets (Fund Master, NAV History, Investor Transactions, Scheme Performance, and AUM data) are cleaned using Python (Pandas) to ensure accuracy, consistency, and reliability. Key cleaning steps include handling missing values, correcting data types, removing duplicates, standardizing categorical values, and validating financial fields such as NAV, returns, and transaction amounts.

After cleaning the data, a star schema database is designed using SQLite. The schema includes dimension tables like fund details and date information, and fact tables such as NAV history, transactions, performance metrics, and AUM. This structure helps in efficient storage and fast analytical querying.

The cleaned datasets are then loaded into the SQLite database using SQLAlchemy. Finally, SQL queries are written to generate business insights such as fund performance trends, SIP growth, AUM comparison, and transaction analysis.

This project demonstrates end-to-end data engineering skills including data preprocessing, database design, and analytical querying for financial datasets.
