# shopsmart-ecommerce-sales-analysis
End-to-end e-commerce sales analysis of 5,000 orders using Python, SQL Server and Power BI: revenue trends, cancellations, returns and the effect of late delivery on reviews.

# ShopSmart India: E-commerce Sales, Customer & Delivery Analysis

An end-to-end data analysis project using **Python, SQL Server and Power BI** to find out what drives sales, where orders are lost, and how delivery speed affects customer reviews.

![Dashboard](dashboard_screenshot.png)

---

## 1. Project Overview

ShopSmart India is a (fictional) online store that sells in 6 product categories across 10 Indian states. Management knows orders are growing, but cannot clearly say:

- Which months, categories and states earn the most
- How many orders are lost to cancellations and returns
- Whether late deliveries upset customers

This project cleans the order data, answers 7 business questions, and presents the results in an interactive Power BI dashboard.

> **Note:** The dataset is **synthetic** (created for learning). It is designed to look like real e-commerce data, including messy values that need cleaning.

---

## 2. Tools Used

| Tool | Used for |
|---|---|
| **Python** (Pandas, NumPy, Matplotlib) in Google Colab | Data cleaning, new columns, KPIs, charts |
| **SQL Server** (SSMS) | Queries to answer the business questions |
| **Power BI Desktop** | Interactive dashboard |
| **GitHub** | Sharing the project |

---

## 3. Dataset

- **File:** `ecommerce_sales_data.csv` (one file)
- **Size:** 5,040 rows and 18 columns before cleaning, 5,000 rows after cleaning
- **Period:** January 2024 to December 2025
- **Currency:** Indian Rupees (INR)

| Column group | Columns |
|---|---|
| Order | `order_id`, `order_date`, `order_status` |
| Customer | `customer_id`, `customer_gender`, `customer_age`, `customer_state` |
| Product | `product_category`, `product_name`, `unit_price`, `quantity` |
| Money | `discount_pct`, `shipping_fee`, `payment_method`, `order_value` |
| Delivery and feedback | `promised_delivery_days`, `delivery_date`, `review_score` |

---

## 4. Data Cleaning

| Problem found | What I did |
|---|---|
| 40 duplicate rows | Removed using `order_id`, leaving 5,000 unique orders |
| Category names in mixed case and with extra spaces | Standardised to 6 clean categories |
| Missing `customer_age` | Filled with the median |
| Missing `payment_method` | Labelled as "Unknown" |
| Dates stored as text | Converted to date type |
| Blank `review_score` (about 1,547 rows) | **Left blank**, because a blank means no review was given |
| Blank `delivery_date` (231 rows) | **Left blank**, because these are cancelled orders |

**New columns created:** `order_year`, `order_month`, `actual_delivery_days`, `delay_days`, `is_late`, `gross_value`, `discount_amount`, `age_group`.

---

## 5. KPI Definitions

| KPI | Rule |
|---|---|
| Total Revenue | Sum of `order_value` for **Delivered** orders only |
| Total Orders | Count of all orders (Delivered, Returned, Cancelled) |
| Average Order Value (AOV) | Total Revenue divided by number of Delivered orders |
| Cancellation Rate | Cancelled orders divided by total orders |
| Return Rate | Returned orders divided by total orders |
| Late order | Delivered after the promised number of days |

### Headline numbers

| KPI | Value |
|---|---|
| Total Revenue | ₹11,747,031.05 |
| Total Orders | 5,000 |
| Delivered Orders | 4,508 |
| AOV | ₹2,605.82 |
| Cancellation Rate | 4.62% |
| Return Rate | 5.22% |

These numbers are the same in Python, SQL Server and Power BI.

---

## 6. Business Questions

1. How much did we earn, and how many orders did we get?
2. Which months have the highest sales?
3. Which product category earns the most?
4. Which state earns the most?
5. What are the top 5 products?
6. How many orders are cancelled or returned?
7. Do late deliveries get lower reviews?

---

## 7. Key Findings

