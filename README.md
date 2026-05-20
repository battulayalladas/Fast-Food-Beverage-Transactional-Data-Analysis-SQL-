# Fast-Food-Beverage-Transactional-Data-Analysis-SQL-
Fast Food &amp; Beverage

## 📌 Project Overview
This repository contains a production-ready SQL analytics script designed to query and uncover strategic business insights from a fast-food sales dataset. By engineering aggregate calculations and window functions in SQL Server Management Studio (SSMS), this project tracks primary operational performance indicators, identifies high-value geographical hubs, and monitors sales trends over time.

---

## 📊 Key Performance Indicators (KPIs) Formulated
The analysis begins by establishing baseline business health metrics using global aggregation:
* **Total Revenue:** Evaluates absolute gross profit generated across all store networks.
* **Total Orders:** Tracks the exact velocity of transactions hitting the system database.
* **Average Order Value (AOV):** Calculates the average amount of money spent per individual receipt to map consumer behavior.

---

## 🔍 Database Query Architecture & Insights

The analytical script is divided into core operational questions:

### 1. Top-Selling Products & Category Performance
* **The SQL Logic:** Groups rows by `Product` and `Category`, applying a `SUM(Revenue)` aggregation sorted in descending order to identify top revenue streams.
* **Strategic Value:** Isolates high-margin main courses from lower-tier side snacks to help management understand what item combinations drive the overall business forward.

### 2. Geographical Footprint (Sales by City)
* **The SQL Logic:** Aggregates transaction volumes across key cities (`Mumbai`, `Delhi`, `Pune`, `Bangalore`, `Hyderabad`).
* **Strategic Value:** Uncovers exactly which geographic regions serve as critical market anchors, allowing for optimized supply-chain logistics and targeted local marketing spend.

### 3. Payment Mode Adaptability
* **The SQL Logic:** Utilizes a `COUNT(*)` function grouped by `Payment_Mode` to calculate transaction frequencies across **UPI**, **Cash**, and **Card**.
* **Strategic Value:** Tracks the velocity of digital adoption (like UPI) versus physical cash management requirements to adjust cashier terminal setups.

### 4. Time-Series Dynamics (Monthly Sales Trend)
* **The SQL Logic:** Leverages the `MONTH(Order_Date)` date-extraction module to calculate month-over-month revenue velocity.
* **Strategic Value:** Highlights seasonal variance, quiet periods, or growth spikes to aid in accurate workforce scheduling and inventory stock planning.

### 5. Quality Assurance (Average Rating per Product)
* **The SQL Logic:** Employs the `AVG(Rating)` function per menu item to benchmark quality perception and customer satisfaction.





