-- Nos aseguramos de estar en la base de datos master,
-- que es el contexto desde el cual se crean nuevas bases.
USE master;

-- Creamos una nueva base de datos llamada Sales.
-- La cláusula ON PRIMARY define el archivo principal (.mdf).
CREATE DATABASE DWH
ON PRIMARY (
    NAME = DWH_database,                        -- Nombre lógico del archivo de datos
    FILENAME = '/var/opt/mssql/data/DWH.mdf',   -- Ruta física dentro del contenedor Docker
    SIZE = 10MB,                                -- Tamaño inicial del archivo
    MAXSIZE = 50MB,                             -- Tamaño máximo permitido
    FILEGROWTH = 5MB                            -- Incremento automático cuando se llena
)
LOG ON (
    NAME = DWH_log,                             -- Nombre lógico del archivo de log
    FILENAME = '/var/opt/mssql/data/DWH_log.ldf', -- Ruta física del archivo de log
    SIZE = 5MB,                                 -- Tamaño inicial del log
    MAXSIZE = 25MB,                             -- Tamaño máximo permitido
    FILEGROWTH = 5MB                            -- Incremento automático del log
);

-- FUENTE:
-- https://learn.microsoft.com/es-es/sql/relational-databases/databases/create-a-database?view=sql-server-ver17