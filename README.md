# Ecommerce-sql-analytics
SQL based E-Commerce analytics project using MySQL

## Project Overview
This is a pure SQL-based E-Commerce Analytics project that simulates a real-world e-commerce system and focuses on analyzing:
- Customers
- Products
- Orders
- Order Items
- Payments
The goal is to derive meaningful business insights such as revenue trends, top customers, best-selling products, pending payments, and customer behavior. This project demonstrates strong SQL fundamentals without any UI or frontend.

## Objectives
- Design a relational database for an e-commerce system  
- Write real-world SQL queries used in business analysis  
- Practice JOINs, GROUP BY, HAVING, subqueries, and aggregate functions  
- Gain experience translating business questions into SQL queries  

## Database Schema
The project contains the following tables:

### Customers Table
Stores customer information.

| Column Name   | Description                    |
|---------------|--------------------------------|
| customer_id   | Primary key                    |
| name          | Customer name                  |
| email         | Customer email                 |
| city          | Customer city                  |
| created_date  | Account creation date          |

### Products Table
Stores product details.

| Column Name      | Description                   |
|------------------|-------------------------------|
| product_id       | Primary key                   |
| product_name     | Product name                  |
| category         | Product category              |
| price            | Product price                 |
| stock            | Available stock               |

### Orders Table
Stores order information.

| Column Name    | Description                       |
|----------------|-----------------------------------|
| order_id       | Primary key                       |
| customer_id    | Foreign key (Customers)           |
| order_date     | Date of order                     |
| order_status   | Delivered / Cancelled             |

### Order_Items Table
Stores products included in each order.

| Column Name     | Description                    |
|-----------------|--------------------------------|
| order_item_id   | Primary key                    |
| order_id        | Foreign key (Orders)           |
| product_id      | Foreign key (Products)         |
| quantity        | Quantity ordered               |

### Payments Table
Stores payment details.

| Column Name      | Description                  |
|------------------|------------------------------|
| payment_id       | Primary key                  |
| order_id         | Foreign key (Orders)         |
| payment_mode     | UPI / Card / Cash            |
| payment_status   | Failed / Completed           |
| amount           | Payment amount               |

## Key SQL Concepts Used
- JOINs: INNER JOIN, LEFT JOIN  
- Aggregate Functions: SUM, AVG, COUNT  
- GROUP BY & HAVING for grouped analysis  
- NULL handling  
- Date functions for monthly/daily trends  
- Sorting and filtering using ORDER BY and WHERE  

## Key Queries Implemented

### Basic Data Exploration
- View all records from all tables  
- Total number of customers  
- Total number of orders  
- Orders count by status (Delivered, Cancelled, Pending)  
- Number of customers per city (sorted descending)  

### Revenue & Sales Analysis
- Total revenue from completed payments  
- Average Order Value (AOV)  
- Monthly revenue trend from completed payments  
- Revenue per city  
- Day with the highest revenue  
- Revenue per product category  

### Product Analysis
- Top-selling product by quantity  
- Top 5 products by units sold  
- Products never ordered  
- Products with low stock (stock < 30)  
- Total quantity sold per product category  

### Customer Analysis
- Customers who never placed an order  
- Customers with multiple orders  
- Top 3 customers by total revenue  
- Most profitable customers by average order value  

### Order & Payment Insights
- Orders with pending or missing payments  
- Orders without payment records  
- Most frequently used payment mode  
- Percentage of cancelled orders  
These queries demonstrate real-world business analytics and cover SQL concepts commonly expected in interviews.

## Tools Used
- MySQL for database and query execution  
- SQL for analytics  
- GitHub to host the project  

## Key Learnings
- Relational database design and normalization  
- Writing optimized SQL queries for real-world scenarios  
- Translating business problems into SQL analytics  
- Importance of JOINs and data relationships  
- Real-world application of SQL in e-commerce analytics  

## Future Enhancements
- Integrate with Java using JDBC for automation  
- Build a simple UI/dashboard for reporting  
- Add indexes for performance optimization  
- Include larger datasets for advanced analytics  

## Author
Madhulika Bantrothu 
Computer Science Undergraduate
