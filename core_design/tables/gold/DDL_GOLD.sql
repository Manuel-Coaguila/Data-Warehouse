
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

SELECT
CAST(FORMAT(GETDATE(),'yyyyMMdd') AS INT) AS date_id,
CAST(GETDATE() AS DATE) AS full_date,

YEAR(GETDATE()) AS year,
MONTH(GETDATE()) AS month,
DAY(GETDATE()) AS day,

DATENAME(MONTH,GETDATE()) AS month_name,
DATENAME(WEEKDAY,GETDATE()) AS day_name,

DATEPART(QUARTER,GETDATE()) AS quarter,
'Q'+CAST(DATEPART(QUARTER,GETDATE()) AS VARCHAR) AS quarter_name,

DATEPART(WEEK,GETDATE()) AS week_of_year,
DATEPART(ISO_WEEK,GETDATE()) AS iso_week,

DATEPART(DAYOFYEAR,GETDATE()) AS day_of_year,

YEAR(GETDATE())*100+MONTH(GETDATE()) AS year_month_id,
YEAR(GETDATE())*100+DATEPART(QUARTER,GETDATE()) AS year_quarter_id,
YEAR(GETDATE())*100+DATEPART(WEEK,GETDATE()) AS year_week_id,

DATENAME(MONTH,GETDATE())+' '+CAST(YEAR(GETDATE()) AS VARCHAR) AS month_year,

CASE WHEN DATEPART(WEEKDAY,GETDATE()) IN (1,7) THEN 1 ELSE 0 END AS is_weekend,

CASE WHEN DAY(GETDATE())=1 THEN 1 ELSE 0 END AS is_month_start,
CASE WHEN GETDATE()=EOMONTH(GETDATE()) THEN 1 ELSE 0 END AS is_month_end
