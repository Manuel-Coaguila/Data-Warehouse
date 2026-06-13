
--TIPO DE DATOS ==> https://learn.microsoft.com/es-es/sql/t-sql/data-types/int-bigint-smallint-and-tinyint-transact-sql?view=sql-server-ver17

USE DWH;

DROP TABLE IF EXISTS gold.dim_date;

CREATE TABLE gold.dim_date(
date_id INT PRIMARY KEY,
full_date DATE NOT NULL,
year SMALLINT NOT NULL,
month TINYINT NOT NULL,
day TINYINT NOT NULL,
month_name VARCHAR(20) NOT NULL,
day_name VARCHAR(20) NOT NULL,
quarter TINYINT NOT NULL,
quarter_name CHAR(2) NOT NULL,
week_of_year TINYINT NOT NULL,
iso_week TINYINT NOT NULL,
day_of_year SMALLINT NOT NULL,
year_month_id INT NOT NULL,
year_quarter_id INT NOT NULL,
year_week_id INT NOT NULL,
month_year VARCHAR(20) NOT NULL,
is_weekend BIT NOT NULL,
is_month_start BIT NOT NULL,
is_month_end BIT NOT NULL
);

DECLARE @start_date DATE = CAST('2026-06-10' AS DATE);
DECLARE @end_date DATE = CAST(GETDATE() AS DATE);


WHILE @start_date <= @end_date
BEGIN


    INSERT INTO gold.dim_date
    SELECT
        CAST(FORMAT(@start_date,'yyyyMMdd') AS INT),
        CAST(@start_date AS DATE),
        YEAR(@start_date),
        MONTH(@start_date),
        DAY(@start_date),
        DATENAME(MONTH,@start_date),
        DATENAME(DAY,@start_date),
        DATEPART(QUARTER,@start_date),
        CONCAT('Q',DATEPART(QUARTER,@start_date)),
        DATEPART(WEEK,@start_date) AS week_of_year,
        DATEPART(ISO_WEEK,@start_date) AS iso_week,
        DATEPART(DAYOFYEAR,@start_date) AS day_of_year,
        YEAR(@start_date)*100+MONTH(@start_date) AS year_month_id,
        YEAR(@start_date)*100+DATEPART(QUARTER,@start_date) AS year_quarter_id,
        YEAR(@start_date)*100+DATEPART(WEEK,@start_date) AS year_week_id,
        DATENAME(MONTH,@start_date)+' '+CAST(YEAR(@start_date) AS VARCHAR) AS month_year,
        CASE WHEN DATEPART(WEEKDAY,@start_date) IN (1,7) THEN 1 ELSE 0 END AS is_weekend,
        CASE WHEN DAY(@start_date)=1 THEN 1 ELSE 0 END AS is_month_start,
        CASE WHEN @start_date=EOMONTH(@start_date) THEN 1 ELSE 0 END AS is_month_end;


    SET @start_date = DATEADD(DAY,1,@start_date);

END;

--SELECT * FROM gold.dim_date

-- SELECT
-- CAST(FORMAT(@start_date,'yyyyMMdd') AS INT) AS date_id,
-- CAST(@start_date AS DATE) AS full_date,

-- YEAR(@start_date) AS year,
-- MONTH(@start_date) AS month,
-- DAY(@start_date) AS day,

-- DATENAME(MONTH,@start_date) AS month_name,
-- DATENAME(WEEKDAY,@start_date) AS day_name,

-- DATEPART(QUARTER,@start_date) AS quarter,
-- 'Q'+CAST(DATEPART(QUARTER,@start_date) AS VARCHAR) AS quarter_name,

-- DATEPART(WEEK,@start_date) AS week_of_year,
-- DATEPART(ISO_WEEK,@start_date) AS iso_week,

-- DATEPART(DAYOFYEAR,@start_date) AS day_of_year,

-- YEAR(@start_date)*100+MONTH(@start_date) AS year_month_id,
-- YEAR(@start_date)*100+DATEPART(QUARTER,@start_date) AS year_quarter_id,
-- YEAR(@start_date)*100+DATEPART(WEEK,@start_date) AS year_week_id,

-- DATENAME(MONTH,@start_date)+' '+CAST(YEAR(@start_date) AS VARCHAR) AS month_year,

-- CASE WHEN DATEPART(WEEKDAY,@start_date) IN (1,7) THEN 1 ELSE 0 END AS is_weekend,

-- CASE WHEN DAY(@start_date)=1 THEN 1 ELSE 0 END AS is_month_start,
-- CASE WHEN @start_date=EOMONTH(@start_date) THEN 1 ELSE 0 END AS is_month_end
