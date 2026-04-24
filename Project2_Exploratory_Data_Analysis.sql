-- ============================================================
-- PROJECT 2: Exploratory Data Analysis — World Layoffs Dataset
-- Tool: MySQL 8.0
-- Dataset: layoffs_staging2 (cleaned in Project 1)
-- Author: Prathmesh Murlidhar Bagwale
-- GitHub: https://github.com/Prathmeshbagwale
-- ============================================================

USE world_layoffs;

SELECT *  -- observe all data carefully before starting analysis
FROM layoffs_staging2;


-- ============================================================
-- SECTION 1: BASIC EXPLORATION — SCALE OF LAYOFFS
-- ============================================================

-- Max total laid off in a single event & max percentage laid off
SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM layoffs_staging2;
-- Result: Max single event = 12,000 | Max percentage = 100% (complete shutdown)

-- Companies that shut down completely (100% laid off), sorted by funding
-- Higher funding = more surprising shutdown
SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;


-- ============================================================
-- SECTION 2: AGGREGATION ANALYSIS
-- ============================================================

-- 2.1 Company-wise total layoffs (Amazon has the most)
SELECT company, SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;
-- Note: ORDER BY 2 references SUM(total_laid_off) by column position

-- 2.2 Date range of the dataset
SELECT MIN(`date`) AS earliest_date, MAX(`date`) AS latest_date
FROM layoffs_staging2;
-- Result: Dataset spans approximately 3 years (2020–2023)

-- 2.3 Industry-wise total layoffs (Consumer industry most affected)
SELECT industry, SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC;

-- 2.4 Country-wise total layoffs (USA has the highest)
SELECT country, SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC;

-- 2.5 Year-wise total layoffs (2023 had the most layoffs overall)
SELECT YEAR(`date`) AS year, SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY 1 DESC;

-- 2.6 Company stage-wise layoffs (Post-IPO companies laid off the most)
SELECT stage, SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY stage
ORDER BY 2 DESC;

-- 2.7 Location-wise max single layoff event (SF Bay Area leads)
SELECT location, MAX(total_laid_off) AS max_single_layoff
FROM layoffs_staging2
GROUP BY location
ORDER BY 2 DESC;

-- 2.8 Company-wise average percentage laid off
-- Note: SUM of percentages is not meaningful; AVG shows avg workforce reduction rate
SELECT company, ROUND(AVG(percentage_laid_off), 2) AS avg_percentage_laid_off
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;


-- ============================================================
-- SECTION 3: TIME SERIES ANALYSIS
-- ============================================================

-- 3.1 Month-wise layoffs
-- SUBSTRING(date, 1, 7) extracts 'YYYY-MM' format
-- Alternative cleaner approach: DATE_FORMAT(`date`, '%Y-%m')
SELECT SUBSTRING(`date`, 1, 7) AS `month`, SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
WHERE SUBSTRING(`date`, 1, 7) IS NOT NULL
GROUP BY `month`
ORDER BY 1 ASC;

-- 3.2 Rolling Monthly Total of Layoffs (Cumulative)
-- Shows how total layoffs accumulated over time
-- 2021 had the minimum layoffs compared to other years
WITH Rolling_Total AS
(
    SELECT 
        SUBSTRING(`date`, 1, 7) AS `month`,
        SUM(total_laid_off) AS monthly_total
    FROM layoffs_staging2
    WHERE SUBSTRING(`date`, 1, 7) IS NOT NULL
    GROUP BY `month`
    ORDER BY 1 ASC
)
SELECT 
    `month`,
    monthly_total,
    SUM(monthly_total) OVER(ORDER BY `month`) AS rolling_total
FROM Rolling_Total;


-- ============================================================
-- SECTION 4: ADVANCED RANKING ANALYSIS
-- ============================================================

-- 4.1 Year-wise Top 5 Companies with Most Layoffs
-- Uses two chained CTEs + DENSE_RANK() window function
-- DENSE_RANK() used instead of RANK() to avoid gaps in ranking

WITH Company_Year AS
(
    SELECT 
        company, 
        YEAR(`date`) AS years, 
        SUM(total_laid_off) AS total_laid_off
    FROM layoffs_staging2
    GROUP BY company, YEAR(`date`)
),
Company_Year_Rank AS
(
    SELECT *,
        DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC) AS ranking
    FROM Company_Year
    WHERE years IS NOT NULL
)
SELECT *
FROM Company_Year_Rank
WHERE ranking <= 5;
-- Result: Shows top 5 companies with highest layoffs for each year
-- Helps identify which companies dominated layoff news year by year


-- ============================================================
-- KEY FINDINGS SUMMARY
-- ============================================================
-- 1. Maximum single-event layoff: 12,000 employees
-- 2. Several well-funded companies shut down completely (100% laid off)
-- 3. Amazon had the highest cumulative layoffs across the dataset
-- 4. Consumer industry was the most affected sector overall
-- 5. United States had significantly more layoffs than any other country
-- 6. Post-IPO stage companies laid off the most employees in total
-- 7. SF Bay Area recorded the highest single-location layoff event
-- 8. 2023 saw the most layoffs across all years in the dataset
-- 9. 2021 had the minimum layoffs — lowest point in the rolling total
-- 10. Rolling total analysis shows layoff acceleration post-2022
-- ============================================================