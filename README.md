# 🛒 Northwind Database – SQL Analysis & Business Insights

## 📌 Project Overview

This project analyzes the **Northwind Database** using SQL and Python Pandas to answer important business questions related to product sales, customer revenue, sales trends, product category performance, and customer purchasing behavior.

The analysis combines **SQL querying** with **Pandas-based exploratory data analysis and visualization** to identify meaningful business insights that can support data-driven decision-making.

---

## 🎯 Objective

The main objective of this project is to explore the Northwind relational database and use SQL and Pandas to answer real-world business questions.

The analysis focuses on:

- Identifying the top-performing products by revenue
- Finding the highest-value customers
- Analyzing monthly sales trends
- Identifying the best-performing product categories
- Understanding customer purchase frequency
- Extracting actionable business insights from the analysis

---

## 🗃️ Database Overview

The Northwind database is a relational database representing the operations of a trading company. It contains information about customers, orders, products, product categories, suppliers, employees, shipping, and other business operations.

The main tables used in this analysis are:

- **Customers** – Contains customer information and details.
- **Orders** – Contains order-level information, including customer IDs and order dates.
- **Order Details** – Contains individual products included in each order, including quantity, unit price, and discount.
- **Products** – Contains information about products sold by the company.
- **Categories** – Contains product category information.

### Database Statistics

The database used in this analysis contains:

| Table | Number of Records |
|---|---:|
| Customers | 93 |
| Orders | 16,282 |
| Order Details | 609,283 |
| Products | 77 |
| Categories | 8 |
| Suppliers | 29 |
| Employees | 9 |
| Shippers | 3 |

### Main Table Relationships

The primary relationships used for this analysis are:

```text
Customers
    │
    │ CustomerID
    ▼
Orders
    │
    │ OrderID
    ▼
Order Details
    │
    │ ProductID
    ▼
Products
    │
    │ CategoryID
    ▼
Categories
