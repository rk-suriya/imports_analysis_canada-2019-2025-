-- Creating Year and Quarter
ALTER TABLE imports_raw
ADD COLUMN year INT,
ADD COLUMN quarter TINYINT;

-- Updateing the Date format for year and quarter
UPDATE imports_raw
SET 
  year = CAST(SUBSTRING(REF_DATE, 1, 4) AS UNSIGNED),
  quarter = CASE SUBSTRING(REF_DATE, 6, 2)
              WHEN '01' THEN 1
              WHEN '04' THEN 2
              WHEN '07' THEN 3
              WHEN '10' THEN 4
              ELSE NULL
            END;

-- Deleting unwanted columns
ALTER TABLE imports_raw
DROP COLUMN DGUID,
DROP COLUMN UOM,
DROP COLUMN UOM_ID,
DROP COLUMN SCALAR_FACTOR,
DROP COLUMN SCALAR_ID,
DROP COLUMN VECTOR,
DROP COLUMN COORDINATE,
DROP COLUMN STATUS,
DROP COLUMN SYMBOL,
DROP COLUMN `TERMINATED`,
DROP COLUMN DECIMALS;

-- Creating a final cleaned table for the analysis

CREATE TABLE imports_analysis AS
SELECT
  REF_DATE,
  year,
  quarter,
  GEO                         AS country,
  Prices                      AS price_type,
  `Seasonal adjustment`       AS seasonal_adjustment,
  Trade,
  Estimates                   AS product_category,
  VALUE                       AS value_millions
FROM imports_raw;
ALTER TABLE imports_analysis
RENAME COLUMN REF_DATE TO date;

