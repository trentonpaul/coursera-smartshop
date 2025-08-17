# SmartShop Database

This repository contains the relational schema for **SmartShop**, a retail inventory and sales tracking system. It includes normalized tables for products, categories, suppliers, stores, sales, deliveries, and inventory, with performance-tuned indexes for scalable analytics and reporting.

---

## 🛠️ Setup Instructions

Use the provided docker-compose to spin up the database and automatically set up or complete the following steps:

### 1. Database Creation

Create a new MySQL database:

```sql
CREATE DATABASE smartshop;
USE smartshop;
```

### 2. Schema Initialization

Run the SQL script provided in schema.sql to create all tables and indexes:

```bash
mysql -u your_user -p smartshop < schema.sql
```
> Note: MySQL 8.0+ is recommended for full support of CHECK constraints and window functions.

### 3. Seed Data

Populate the tables with sample data:
```bash
mysql -u your_user -p smartshop < seed_data.sql
```

## 📦 Schema Overview

The SmartShop schema is designed to support multi-store inventory management, supplier tracking, and sales analytics. Below is a summary of each table and its role:

| Table         | Description                                                                 |
|---------------|------------------------------------------------------------------------------|
| `categories`  | Defines product categories (e.g., Electronics, Books, Clothing).             |
| `suppliers`   | Stores supplier details including contact info and delivery relationships.  |
| `products`    | Catalog of items sold, linked to categories and suppliers.                  |
| `stores`      | Represents physical store locations for inventory and sales tracking.       |
| `inventory`   | Tracks stock levels of each product at each store.                          |
| `sales`       | Records product sales by store and date, used for trend analysis.           |
| `deliveries`  | Logs supplier deliveries to stores, including expected and actual dates.    |

## 🚀 Performance Optimizations

- Composite indexes on sales and deliveries for fast joins and aggregations
- Conditional indexing to detect delayed deliveries efficiently
- Covering indexes to support frequent ORDER BY and GROUP BY queries
- UNIQUE constraints to enforce inventory integrity across stores