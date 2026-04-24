# 📊 SQL Exploratory Data Analysis — World Layoffs Dataset

## 📌 Project Overview
This project performs a comprehensive **Exploratory Data Analysis (EDA)** using **MySQL** on the World Layoffs dataset (2020–2023). Building on the cleaned dataset from [Project 1 (Data Cleaning)](https://github.com/Prathmeshbagwale/SQL-Data-Cleaning-World-Layoffs), this project uncovers patterns, trends, and insights across companies, industries, countries, and time periods using advanced SQL techniques.

---

## 🗂️ Dataset
- **Source:** [Kaggle — Layoffs 2022](https://www.kaggle.com/datasets/swaptr/layoffs-2022)
- **Base Table:** `layoffs_staging2` (cleaned output from Project 1)
- **Records:** ~2,360 rows | **Period:** March 2020 – March 2023
- **Columns:** Company, Location, Industry, Total Laid Off, Percentage Laid Off, Date, Stage, Country, Funds Raised (Millions)

---

## 🛠️ Tools Used
- MySQL 8.0
- MySQL Workbench

---

## 🔍 Analysis Sections

### Section 1 — Basic Exploration
- Identified the maximum single-event layoff (12,000 employees) and maximum percentage laid off (100%)
- Analysed companies that completely shut down operations, sorted by funding raised — revealing surprising failures of well-funded startups

### Section 2 — Aggregation Analysis
| Analysis | Key Finding |
|---|---|
| Company-wise layoffs | Amazon had the highest cumulative layoffs |
| Industry-wise layoffs | Consumer industry was the most affected sector |
| Country-wise layoffs | United States had significantly more layoffs than any other country |
| Year-wise layoffs | 2023 recorded the most layoffs across all years |
| Stage-wise layoffs | Post-IPO companies laid off the most employees in total |
| Location-wise layoffs | SF Bay Area had the highest single-location layoff event |

### Section 3 — Time Series Analysis
- Extracted month-wise layoff totals using `SUBSTRING(date, 1, 7)` for `YYYY-MM` grouping
- Built a **rolling cumulative total** using `SUM() OVER(ORDER BY month)` window function
- Identified **2021 as the lowest-activity year** and **post-2022 acceleration** in layoff volumes

### Section 4 — Advanced Ranking Analysis
- Used **two chained CTEs** with `DENSE_RANK() OVER(PARTITION BY years ORDER BY total_laid_off DESC)` to identify the **Top 5 companies with the most layoffs for each year**
- `DENSE_RANK()` chosen over `RANK()` to avoid gaps in ranking sequence

---

## 💡 Key SQL Concepts Demonstrated

| Concept | Usage |
|---|---|
| `GROUP BY` + `ORDER BY` | Aggregation across company, industry, country, stage, location |
| `YEAR()`, `MIN()`, `MAX()` | Date extraction and range identification |
| `AVG()` | Average percentage workforce reduction per company |
| `SUBSTRING(date, 1, 7)` | Month-level time series grouping |
| `SUM() OVER(ORDER BY ...)` | Rolling cumulative total (window function) |
| `DENSE_RANK() OVER(PARTITION BY ...)` | Year-wise company ranking |
| Chained CTEs | Multi-step aggregation → ranking pipeline |

---

## 📊 Key Findings

1. Maximum single-event layoff was **12,000 employees**
2. Several **well-funded companies shut down completely** (100% laid off) — funding did not guarantee survival
3. **Amazon** had the highest cumulative layoffs across the entire dataset
4. **Consumer industry** was the most affected sector overall
5. **United States** accounted for significantly more layoffs than any other country
6. **Post-IPO companies** laid off the most employees in total — public companies faced the most pressure
7. **SF Bay Area** recorded the highest single-location layoff event
8. **2023** saw the most layoffs across all years in the dataset
9. **2021** had the minimum layoffs — lowest point in rolling total
10. Rolling total analysis confirms **sharp acceleration in layoffs post-2022**

---

## 🔗 Project Series

| Project | Description | Link |
|---|---|---|
| Project 1 | SQL Data Cleaning | [SQL-Data-Cleaning-World-Layoffs](https://github.com/Prathmeshbagwale/SQL-Data-Cleaning-World-Layoffs) |
| Project 2 | SQL Exploratory Data Analysis | *(this repository)* |

---

## 📁 File Structure

```
SQL-EDA-World-Layoffs/
│
├── README.md
└── Project2_Exploratory_Data_Analysis.sql
```

> **Note:** This project uses `layoffs_staging2` — the cleaned table produced by Project 1. To reproduce this analysis, run the data cleaning script first from the Project 1 repository.

---

## 📚 Acknowledgements
Analysis built while following Alex Freberg's (Alex The Analyst) SQL EDA tutorial on YouTube as part of self-directed learning. Dataset sourced from Kaggle.

---

## 👤 Author
**Prathmesh Murlidhar Bagwale**
Data Analyst | B.Tech Mechanical Engineering — YCCE Nagpur
📧 prathmeshbagwale@gmail.com
🔗 [LinkedIn](https://linkedin.com/in/prathmesh-bagwale) | [GitHub](https://github.com/Prathmeshbagwale)


