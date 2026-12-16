# ShopLens – Online Shopping Database Management System

## Project Description

ShopLens is an SQL-based online shopping database management project developed using **SQLite and DB Browser for SQLite**.

The project demonstrates how an e-commerce platform manages customers, products, orders, and order items. It uses relational database concepts to organise shopping data efficiently and perform sales and revenue analysis.

This project was developed as part of a two-week SQL learning assignment.

## Technologies Used

- SQLite
- DB Browser for SQLite
- SQL

## Database Structure

The project consists of four main tables:

### 1. Customers

Stores customer information.

- `customer_id` (Primary Key)
- `name`
- `email`
- `city`
- `phone`

### 2. Products

Stores product information.

- `product_id` (Primary Key)
- `product_name`
- `category`
- `price`
- `stock`

### 3. Orders

Stores order-related information.

- `order_id` (Primary Key)
- `customer_id` (Foreign Key)
- `order_date`
- `status`

### 4. Order_Items

Stores individual products included in each order.

- `order_id` (Foreign Key)
- `product_id` (Foreign Key)
- `quantity`
- `unit_price`

## Key Features

- Customer information management
- Product and category management
- Order tracking
- Multiple products within a single order
- One-to-many relationships
- Foreign key constraints
- Data validation using NOT NULL and CHECK constraints
- Category-wise revenue analysis
- Monthly revenue analysis
- Customer spending analysis
- Identification of products that have never been ordered

## SQL Concepts Implemented

- CREATE TABLE
- INSERT INTO
- PRIMARY KEY and FOREIGN KEY
- NOT NULL and CHECK constraints
- INNER JOIN
- LEFT JOIN
- GROUP BY
- HAVING
- ORDER BY
- SUM()
- COUNT()
- AVG()
- Aggregate functions
- Database Normalisation

## Practical Queries

The project includes SQL queries to:

1. Create an `order_items` table and establish relationships.
2. Apply and test database constraints.
3. Insert multiple products into individual orders.
4. Join customers, orders, order_items and products.
5. Calculate total revenue by product category.
6. Calculate monthly revenue using GROUP BY.
7. Identify high-spending customers using HAVING.
8. Find products that have never been ordered using LEFT JOIN.

## Database Relationships

- One customer can place multiple orders.
- One order can contain multiple order items.
- One product can appear in multiple order items.

## Project Files

| File | Description |
|---|---|
| `schema.sql` | Database table creation scripts |
| `seed.sql` | Sample database records |
| `queries.sql` | SQL practice and analysis queries |
| `shoplens.db` | SQLite database file |
| `README.md` | Project documentation |
| `screenshots/` | Screenshots of SQL outputs |

## How to Run the Project

1. Download or clone this repository.
2. Install DB Browser for SQLite.
3. Open the `shoplens.db` database file.
4. Navigate to the Execute SQL tab.
5. Open and execute the SQL queries from `queries.sql`.
6. View the results in the Execute SQL results section.

## Learning Outcomes

Through this project, I learned how to:

- Design and manage relational databases.
- Implement primary keys and foreign keys.
- Understand one-to-many relationships.
- Apply database normalisation.
- Use SQL JOIN operations.
- Perform data aggregation using GROUP BY and HAVING.
- Analyse sales and customer spending data.

## Author

**Samriddhi Kundu**

B.Tech – Computer Science and Engineering

## Project Name

**ShopLens – Online Shopping Database Management System**