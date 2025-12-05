<p align="center">
  <img src="https://placehold.co/1200x300/1a1a1a/f5f5f5?text=Canada+Imports+SQL+Analysis+%7C+2019-2025" width="80%">
</p>

<p align="center">

  <img src="https://img.shields.io/badge/Language-SQL-blue" />
  <img src="https://img.shields.io/badge/Database-MySQL-orange" />
  <img src="https://img.shields.io/badge/Dataset-Statistics%20Canada-red" />
  <img src="https://img.shields.io/badge/Analysis-Data%20Analytics-green" />
  <img src="https://img.shields.io/badge/Years-2019--2025-lightgrey" />

</p>

# 🇨🇦 Canada Imports Analysis (2019–2025) — SQL Portfolio Project

This project analyzes **Canada’s quarterly import trends** from **2019 Q1 to 2025 Q3** using SQL.  
The dataset includes import values by product category following the **North American Product Classification System (NAPCS 2022)**.

The project demonstrates:

- SQL table creation  
- Data cleaning and transformation  
- Exploratory data analysis (EDA)  
- Trend analysis  
- Category-based insights  
- COVID-19 impact assessment  

This repository is structured to reflect a real data analyst workflow.

---

## 📊 Dataset Citation

**Statistics Canada. Table 12-10-0161-01 — Exports and imports of goods and services, quarterly, Canada, North American Product Classification System (NAPCS 2022) (x 1,000,000).**  
DOI: https://doi.org/10.25318/1210016101-eng

---

## 📁 Repository Structure

```
Canada-imports-sql-analysis/
│
├── data/
│   ├── Canada Exports Imports Data.csv         # Raw StatsCan dataset
│   └── Cleaned Data.csv                        # Cleaned dataset from SQL
│
├── sql/
│   ├── Table.sql                               # Table creation + data import
│   ├── Cleaning.sql                             # Data cleaning & preprocessing
│   └── Data Analysis.sql                        # Analysis queries & insights
│
└── README.md                                    # Project documentation
```

---

## 🧹 Data Cleaning Summary

Key steps performed in `Cleaning.sql`:

- Removed non-essential metadata columns  
- Added `year` and `quarter` fields  
- Converted `REF_DATE` into a proper date format  
- Renamed final cleaned fields for clarity  
- Created a filtered table `imports_analysis` containing only *Imports*  
- Converted values into **millions** for readability  

---

## 🔍 Analysis Performed

Detailed analysis is in `Data Analysis.sql`, including:

- Quarterly import trend  
- Year-over-year (YoY) change  
- Top import categories  
- Category contribution (%)  
- Volatility scoring  
- Quarter-by-quarter comparison  
- Pre-COVID vs COVID vs Post-COVID analysis  
- Heatmap preparation for BI tools  

---

# ⭐ Highlighted Insights

These are the key insights emphasized in the analysis:

---

## 1️⃣ Quarterly Import Trend (2019–2025)

Imports show a generally increasing trend from **2019 → 2024**, with fluctuations by quarter.  
A notable decline appears in **2025**, aligning with economic cooling trends.

---

## 2️⃣ COVID-19 Impact (2020)

- Imports dropped sharply in **2020**, demonstrating clear pandemic disruption.  
- The decline is visible across most major product categories.

---

## 3️⃣ Top Imported Product Categories

Across the 7-year period, the largest contributors include:

- **Consumer Goods**  
- **Motor Vehicles & Parts**  
- **Energy Products**  
- **Industrial Machinery & Equipment**  

These categories consistently dominate Canada’s import structure.

---

## 4️⃣ Year-over-Year (YoY) Growth Patterns

- Strong recovery in **2021** with high positive YoY growth  
- Moderate stabilization through **2022–2024**  
- Significant negative YoY change in **2025**, indicating a slowdown

---

## 5️⃣ Post-COVID Analysis (2019–2022)

- **2019:** Baseline pre-pandemic levels  
- **2020:** Major contraction during COVID  
- **2021–2022:** Strong recovery, surpassing pre-COVID values  
- Canada’s import activity fully recovered by **2022**

---

## 🔸 Other Insights (Mentioned)

Although the above are highlighted, the project also examined:

- Quarter-wise breakdown of import values  
- Category contribution percentages  
- Most volatile import categories  
- Seasonal patterns  
- Category-level ranking changes  
- Total annual imports  
- Highest & lowest quarters per year  

These analyses support a deeper understanding of trade patterns.

---

## 🛠 Tech Stack

- **MySQL 8.0**  
- **SQL (DML, DDL, Window Functions, Aggregations)**  
- **CSV & Statistics Canada public datasets**  
- **Power BI (planned for visualization)**  

---

## 📈 Future Work

A full **Power BI Dashboard** will be added as a separate project, including:

- KPI Cards  
- Quarterly trend  
- Donut/category insights  
- Volatility visual  
- Post-COVID comparison  
- Heatmap (Year × Quarter)

---

## 👨‍💻 Author

**Suriyanarayanan Rajakumar**  
Post-Graduate Diploma in Data Analytics  
Durham College, Canada  
