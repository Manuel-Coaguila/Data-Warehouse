USE DWH;

-- =========================
-- BRONZE LAYER (RAW DATA)
-- =========================
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'bronze')
BEGIN
    EXEC('CREATE SCHEMA bronze');
END

-- =========================
-- SILVER LAYER (CLEAN DATA)
-- =========================
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'silver')
BEGIN
    EXEC('CREATE SCHEMA silver');
END

-- =========================
-- GOLD LAYER (BUSINESS DATA)
-- =========================
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'gold')
BEGIN
    EXEC('CREATE SCHEMA gold');
END

-- =========================
-- LOG LAYER (OPERATIONAL LOGS)
-- =========================
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'log')
BEGIN
    EXEC('CREATE SCHEMA log');
END

-- =========================
-- META LAYER (DATA GOVERNANCE)
-- =========================
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'meta')
BEGIN
    EXEC('CREATE SCHEMA meta');
END


IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'log')
BEGIN
    EXEC('CREATE SCHEMA log');
END