# 🛍️ Retail Sales Analytics Project

This repository contains the SQL database schema, dimensional model, and stored procedures used for a comprehensive retail sales analytics project. [cite_start]The goal of this project is to transform raw transaction data into actionable business intelligence using MySQL and a Star Schema design[cite: 277, 278].

The analysis covers sales performance over time, regional and category trends, customer retention, and payment method distribution.

## 📁 Project Contents

The repository is organized into the following main directories:

| Folder | Content | Description |
| :--- | :--- | :--- |
| `schema/` | `Database and Table.sql` | [cite_start]SQL Data Definition Language (DDL) to create the `retail_sales_analytics` database and its core tables[cite: 5]. |
| | `StarSchema.drawio.png` | [cite_start]Visual diagram of the dimensional model (Star Schema)[cite: 63, 82]. |
| `stored_procedures/` | Four analytics stored procedures (`sp_...`) | [cite_start]SQL routines for generating specific business insights[cite: 3]. |
| `documentation/` | `Retail Sales Analytics.pdf` | The full project report detailing the findings and structure. |

## 📐 Database Structure

[cite_start]The project uses a transactional database structure implemented in MySQL under the schema `retail_sales_analytics`[cite: 5]. [cite_start]It consists of five core tables[cite: 6]:

| Table | Key Fields | Description |
| :--- | :--- | :--- |
| `Customers` | `CustomerID`, `Name`, `Email`, `JoinDate` | [cite_start]Stores basic customer profiles and join date information[cite: 8, 10, 12]. |
| `Products` | `ProductID`, `ProductName`, `Category`, `Price` | [cite_start]Master list of products, categories, and prices[cite: 11, 13, 14]. |
| `Stores` | `StoreID`, `StoreName`, `Region` | [cite_start]Represents each physical or regional store[cite: 16, 17, 15]. |
| `Orders` | `OrderID`, `OrderDate`, `CustomerID`, `StoreID`, `TotalAmount`, `PaymentMethod` | [cite_start]High-level order transactions and payment information[cite: 18, 19, 20]. |
| `OrderItems` | `OrderID`, `ProductID`, `Quantity`, `UnitPrice` | [cite_start]Line-level details for each product in an order[cite: 21, 22]. |

## 🌟 Dimensional Model (Star Schema)

[cite_start]For efficient analytical processing, a Star Schema was designed with **FactSales** as the central fact table and five dimension tables[cite: 64, 65]:

* [cite_start]**FactSales**: Records each order line, including quantity, unit price, and line revenue (`line_amount`)[cite: 65, 101].
* [cite_start]**DimDate**: Provides calendar attributes (`day`, `month`, `year`, `quarter`) for time-series analysis[cite: 66].
* [cite_start]**DimProduct**: Contains product and category attributes[cite: 67].
* [cite_start]**DimStore**: Contains store and region information[cite: 68].
* [cite_start]**DimCustomer**: Includes customer profiles for retention analysis[cite: 69].
* [cite_start]**DimPayment**: Used for payment method classification[cite: 70].

## 🛠️ Stored Procedures

[cite_start]Four MySQL stored procedures enable fast, repeatable insight generation across key business segments[cite: 278].

| Stored Procedure | Input | Output & Purpose |
| :--- | :--- | :--- |
| `sp_sales_summary` | `p_start DATE`, `p_end DATE` | [cite_start]Calculates total and average sales by day, month, and year within the date range[cite: 116, 117, 74]. |
| `sp_sales_trends` | `p_start DATE`, `p_end DATE` | [cite_start]Analyzes sales trends, returning performance by Category, by Region, and a Category x Region matrix[cite: 144, 145, 76]. |
| `sp_customer_retention` | `p_min_orders INT` | [cite_start]Lists customers who placed at least `p_min_orders`, and calculates the percentage of the customer base they represent[cite: 158, 159, 78]. |
| `sp_payment_distribution`| `none` | [cite_start]Identifies the top revenue-generating region and breaks down the distribution of payment methods within that region[cite: 234, 235, 80]. |

## 💡 Key Findings

[cite_start]The procedures generated several key insights for the business[cite: 270]:

* [cite_start]**Sales Performance:** The business showed steady growth, with peak sales observed in the mid-year months (Q3)[cite: 118, 271].
    * [cite_start]*Example:* Average daily sales were approximately $\sim\$80,875$[cite: 119, 136].
* [cite_start]**Regional Strength:** **Saskatchewan** (top region) and **Ontario** dominate revenue, suggesting strong demand in these urban markets[cite: 147, 235, 272].
* [cite_start]**Category Demand:** "**Beauty & Personal Care**" and "**Electronics**" were the top-grossing categories[cite: 146, 150].
* [cite_start]**Payment Preferences:** **Credit Card** payments accounted for the largest share, making up over 45% of transactions in the top region (Saskatchewan)[cite: 236, 249].
* [cite_start]**Customer Retention:** The dataset indicated an extremely high repeat-purchase rate[cite: 163]. [cite_start]Using a minimum of 5 orders, **99.5%** of customers qualified as retained[cite: 162, 233].