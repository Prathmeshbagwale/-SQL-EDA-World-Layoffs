-- Exploratory Data Analysis Project

USE world_layoffs;
SELECT *  # observe all data carefully
FROM layoffs_staging2;

-- let's explore

SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM layoffs_staging2;# here we got max total_laid_off and max percentage_laid_off, i.e 12k 100%

SELECT *
FROM layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;# here we got companys which shut down there operations and how much they are funded

SELECT company, SUM(total_laid_off) # here we got company wise layoffs data,amazon has Max no.s
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC; # 2 stands for SUM(total_laid_off) rather than using name, sequence no. is used

SELECT MIN(`date`), MAX(`date`)# here we got time period, its 3 years
FROM layoffs_staging2;

SELECT industry, SUM(total_laid_off)# here we got industry wise layoffs data,consumer industry is highly affected
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC;

SELECT country, SUM(total_laid_off)# here we got country wise layoffs data, US layoffs are Max
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC;

SELECT *
FROM layoffs_staging2;

SELECT `date`, SUM(total_laid_off)# here we got date wise layoffs data
FROM layoffs_staging2
GROUP BY `date`
ORDER BY 2 DESC;

SELECT `date`, SUM(total_laid_off)# here we got date wise data, starting from recent
FROM layoffs_staging2
GROUP BY `date`
ORDER BY 1 DESC;

SELECT YEAR(`date`), SUM(total_laid_off)# here we got year wise data, starting from recent date
FROM layoffs_staging2 #Max layoffs happens in 2023
GROUP BY YEAR(`date`)
ORDER BY 1 DESC;

SELECT stage, SUM(total_laid_off)# here we got company stage
FROM layoffs_staging2
GROUP BY stage
ORDER BY 1 DESC;

SELECT stage, SUM(total_laid_off)# here we got max people laid_off from post-ipo companies
FROM layoffs_staging2
GROUP BY stage
ORDER BY 2 DESC;

SELECT location, MAX(total_laid_off)# here we got location wise layoffs, SF Bay Area has Max
FROM layoffs_staging2
GROUP BY location
ORDER BY 2 DESC;
 

SELECT company, SUM(percentage_laid_off)# service industry is most affected
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;

-- rolling total of layoffs

SELECT SUBSTRING(`date`, 1, 7) AS `MONTH` , SUM(total_laid_off)
FROM layoffs_staging2
WHERE SUBSTRING(`date`, 1, 7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC
;

WITH Rolling_Total AS
(
SELECT SUBSTRING(`date`,1,7) AS `MONTH` , SUM(total_laid_off) AS total_off
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC
)
SELECT `MONTH`, total_off,# we got monthwise rolling total, 2021 has Min layoffs compared to other years
SUM(total_off) OVER(ORDER BY `MONTH`) AS rolling_Total
FROM Rolling_Total;

-- Ranking Yr wise

SELECT company, YEAR(`date`), sum(total_laid_off)
FROM layoffs_staging2
GROUP BY company,  YEAR(`date`)
ORDER BY 3 dESC;

WITH Company_year (company, years, total_laid_off) AS
(
SELECT company, YEAR(`date`), sum(total_laid_off)
FROM layoffs_staging2
GROUP BY company,  YEAR(`date`)
), Company_Year_Rank AS
(SELECT *,
DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC) AS Ranking
FROM Company_Year
WHERE years IS NOT NULL
)
SELECT *
FROM Company_Year_Rank # here we got yr wise top 5 ranking of compaines which has Max layoffs
WHERE Ranking <= 5
;


