# customer-personality-sql-analysis
# Customer Personality Analysis (SQL Project)

## Project Overview
This project explores customer demographics, purchasing behavior, product category spending, sales channel preferences, and marketing campaign responses using **MySQL**. The goal is to uncover high-value customer segments and actionable insights to improve targeted marketing and customer retention.

---

## Dataset Summary
- **Source:** Customer Personality Analysis Dataset (`marketing_campaign.csv` / Kaggle)
- **Size:** ~2,240 customer records across 29 attributes
- **Key Features Analyzed:**
  - **Demographics:** `ID`, `Year_Birth`, `Education`, `Marital_Status`, `Income`, `Kidhome`, `Teenhome`
  - **Product Spending (2-Year Window):** `MntWines`, `MntFruits`, `MntMeatProducts`, `MntFishProducts`, `MntSweetProducts`, `MntGoldProds`
  - **Purchase Channels:** `NumWebPurchases`, `NumCatalogPurchases`, `NumStorePurchases`, `NumDealsPurchases`, `NumWebVisitsMonth`
  - **Campaign Engagement:** `AcceptedCmp1`–`AcceptedCmp5`, `Response` (latest campaign), `Complain`

---

## Tools & SQL Concepts Used
- **Environment:** MySQL 8.0 (MySQL Workbench & MySQL Command Line Client)
- **SQL Techniques:**
  - **Database & Table Setup:** `CREATE DATABASE`, `USE`, `SHOW TABLES`, `DESCRIBE`
  - **Data Exploration & Filtering:** `SELECT`, `WHERE`, `IS NULL` / `IS NOT NULL`, `DISTINCT`, `BETWEEN`
  - **Aggregations & Grouping:** `COUNT()`, `SUM()`, `AVG()`, `MIN()`, `MAX()`, `GROUP BY`, `HAVING`, `ORDER BY`
  - **Segmentation & Conditional Logic:** `CASE WHEN` statements to group customers by age/generation, income brackets, and total spend tiers
  - **Calculated Fields:** Combining product spend columns (`Total_Spend`) and channel order counts (`Total_Purchases`)

---

## Key Business Questions Answered
1. **Customer Profile & Demographics:** What is the distribution of customers across education levels, marital status, household size (`Kidhome` + `Teenhome`), and income tiers?
2. **Product Category Performance:** Which product categories (such as Wine and Meat products) generate the highest total and average revenue?
3. **High-Value Customer Segmentation:** How does spending differ between high-income vs. mid/low-income customers, and households with vs. without children?
4. **Channel Preference Analysis:** Which sales channels (`Store`, `Web`, `Catalog`, `Deals`) drive the most orders across different customer segments?
5. **Marketing Campaign Effectiveness:** What is the overall campaign acceptance rate (`Response`), and which customer segments respond best to promotions?

---

## Key Insights & Business Recommendations
- **Focus Retention on Top Revenue Categories:** Wines and Meat products account for the largest share of customer spend—bundling or offering loyalty rewards around these anchor categories can increase repeat order value.
- **Tailor Offers by Household & Income Segment:** Customers without children or in higher income brackets show noticeably higher average spend, making them strong candidates for premium catalog and wine promotions.
- **Optimize Channel Strategy:** In-store and web purchases drive the majority of volume; pairing targeted web offers for high-frequency website visitors (`NumWebVisitsMonth`) can improve online conversion.
- **Target High-Response Segments:** Prioritizing segments with higher historical campaign acceptance (`AcceptedCmp1`–`AcceptedCmp5`) improves marketing ROI compared to broad, untargeted discounts.

---


## Repository Files
- `customer_personality_analysis.sql` — Complete, commented SQL queries organized by business question.
- `README.md` — Project overview, methodology, SQL skills demonstrated, and business takeaways.

- ---

---

## Query Output Previews

### 1. Query Result 1
![Query Result 1](./query_result.png)

### 2. Query Result 2
![Query Result 2](https://github.com/jayashreejaya0104-s/customer-personality-sql-analysis/commit/e8974841439b2236eab453d7ada6d608d91b9be6#diff-be9375be39f1a08022d64991102430a94d955e5c695d915e855cb07bc016d958)
