# Demand-and-Availability-Analysis-MySQL-Power-BI

### Dashboard Link: https://app.powerbi.com/view?r=eyJrIjoiMjQ4Y2RiMDgtZmNhNC00MzljLWE1ODAtNjM4MTE3ZjY3MmFlIiwidCI6IjBmNjEyZWJkLTJhZWItNGI1MS1iMmU2LThiMzUxODQyZjI0MiJ9

## Project Overview

This project focuses on analyzing product demand, inventory availability, supply shortages, and profitability using MySQL and Microsoft Power BI.

The objective is to evaluate the relationship between product demand and availability across different dates and products. The project also focuses on understanding the financial impact of inventory shortages through profit and loss analysis.

MySQL was used for database exploration, data preparation, product ID standardization, and combining inventory datasets with product details. Power BI was used to develop an interactive report containing KPI cards for demand, availability, supply shortages, profit, and loss.

The project is designed to support business optimization by providing insights into inventory management, demand fulfillment, and financial performance.

## Dataset Description

The project uses three datasets:

### 1. Production Environment Inventory Dataset

This dataset contains 1,043 records and 4 columns.

| Column | Description |
|---|---|
| Order Date (DD/MM/YYYY) | Date of the inventory record |
| Product ID | Unique identifier of the product |
| Availability | Available inventory quantity |
| Demand | Required product quantity |

### 2. Test Environment Inventory Dataset

This dataset contains 99 records and 4 columns.

| Column | Description |
|---|---|
| Order Date (DD/MM/YYYY) | Date of the inventory record |
| Product ID | Unique identifier of the product |
| Availability | Available inventory quantity |
| Demand | Required product quantity |

### 3. Products Dataset

This dataset contains 20 products and 3 columns.

| Column | Description |
|---|---|
| Product ID | Unique product identifier |
| Product Name | Name of the product |
| Unit Price ($) | Price of one unit of the product |

## Tools & Technologies Used

- **MySQL:** Database creation, data exploration, data manipulation, and table joining.
- **Microsoft Power BI Desktop:** KPI visualization and report development.
- **DAX:** Calculation of demand, availability, supply shortage, profit, and loss measures.
- **CSV:** Source dataset format.

## Problem Statement

Inventory management plays an important role in business operations. Insufficient inventory can lead to supply shortages and potential loss of revenue, while effective inventory planning helps maintain the balance between demand and availability.

This project aims to analyze:

1. Average demand per day.
2. Average inventory availability per day.
3. Total supply shortage.
4. Total profit.
5. Total loss.
6. Average daily loss.

The Power BI report provides a KPI-based overview of inventory performance and financial outcomes, helping users understand demand fulfillment and the impact of supply shortages.

## Steps Followed

### Step 1: Database Selection

The MySQL database `prod_envv` was selected for the project.

```sql
USE prod_envv;
```

### Step 2: Data Exploration

The production inventory dataset was inspected using:

```sql
SELECT *
FROM prod_envv.`prod+env+inventory+dataset`;
```

This helped review the inventory records, product IDs, availability, demand, and order dates.

### Step 3: Checking Missing Order Dates

The order date column was checked for missing or empty values.

```sql
SELECT DISTINCT `Order Date (DD/MM/YYYY)`
FROM prod_envv.`prod+env+inventory+dataset`
WHERE `Order Date (DD/MM/YYYY)` IS NULL
   OR `Order Date (DD/MM/YYYY)` = '';
```

### Step 4: Identifying Distinct Product IDs

The distinct product IDs in the production inventory dataset were identified.

```sql
SELECT DISTINCT `Product ID`
FROM prod_envv.`prod+env+inventory+dataset`
ORDER BY `Product ID` ASC;
```

During data exploration, it was identified that the inventory dataset contained 22 distinct product IDs, whereas the Products dataset contained only 20 product IDs.

### Step 5: Standardizing Product IDs