**1. Sales peak every October and the business is growing.**
October 2025 was the best month at ₹8.31 lakh, while February 2024 was the lowest at ₹3.20 lakh, so the best month earns about 2.6 times the worst. The three months from October to December bring in 33.9% of all revenue. Yearly revenue grew from ₹55.23 lakh in 2024 to ₹62.24 lakh in 2025, which is 12.7% growth.
*Recommendation:* Plan stock, discounts and delivery staff before October, and use offers to lift the slow months from February to June.

**2. Three categories bring in 78% of revenue.**
Electronics earns the most at ₹38.28 lakh (32.6%). Home & Kitchen (23.4%) and Fashion (22.0%) follow. Books & Stationery earns the least at ₹3.24 lakh (2.8%).
*Recommendation:* Focus inventory and marketing on the top three categories, and review whether Books & Stationery needs a different approach.

**3. Two states bring in over a third of revenue.**
Maharashtra earns the most at ₹23.86 lakh (20.3%), followed by Karnataka (15.4%). Together they make up 35.7% of revenue. Kerala earns the least at ₹6.58 lakh (5.6%).
*Recommendation:* Put more marketing budget into the top states, and test offers in weaker states like Kerala and West Bengal.

**4. Late deliveries get lower reviews.**
Late orders average **3.53** stars, while on-time orders average **4.30**, a gap of 0.77 points (about 18%). About 1 in 4 delivered orders (1,137 of 4,508, or 25.2%) arrived late.
*Recommendation:* Improve delivery speed in the regions with the most late orders, since late delivery clearly hurts customer satisfaction.

**5. About 1 in 10 orders does not end in a sale.**
231 orders were cancelled (4.62%) and 261 were returned (5.22%). In total, 492 orders (9.84%) did not complete successfully.
*Recommendation:* Find out which categories and states have the most returns and cancellations, and fix the main causes first.

---

## 8. Dashboard

The Power BI dashboard (`ShopSmart_Sales_Dashboard.pbix`) has one page with:

- **4 KPI cards:** Total Revenue, Total Orders, AOV, Cancellation Rate
- **Charts:** Revenue by Month, Revenue by Category, Revenue by State, Top 5 Products, Orders by Status, and Average Review for Late vs On-time deliveries
- **Filters:** Year, Category, State, plus a "Clear all slicers" button

---

## 9. Repository Structure

```
ShopSmart_Project/
│
├── ecommerce_sales_data.csv          # Raw dataset
├── ecommerce_clean.csv               # Cleaned dataset
├── ShopSmart_Analysis.ipynb          # Python notebook (cleaning, KPIs, charts)
├── Analysis_project_queries.sql      # SQL Server queries
├── ShopSmart_Sales_Dashboard.pbix    # Power BI dashboard
├── dashboard_screenshot.png          # Dashboard image
└── README.md
```

---

## 10. How to Run

1. Open `ShopSmart_Analysis.ipynb` in Google Colab, upload `ecommerce_sales_data.csv`, and run all cells.
2. Create a database named `ShopSmart` in SQL Server, import `ecommerce_clean.csv` as the table `ecommerce_clean`, and run `Analysis_project_queries.sql`.
3. Open `ShopSmart_Sales_Dashboard.pbix` in Power BI Desktop. If the data does not load, change the data source to your own SQL Server name.

---

## 11. Skills Demonstrated

- **Python:** data cleaning, handling missing values and duplicates, feature creation, grouping and charts
- **SQL:** `GROUP BY`, `CASE WHEN`, `ORDER BY`, `TOP`, `IS NULL`, and choosing the right data types
- **Power BI:** measures, cards, charts, slicers and dashboard layout
- **Analysis:** checking that results match across three tools, and turning numbers into recommendations

---

## 12. AI Assistance

- *The synthetic dataset and the BRD were created with Claude (AI). The analysis, SQL queries, dashboard and findings are my own work, cross-checked across Python, SQL Server and Power BI.*

---

## 13. Author

**Hrutik Hiwase**
Aspiring Data Analyst | [https://www.linkedin.com/in/hrutik-hiwase-28a491258/]| hrutikhiwase@gmail.com
