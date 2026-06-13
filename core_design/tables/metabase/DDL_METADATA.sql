USE DWH;

-- =========================================
-- META TABLE: DATA LINEAGE
-- Tracks ETL flow across Bronze, Silver, Gold
-- =========================================

DROP TABLE IF EXISTS meta.tbl_data_lineage;

CREATE TABLE meta.tbl_data_lineage (
    lineage_id INT IDENTITY(1,1) PRIMARY KEY,
    date_id INT NOT NULL,
    -- Proceso
    process_name VARCHAR(100) NOT NULL,
    -- Bronze
    bronze_load_date DATETIME NOT NULL,
    bronze_table VARCHAR(50) NOT NULL,
    bronze_row_count INT NULL,
    -- Silver
    silver_load_date DATETIME NOT NULL,
    silver_table VARCHAR(50) NOT NULL,
    silver_row_count INT NULL,
    -- Gold
    gold_load_date DATETIME NOT NULL,
    gold_table VARCHAR(50) NOT NULL,
    gold_row_count INT NULL,
    -- Resultado
    activo_flag BIT NOT NULL,
    observacion VARCHAR(250) NULL,
    -- Auditoría
    create_date DATETIME NOT NULL,
    create_user VARCHAR(20) NOT NULL,
    update_date DATETIME NULL,
    update_user VARCHAR(20) NULL
);

-- =========================================
-- META TABLE: DATA DICTIONARY
-- Documents tables, columns and descriptions
-- =========================================

DROP TABLE IF EXISTS meta.tbl_data_dictionary;

CREATE TABLE meta.tbl_data_dictionary (
    dictionary_id INT IDENTITY(1,1) PRIMARY KEY,
    date_id INT NOT NULL,
    schema_name VARCHAR(10) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    column_name VARCHAR(50) NOT NULL,
    column_description VARCHAR(250) NOT NULL,
    activo_flag BIT NOT NULL,
    observacion VARCHAR(250) NULL,
    create_date DATETIME NOT NULL,
    create_user VARCHAR(20) NOT NULL,
    update_date DATETIME NULL,
    update_user VARCHAR(20) NULL
);

-- =========================================
-- META TABLE: ETL EXECUTION LOG
-- Tracks ETL runs, status, and performance
-- =========================================

DROP TABLE IF EXISTS meta.tbl_etl_execution_log;

CREATE TABLE meta.tbl_etl_execution_log (
    execution_id INT IDENTITY(1,1) PRIMARY KEY,
    date_id INT NOT NULL,
    process_name VARCHAR(100) NOT NULL,
    start_time DATETIME NOT NULL,
    end_time DATETIME NOT NULL,
    duration_time CHAR(8) NOT NULL,
    rows_bronze INT NULL,
    rows_silver INT NULL,
    rows_gold INT NULL,
    execution_status VARCHAR(7) CHECK (execution_status IN ('SUCCESS','FAILED','RUNNING')),
    error_message VARCHAR(250) NULL,
    activo_flag BIT NOT NULL,
    observacion VARCHAR(250) NULL,
    create_date DATETIME NOT NULL,
    create_user VARCHAR(20) NOT NULL,
    update_date DATETIME NULL,
    update_user VARCHAR(20) NULL
);

SELECT * FROM meta.tbl_etl_execution_log;

-- meta.data_lineage
-- meta.data_dictionary
-- meta.etl_execution_log