Product IDs 21 and 22 were mapped to existing product IDs 7 and 11 respectively.

```sql
UPDATE prod_envv.`prod+env+inventory+dataset`
SET `Product ID` = 7
WHERE `Product ID` = 21;

UPDATE prod_envv.`prod+env+inventory+dataset`
SET `Product ID` = 11
WHERE `Product ID` = 22;
```

This standardization was performed to align the inventory dataset with the Products dataset.

### Step 6: Verifying Product IDs

The distinct product IDs were checked again after the updates.

```sql
SELECT DISTINCT `Product ID`
FROM prod_envv.`prod+env+inventory+dataset`
ORDER BY `Product ID` ASC;
```

### Step 7: Exploring Availability and Demand

The distinct values of availability and demand were inspected.

```sql
SELECT DISTINCT `Availability`
FROM prod_envv.`prod+env+inventory+dataset`
ORDER BY `Availability` ASC;

SELECT DISTINCT `Demand`
FROM prod_envv.`prod+env+inventory+dataset`
ORDER BY `Demand` ASC;
```

This helped understand the range of inventory availability and demand values.

### Step 8: Creating the Combined Table

A new table named `Combined_Table` was created by joining the production inventory dataset with the Products dataset.

A LEFT JOIN was used based on Product ID.

```sql
CREATE TABLE Combined_Table AS
SELECT
    a.`Order Date (DD/MM/YYYY)` AS `Order_Date_DD_MM_YYYY`,
    a.`Product ID` AS `product_id`,
    a.`Availability`,
    a.`Demand`,
    b.`Product Name` AS `product_name`,
    b.`Unit Price ($)` AS `unit_price`
FROM prod_envv.`prod+env+inventory+dataset` AS a
LEFT JOIN prod_envv.`products` AS b
ON a.`Product ID` = b.`Product ID`;
```

The resulting table contains the order date, product ID, availability, demand, product name, and unit price.

### Step 9: Verifying the Combined Table

The combined dataset was inspected.

```sql
SELECT *
FROM prod_envv.`Combined_Table`;
```

### Step 10: Power BI Dashboard Development

The combined inventory data was used to create a Power BI report consisting of two KPI pages.

The report was designed using a dark background, purple-themed visual elements, and KPI card visuals.

## DAX Measures & KPI Analysis

The report contains six KPI cards distributed across two pages.

### Page 1: Demand & Availability Analysis

This page focuses on inventory demand, availability, and supply shortages.

#### 1. Average Demand per Day

**Visual Type:** KPI Card

**Measure Name:** Average Demand per Day

**Purpose:**

This KPI represents the average quantity of products demanded per day.

**Business Objective:**

- Understand daily demand patterns.
- Support inventory planning.
- Identify the average quantity of products required to meet customer demand.

**DAX Formula:**

```dax
Average Demand per Day = DIVIDE([Total Demand], [Total No.of days])
```

#### 2. Average Availability per Day

**Visual Type:** KPI Card

**Measure Name:** Average Availability per Day

**Purpose:**

This KPI represents the average quantity of products available per day.

**Business Objective:**

- Evaluate daily inventory availability.
- Understand whether inventory levels are sufficient.
- Compare average availability against average demand.

**DAX Formula:**

```dax
Avereage Availabity per Day = DIVIDE([Total Availability], [Total No.of days])
```

#### 3. Total Supply Shortage

**Visual Type:** KPI Card

**Measure Name:** Total Supply Shortage

**Purpose:**

This KPI represents the total supply shortage identified in the inventory analysis.

**Business Objective:**

- Identify the extent of inventory shortages.
- Understand the gap between product demand and availability.
- Support inventory replenishment decisions.

**DAX Formula:**

```dax
Total Supply Shotage = [Total Demand] - [Total Availability]
```

### Page 2: Profit & Loss Analysis

This page focuses on the financial performance associated with inventory demand and availability.

