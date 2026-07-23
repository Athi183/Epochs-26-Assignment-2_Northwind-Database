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

# 🗃️ Database Overview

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
```

These relationships allow sales, customer, product, and category information to be combined for analysis.

---

# 💼 Business Questions

The following five business questions were analyzed using SQL:

### 1. What are the Top 10 Products by Revenue?

Identify the products that generate the highest total revenue.

### 2. Who are the Top 10 Customers by Revenue?

Identify the customers who contribute the highest revenue to the business.

### 3. What are the Monthly Sales Trends?

Analyze how revenue changes over time and identify the months with the highest and lowest sales.

### 4. Which Product Categories Perform the Best?

Compare product categories based on total revenue and quantity sold.

### 5. Which Customers Have the Highest Purchase Frequency?

Identify customers who place orders most frequently and compare their purchase frequency with their total revenue.

---

# 📊 SQL Analysis

## 1. Top 10 Products by Revenue

The analysis calculates total revenue for each product using the following formula:

> **Revenue = Unit Price × Quantity × (1 - Discount)**

The top three products based on revenue were:

| Product                 | Total Quantity Sold | Total Revenue |
| ------------------------ | -------------------: | --------------: |
| Côte de Blaye            |               202,234 |  53,265,895.24 |
| Thüringer Rostbratwurst  |               199,010 |  24,623,469.23 |
| Mishi Kobe Niku          |               200,258 |  19,423,037.50 |

### 🔍 Key Finding

**Côte de Blaye** is the highest-revenue product, generating **53,265,895.24** in revenue, which is significantly higher than the second-highest product, **Thüringer Rostbratwurst**.

### 📄 SQL Output
<img width="593" height="413" alt="{9125F2DC-D00D-488F-86CA-7B6E227CAEA1}" src="https://github.com/user-attachments/assets/de189f47-7fa1-4ac9-830e-c4ba53bc771d" />

---

## 2. Top 10 Customers by Revenue

The analysis identifies customers who generate the highest total revenue.

The top three customers were:

| Customer                   | Country   | Total Revenue |
| --------------------------- | --------- | --------------: |
| B's Beverages               | UK        |   6,154,115.34 |
| Hungry Coyote Import Store  | USA       |   5,698,023.67 |
| Rancho grande                | Argentina |   5,559,110.08 |

### 🔍 Key Finding

**B's Beverages** is the highest-revenue customer among the analyzed customers, generating **6,154,115.34** in total revenue.

### 📄 SQL Output

<img width="609" height="413" alt="{7AF6572C-E4BC-4D77-88F4-8DE083A9E750}" src="https://github.com/user-attachments/assets/a2a8fc87-43b4-4d4a-9e8d-86de1a15363d" />

---

## 3. Monthly Sales Trends

Monthly revenue was analyzed using order dates.

The highest and lowest revenue months identified were:

| Period        | Monthly Revenue |
| -------------- | ----------------: |
| December 2021 |     4,377,795.40 |
| July 2012      |     2,066,219.40 |

### 🔍 Key Finding

**December 2021** recorded the highest monthly revenue at approximately **4,377,795.40**, while **July 2012** recorded the lowest at approximately **2,066,219.40** among the analyzed periods.

The variation in monthly revenue indicates changes in sales performance over time and may help identify seasonal demand patterns.

### 📄 SQL Output and Visualization

<img width="412" height="497" alt="{49E72AD1-BA1C-4039-B0E1-5985A3446AA9}" src="https://github.com/user-attachments/assets/843a9d77-4920-4472-a251-507ce8eef209" />

---

## 4. Best-Performing Product Categories

Product categories were analyzed based on total revenue and total quantity sold.

| Category       | Total Quantity Sold | Total Revenue |
| --------------- | -------------------: | --------------: |
| Beverages      |             2,427,361 |  92,163,184.18 |
| Confections    |             2,628,466 |  66,337,803.07 |
| Meat/Poultry   |             1,207,892 |  64,881,147.97 |
| Dairy Products |             2,020,160 |  58,018,116.79 |
| Condiments     |             2,420,864 |  55,795,126.78 |
| Seafood        |             2,410,782 |  49,921,604.17 |
| Produce        |             1,010,224 |  32,701,119.88 |
| Grains/Cereals |             1,412,853 |  28,568,530.34 |

### 🔍 Key Finding

**Beverages** is the highest-performing product category, generating approximately **92.16 million** in revenue.

In comparison, **Grains/Cereals** generated approximately **28.57 million**, making it the lowest-revenue category among the analyzed categories.

This indicates significant variation in performance across product categories.
<img width="543" height="336" alt="{032E5E78-A4D3-433C-B080-8361EDAF2026}" src="https://github.com/user-attachments/assets/47f226fa-a483-4f5f-8a5d-5c4ef991be29" />


---

## 5. Customer Purchase Frequency

Customer purchase frequency was calculated based on the number of distinct orders placed by each customer.

The top 10 customers by purchase frequency included:

| Customer                           | Country   | Purchase Frequency | Total Revenue |
| ------------------------------------ | --------- | -------------------: | --------------: |
| B's Beverages                        | UK        |                   210 |   6,154,115.34 |
| LILA-Supermercado                    | Venezuela |                   203 |   5,437,438.34 |
| Ricardo Adocicados                   | Brazil    |                   203 |   5,524,517.31 |
| Gourmet Lanchonetes                  | Brazil    |                   202 |   5,552,309.81 |
| Princesa Isabel Vinhos               | Portugal  |                   200 |   5,436,770.55 |
| Hungry Coyote Import Store           | USA       |                   198 |   5,698,023.67 |
| Tortuga Restaurante                  | Mexico    |                   197 |   5,278,083.97 |
| Ana Trujillo Emparedados y helados   | Mexico    |                   195 |   5,534,356.65 |
| Folies gourmandes                    | France    |                   195 |   5,505,502.85 |
| Rancho grande                        | Argentina |                   194 |   5,559,110.08 |

### 🔍 Key Finding

**B's Beverages** has the highest purchase frequency with **210 orders**.

However, purchase frequency does not directly correspond to revenue ranking. This shows that both **customer frequency** and **customer value** should be considered when analyzing customer behavior.
<img width="773" height="449" alt="{FBB1AEBB-C322-4584-A212-478C6D4B2845}" src="https://github.com/user-attachments/assets/86fac1d6-8a97-4a2f-a5b5-5fb85df722a6" />

---

# 📈 Pandas Data Analysis

The SQL query results were imported into Pandas DataFrames for further analysis.

The following exploratory analysis was performed:

* Dataset shape analysis
* Data type inspection
* Missing value analysis
* Summary statistics
* DataFrame inspection using `head()`
* Revenue comparisons
* Purchase frequency comparisons
* Visual analysis using Matplotlib

The five main analysis DataFrames were:

```text
top_products
top_customers
monthly_sales
category_sales
purchase_frequency
```

The complete analysis and visualizations are available in [`analysis.ipynb`](analysis.ipynb).

---

# 💡 Key Business Insights

## 1. Côte de Blaye is a High-Value Product

**Côte de Blaye** generated **53,265,895.24** in revenue, making it the highest-revenue product in the analysis.

Its revenue is substantially higher than the second-ranked product, **Thüringer Rostbratwurst**.

The business should prioritize inventory availability and consider targeted marketing strategies for high-performing products.

---

## 2. High-Value Customers Should Be Prioritized

**B's Beverages** generated the highest customer revenue at **6,154,115.34**, followed by **Hungry Coyote Import Store** and **Rancho grande**.

These high-value customers represent important revenue-generating relationships.

Customer retention strategies, personalized offers, and loyalty programs could help maintain these valuable customer relationships.

---

## 3. Sales Performance Varies Across Months

**December 2021** recorded the highest monthly revenue at approximately **4,377,795.40**, while **July 2012** recorded the lowest at approximately **2,066,219.40**.

This variation suggests that analyzing seasonal sales patterns could help the business improve:

* 📦 Inventory planning
* 📢 Marketing campaigns
* 📈 Sales forecasting

---

## 4. Beverages is the Strongest Product Category

The **Beverages** category generated approximately **92,163,184.18** in revenue, making it the highest-performing category.

In comparison, **Grains/Cereals** generated approximately **28,568,530.34**, indicating a significant difference in category performance.

The business could prioritize high-performing categories while reviewing pricing, product selection, and marketing strategies for lower-performing categories.

---

## 5. Purchase Frequency and Revenue Should Be Analyzed Together

**B's Beverages** placed the highest number of orders with **210 purchases** and also generated the highest revenue among the analyzed customers.

However, the results show that purchase frequency alone does not determine customer value.

Some customers with fewer orders generate higher revenue than customers with more frequent purchases.

Therefore, businesses should consider both **purchase frequency** and **total revenue** when identifying valuable and loyal customers.

---

# 🛠️ Technologies Used

* 🐍 Python
* 🗄️ SQLite
* 💾 SQL
* 🐼 Pandas
* 📊 Matplotlib
* ☁️ Google Colab
* 📓 Jupyter Notebook

---

# 📁 Project Structure

```text
Northwind-SQL-Analysis/
│
├── 📓 analysis.ipynb
├── 📄 queries.sql
└── 📝 README.md
```

## 📓 `analysis.ipynb`

Contains:

* Database connection
* Database exploration
* SQL query execution
* Pandas data analysis
* Exploratory analysis
* Data visualizations
* Business insights

## 📄 `queries.sql`

Contains the five SQL queries used to answer the business questions:

1. Top 10 Products by Revenue
2. Top 10 Customers by Revenue
3. Monthly Sales Trends
4. Best-Performing Product Categories
5. Customer Purchase Frequency

## 📝 `README.md`

Contains:

* Database overview
* Business questions
* SQL analysis
* Analysis results
* Business insights
* Technologies used
* Project structure

---

# 📌 Conclusion

The analysis demonstrates how **SQL and Pandas** can be used together to transform relational business data into meaningful insights.

The results highlight important patterns in:

* 📦 Product performance
* 👥 Customer value
* 📅 Monthly sales
* 🛍️ Product categories
* 🔄 Customer purchasing behavior

These insights can help businesses make better decisions related to:

* 📦 Inventory management
* 🤝 Customer retention
* 🛍️ Product prioritization
* 📈 Sales planning
* 🎯 Marketing strategies

Overall, the project demonstrates a practical workflow of using **SQL for data extraction and business analysis**, followed by **Pandas and visualization for exploratory analysis and insight generation**.
