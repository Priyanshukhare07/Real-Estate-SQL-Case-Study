# 🏠 Real Estate Sales and Customer Management

A SQL-based case study using MySQL to manage real estate properties, customers, agents and sales transactions.

## 📌 Case Study and Business Requirements

A real estate company deals with apartments, villas, commercial properties and plots across multiple cities. The management needs a centralized database to maintain property listings, customer and agent details, and sales transactions. The system should also help the business track property availability, selling prices and payment status.

## 📌 Project Overview

- This project uses MySQL to organize real estate business information in a relational database.
- It manages property, customer, agent and sales records through four related tables.
- Primary Keys, Foreign Keys and constraints are used to maintain structured and consistent records.

## 🎯 Project Objectives

- Create a relational database with four related tables.
- Store property, customer, agent and sales information.
- Establish relationships using Primary Keys and Foreign Keys.
- Insert, update and delete records using SQL commands.
- Maintain property availability and sales payment information.

## 🛠️ Skills & Tools Used

- SQL (MySQL 8.0+)
- DDL and DML Commands
- Database Design
- Primary Keys and Foreign Keys
- Constraints: NOT NULL, UNIQUE and DEFAULT
- ALTER TABLE

## 📂 Dataset Information

- **Database Name:** `real_estate_sales`
- **Tables:** `agents`, `customers`, `properties`, `sales`
- **Records:** 4 agents, 6 customers, 10 properties and 4 sales transactions.
- **Cities:** Pune, Nagpur and Mumbai.
- **Property Types:** Apartment, Villa, Commercial and Plot.
- **Sales Payment Status:** Paid and Pending.
- **Relationships:** Sales records reference properties, customers and agents through Foreign Keys.
- **Note:** The project uses illustrative sample records for practice and learning.

## 🔍 Project Workflow

### 1️⃣ Database Design

- Planned four tables: `agents`, `customers`, `properties` and `sales`.
- Defined Primary Keys to uniquely identify records.
- Connected sales records to properties, customers and agents using Foreign Keys.

### 2️⃣ Database and Table Creation

- Created the `real_estate_sales` database using `CREATE DATABASE`.
- Created four tables using `CREATE TABLE`.
- Applied `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `UNIQUE` and `DEFAULT` constraints.
- Used `ALTER TABLE` to add the `parking_spaces` column to the properties table.
- Included a commented `DROP TABLE` example; it is not executed and does not delete a working table.

### 3️⃣ Data Insertion and Manipulation

- Inserted sample records into all four tables using `INSERT`.
- Updated the listing price of property ID 103.
- Updated the city of customer ID 2.
- Demonstrated `DELETE` using customer ID 999, which does not exist in the sample records, so no existing customer record is removed.

### 4️⃣ Data Management

- Stored property details such as type, city, locality, area, bedrooms and listing price.
- Maintained property status as Available or Sold.
- Recorded sales dates, sale prices and payment statuses.

## 📊 Key Project Details

1. The database contains 4 agents and 6 customers.
2. A total of 10 properties are recorded across Pune, Nagpur and Mumbai.
3. The sample data contains 4 properties marked as Sold and 6 marked as Available.
4. The sales table contains 4 transactions: 3 with Paid status and 1 with Pending status.

## 📂 Project Structure

```text
Real-Estate-SQL-Case-Study/
├── Case Study.SQL 
├── Case_Study_Documentation.pdf
└── README.md
```

## ▶️ How to Run the Project

1. Open MySQL Workbench or another MySQL 8.0+ client.
2. Run `01_ddl.sql` to create the database and tables.
3. Run `02_dml.sql` to insert and modify the sample records.
4. Select the `real_estate_sales` database to view the created tables and records.

## 📚 Learning Outcomes

Through this case study, I gained practical experience in:

- Designing relational database structures.
- Creating tables using SQL DDL commands.
- Managing records using SQL DML commands.
- Implementing Primary Keys, Foreign Keys and constraints.
- Understanding relationships between business entities.
- Maintaining structured business records using MySQL.

## 🔮 Future Scope

The case study can be extended with additional functionality, such as:

- Property sales and revenue analysis using aggregate functions.
- Customer and agent performance reports.
- SQL queries using JOINs, GROUP BY, HAVING and subqueries.
- Property availability and sales dashboards.
- More detailed rental and property maintenance management.

## ✅ Conclusion

This project demonstrates how MySQL can be used to organize real estate business information in a relational database. By creating related tables and performing DDL and DML operations, the case study provides practical experience in database design, data management and maintaining relationships between properties, customers, agents and sales transactions.

## 👨‍💻 Author

**Priyanshu Khare**
