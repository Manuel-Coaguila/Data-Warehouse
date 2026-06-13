-- 📌 Tipos de logs
-- Log de errores:

-- Registra fallos técnicos en la ejecución de sentencias SQL, procedimientos o ETLs.

-- Ejemplo: ERROR_MESSAGE(), ERROR_LINE(), ERROR_NUMBER().

-- Uso: depuración y soporte técnico.

-- Log de procesos:

-- Registra la ejecución de pipelines o jobs: inicio, fin, duración, estado (éxito/fallo).

-- Puede incluir métricas como filas procesadas, tiempo de ejecución, step_name.

-- Uso: monitoreo operativo y trazabilidad de ETLs.

-- Log de control:

-- Registra cambios sobre objetos de la base de datos (tablas, vistas, procedimientos).

-- Ejemplo: quién creó, modificó o eliminó un objeto, cuándo y qué cambió.

-- Uso: auditoría y gobernanza de la plataforma.

USE DWH;

DROP TABLE IF EXISTS log.log_errores;

CREATE TABLE log.log_error (
    log_error_id INT IDENTITY(1,1) PRIMARY KEY,
    process_name VARCHAR(100) NOT NULL, -- Nombre de procesos
    procedure_name VARCHAR(100),
    error_message NVARCHAR(4000) NOT NULL,
    error_line SMALLINT NOT NULL,
    error_number INT NOT NULL,
    activo_flag BIT NOT NULL,
    observacion VARCHAR(250) NULL,
    create_date DATETIME NOT NULL,
    create_user VARCHAR(20) NOT NULL,
    update_date DATETIME NULL,
    update_user VARCHAR(20) NULL
);

--SELECT ERROR_LINE(),ERROR_MESSAGE(),ERROR_STATE(),ERROR_NUMBER(),ERROR_PROCEDURE(),ERROR_SEVERITY(),ERROR_STATE()

DROP TABLE IF EXISTS log.log_process;

CREATE TABLE log.log_process (
    log_process_id INT IDENTITY(1,1) PRIMARY KEY,
    process_name VARCHAR(100) NOT NULL,
    etapa_name VARCHAR(50) NOT NULL,-- El pipeline esta conformado por muchas bloques (etapas) se requiere registrar de froma especifica en que etapa se malogo
    start_time DATETIME NOT NULL,
    end_time DATETIME NOT NULL,
    duration_time CHAR(8) NOT NULL,
    status_process VARCHAR(7) CHECK (status_process IN ('RUNNING','SUCCESS','FAILED')),
    activo_flag BIT NOT NULL,
    observacion VARCHAR(250) NULL,
    create_date DATETIME NOT NULL,
    create_user VARCHAR(20) NOT NULL,
    update_date DATETIME NULL,
    update_user VARCHAR(20) NULL
);

DROP TABLE IF EXISTS log.log_control;

CREATE TABLE log.log_control (
    log_control_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    date_id INT NOT NULL,
    login_name VARCHAR(50) NOT NULL,
    schema_name VARCHAR(20) NOT NULL,
    object_name VARCHAR(100) NOT NULL,
    object_type VARCHAR(50) NOT NULL,
    event_type VARCHAR(50) NOT NULL,
    query NVARCHAR(MAX),
    create_date DATETIME NOT NULL,
    create_user VARCHAR(20) NOT NULL
)