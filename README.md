# Consumer360 – Retail Analytics (Customer Segmentation & CLV Engine)

## Overview

Consumer360 is an end-to-end retail analytics project designed to identify **high-value customers (Whales)** and **churn risks** using data-driven techniques.
The solution integrates **SQL, Python, and Power BI** to build a scalable analytics pipeline for customer segmentation, retention analysis, and revenue optimization.

---

## Business Problem

A national retail chain is experiencing customer churn and lacks visibility into:

* Who are the most valuable customers?
* Which customers are at risk of churn?
* How customer behavior evolves over time?

This project addresses these challenges using **RFM segmentation, CLV modeling, cohort analysis, and market basket analysis**.

---

## Tech Stack

* **SQL (MySQL)** – Data extraction, cleaning, and modeling
* **Python** – Data processing & analytics

  * pandas, numpy
  * lifetimes (CLV modeling)
  * mlxtend (Market Basket Analysis)
* **Power BI** – Dashboarding & visualization
* **Excel** – Initial data cleaning

---

## Project Architecture

```
Raw Data → SQL (Star Schema + Views) → Python (RFM, CLV, MBA) → Power BI Dashboard 
```

---

## 📂 Project Structure

```
Consumer360-Retail-Analytics/
│
├── data/
│   ├── raw/
│   ├── processed/
│       ├── rfm_final.csv
│       ├── segment_summary.csv
│       ├── customer_clv.csv
│       ├── cohort_retention.csv
│       ├── association_rules.csv
│
├── sql/
│   └── queries.sql
│
├── python/
│   ├── python_automation.py
│   ├── RFM_notebook.ipynb
│   └── Marketbasket.ipynb
│
├── powerbi/
│   └── Consumer360_Project.pbix
│
├── images/
│   └── dashboard.png
│
└── README.md
```

---

##  Key Features

### 1. RFM Segmentation

* Calculated **Recency, Frequency, Monetary (RFM)** scores
* Segmented customers into:

  * Champions
  * Loyal Customers
  * At Risk
  * Lost Customers
* Enabled targeted marketing strategies

---

### 2. Customer Lifetime Value (CLV)

* Implemented **BG/NBD and Gamma-Gamma models** using Lifetimes library
* Estimated future revenue contribution of each customer
* Identified high-value customers for retention

---

### 3. Cohort Analysis

* Tracked customer retention over time
* Identified trends in customer engagement
* Evaluated performance of different acquisition cohorts

---

### 4. Market Basket Analysis

* Applied **Apriori algorithm** to discover product associations
* Generated association rules based on:

  * Support
  * Confidence
  * Lift
* Enabled cross-sell and bundling strategies

---

### 5. Power BI Dashboard

* Executive overview with KPIs:

  * Total Revenue
  * Total Customers
  * Avg Revenue
* Visuals:

  * Sales trends over time
  * Revenue by region
  * Top 10 products
  * RFM segmentation
  * Cohort retention matrix
* Implemented **Row-Level Security (RLS)** for region-based access

---

## Key Outcomes

* Identified high-value customers contributing the majority of revenue
* Detected churn-risk segments using behavioral patterns
* Uncovered product combinations for cross-selling
* Enabled data-driven decision-making through interactive dashboards

---

## Business Impact

* Improved customer retention strategy
* Enhanced marketing targeting
* Increased revenue optimization opportunities

---

## How to Run

### 1. SQL

* Execute `queries.sql` to create views and prepare data

### 2. Python

```bash
pip install -r requirements.txt
python python_automation.py
```

### 3. Power BI

* Open `Consumer360_Project.pbix`
* Load processed datasets

---

## Dashboard Preview

<img width="1907" height="916" alt="image" src="https://github.com/user-attachments/assets/9d4afa06-4cf5-4f27-8871-37450001b553" />

<img width="1586" height="755" alt="image" src="https://github.com/user-attachments/assets/2112255c-e459-4ca4-88c8-83790dae668f" />

---

## Future Improvements

* Automate pipeline using Airflow / Scheduler
* Deploy dashboard to Power BI Service
* Integrate real-time data pipeline

---

## Author

Sandra Achu Jacob

---