#### 4. Total Profit

**Visual Type:** KPI Card

**Measure Name:** Total Profit

**Purpose:**

This KPI represents the total profit calculated in the inventory analysis.

**Business Objective:**

- Evaluate overall profitability.
- Understand the financial performance of the inventory.
- Support business performance monitoring.

**DAX Formula:**

```dax
Total Profit = SUMX(FILTER('SQL- Demand/Availability Table', 'SQL- Demand/Availability Table'[Profit/Loss]>0), 'SQL- Demand/Availability Table'[Profit/Loss] * 'SQL- Demand/Availability Table'[Unit_Price])
```

#### 5. Total Loss

**Visual Type:** KPI Card

**Measure Name:** Total Loss

**Purpose:**

This KPI represents the total loss calculated in the inventory analysis.

**Business Objective:**

- Evaluate financial losses.
- Understand the impact of inventory-related issues.
- Support loss reduction strategies.

**DAX Formula:**

```dax
Total Loss = SUMX(FILTER('SQL- Demand/Availability Table', 'SQL- Demand/Availability Table'[Profit/Loss]<0), 'SQL- Demand/Availability Table'[Profit/Loss]*'SQL- Demand/Availability Table'[Unit_Price]) * -1
```

#### 6. Average Daily Loss

**Visual Type:** KPI Card

**Measure Name:** Average Daily Loss

**Purpose:**

This KPI represents the average loss calculated per day.

**Business Objective:**

- Monitor daily financial losses.
- Understand the average daily impact of inventory shortages.
- Support operational improvements and loss prevention.

**DAX Formula:**

```dax
Avg Daily Loss = DIVIDE([Total Loss], [Total No.of days]) 
```

## Dashboard Pages

### Page 1: Demand & Availability KPIs

The first page contains the following KPI cards:

- Average Demand per Day.
- Average Availability per Day.
- Total Supply Shortage.

The page provides a consolidated overview of inventory demand, availability, and shortage performance.

### Page 2: Profit & Loss KPIs

The second page contains the following KPI cards:

- Total Profit.
- Total Loss.
- Average Daily Loss.

The page provides a consolidated overview of financial performance and losses.

## Dashboard Screenshots

### Demand & Availability Dashboard

<img width="650" height="368" alt="image" src="https://github.com/user-attachments/assets/6f4d5efe-74df-4153-9fd1-ff3f2c33c376" />

### Profit & Loss Dashboard

<img width="643" height="358" alt="image" src="https://github.com/user-attachments/assets/ec37a560-6ebb-4e85-871c-6f68c805b66f" />

## Business Insights

The dashboard is designed to provide insights into the following areas:

### 1. Demand Analysis

The Average Demand per Day KPI helps evaluate the average product requirement and supports demand planning.

### 2. Inventory Availability

The Average Availability per Day KPI helps monitor inventory levels and assess the availability of products.

### 3. Supply Shortage Analysis

The Total Supply Shortage KPI helps identify inventory gaps and supports replenishment planning.

### 4. Profitability Analysis

The Total Profit KPI provides an overview of the financial performance calculated within the report.

### 5. Loss Analysis

The Total Loss and Average Daily Loss KPIs help monitor financial losses and identify areas for operational improvement.

*Note: Exact numerical findings and DAX-based business interpretations should be added after confirming the original measures and their outputs.*

## Conclusion

This project demonstrates the use of MySQL and Power BI for demand, availability, and inventory financial analysis.

MySQL was used for data exploration, product ID standardization, and joining inventory records with product information. Power BI was used to create a two-page KPI dashboard focusing on demand, availability, supply shortage, profit, and loss.

The project helped strengthen practical skills in SQL querying, data preparation, database joins, DAX measures, and Power BI KPI dashboard development.

---

**Author:** Preetham Chinthakindi

**Tools:** MySQL | Power BI | DAX | SQL
