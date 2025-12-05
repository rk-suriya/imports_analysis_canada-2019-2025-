-- 1) Quarterly Import Trend of Canada (Overall)

SELECT 
    year,
    quarter,
    SUM(value_millions) AS total_imports_millions
FROM imports_analysis
GROUP BY year, quarter
ORDER BY year, quarter;

-- 2) Year-over-Year (YoY) Import trend (Overall)

SELECT
    year,
    SUM(value_millions) AS total_imports_millions,
    SUM(value_millions)
        - LAG(SUM(value_millions)) OVER (ORDER BY year) AS yoy_change_millions,
    ROUND(
        (SUM(value_millions)
            - LAG(SUM(value_millions)) OVER (ORDER BY year))
        / LAG(SUM(value_millions)) OVER (ORDER BY year) * 100,
        2
    ) AS yoy_change_percent
FROM imports_analysis
GROUP BY year
ORDER BY year;

-- 3) Top Imported Product Category 

SELECT 
    product_category,
    SUM(value_millions) AS total_imports_millions
FROM imports_analysis
GROUP BY product_category
ORDER BY total_imports_millions DESC;

-- 4) Most Volatile Categories

SELECT
    product_category,
    ROUND(STDDEV_SAMP(value_millions), 2) AS volatility_absolute,
    ROUND(AVG(value_millions), 2) AS avg_import_value,
    ROUND((STDDEV_SAMP(value_millions) / AVG(value_millions)) * 100, 2) AS volatility_percent
FROM imports_analysis
GROUP BY product_category
ORDER BY volatility_percent DESC;

-- 5) Import Value by Year & Quarter (Category Breakdown)

SELECT
    year,
    quarter,
    product_category,
    SUM(value_millions) AS import_value_millions
FROM imports_analysis
GROUP BY year, quarter, product_category
ORDER BY year, quarter, import_value_millions DESC;

-- 6) Analyzing the growth pattern (Quarter by Quarter change)

Select
year,
quarter,
sum(value_millions) as Total_import_value,
sum(value_millions) - lag(sum(value_millions)) over (order by year, quarter) as QoQ_change_millions,
round(
	(
	sum(value_millions) 
		- lag(sum(value_millions)) over (order by year, quarter)) 
        / lag(sum(value_millions)) over (order by year, quarter) * 100, 2) as QoQ_change_percent
        
from imports_analysis
group by year, quarter
order by year, quarter;

-- 7) Category Contribution (%)

SELECT
    product_category,
    SUM(value_millions) AS total_imports_millions,
    ROUND(
        SUM(value_millions) / 
        (SELECT SUM(value_millions) FROM imports_analysis) * 100,
        2
    ) AS contribution_percent
FROM imports_analysis
GROUP BY product_category
ORDER BY total_imports_millions DESC;

-- 8) Highest & Lowest Quarter 

-- SELECT 
--     year, quarter, SUM(value_millions) AS total_imports_millions
-- FROM
--     imports_analysis
-- GROUP BY year , quarter
-- ORDER BY total_imports_millions ASC
-- LIMIT 1;

-- SELECT 
--     year, quarter, SUM(value_millions) AS total_imports_millions
-- FROM
--     imports_analysis
-- GROUP BY year , quarter
-- ORDER BY total_imports_millions DESC
-- LIMIT 1;

WITH quarter_totals AS (
    SELECT
        year,
        quarter,
        SUM(value_millions) AS total_imports_millions,
        
        -- Rank smallest to largest
        ROW_NUMBER() OVER (ORDER BY SUM(value_millions)) AS rn_low,
        
        -- Rank largest to smallest
        ROW_NUMBER() OVER (ORDER BY SUM(value_millions) DESC) AS rn_high
    FROM imports_analysis
    GROUP BY year, quarter
)

SELECT
    year,
    quarter,
    total_imports_millions,
    CASE 
        WHEN rn_low = 1 THEN 'Lowest Quarter'
        WHEN rn_high = 1 THEN 'Highest Quarter'
    END AS quarter_type
FROM quarter_totals
WHERE rn_low = 1 OR rn_high = 1;

-- 9) Post- Covid Analysis

-- Base comparison
SELECT
    year,
    SUM(value_millions) AS total_imports_millions
FROM imports_analysis
WHERE year BETWEEN 2019 AND 2025
GROUP BY year
ORDER BY year;

-- Pre covid vs Covid impact

SELECT
    2019 AS pre_covid_year,
    (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2019) AS pre_covid_imports,

    2020 AS covid_year,
    (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2020) AS covid_imports,

    -- Change amount
    (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2020)
    -
    (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2019)
    AS change_millions,

    -- Change %
    ROUND(
        (
            (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2020)
            -
            (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2019)
        )
        /
        (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2019) * 100
    , 2) AS change_percent;
    
    -- Covid Recovery
    SELECT
    2020 AS covid_year,
    (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2020) AS covid_imports,

    2021 AS recovery_year,
    (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2021) AS recovery_imports,

    -- Change amount
    (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2021)
    -
    (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2020)
    AS change_millions,

    -- Change %
    ROUND(
        (
            (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2021)
            -
            (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2020)
        )
        /
        (SELECT SUM(value_millions) FROM imports_analysis WHERE year = 2020) * 100
    , 2) AS change_percent;
    
    -- Post Covid (2021 - 2023)
    
   SELECT
    year,
    SUM(value_millions) AS total_imports_millions,
    SUM(value_millions) 
        - LAG(SUM(value_millions)) OVER (ORDER BY year) AS change_millions,
    ROUND(
        (
            SUM(value_millions)
            - LAG(SUM(value_millions)) OVER (ORDER BY year)
        ) 
        / LAG(SUM(value_millions)) OVER (ORDER BY year) * 100,
        2
    ) AS change_percent
FROM imports_analysis
WHERE year BETWEEN 2020 AND 2023
GROUP BY year
ORDER BY year;