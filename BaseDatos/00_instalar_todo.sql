-- =====================================================================
-- Gym Control (SQL Server) - 00: instalar todo (une los scripts 01 a 05)
-- ATENCIÓN: borra las tablas y vuelve a cargar los datos de prueba.
-- =====================================================================
-- =====================================================================
-- Gym Control (SQL Server) - 01: crear la base de datos
-- Ejecutar en SQL Server Management Studio (SSMS) con F5.
-- =====================================================================
USE master;
GO

IF DB_ID(N'bd_gimnasio') IS NULL
    CREATE DATABASE bd_gimnasio;
GO

-- =====================================================================
-- Gym Control (SQL Server) - 02: tablas
-- Si se vuelve a ejecutar, BORRA las tablas y las recrea vacías.
-- Después hay que volver a correr 03, 04 y 05.
-- =====================================================================
USE bd_gimnasio;
GO

IF OBJECT_ID(N'dbo.vw_socio_estado', N'V') IS NOT NULL DROP VIEW dbo.vw_socio_estado;
IF OBJECT_ID(N'dbo.vw_cuota',        N'V') IS NOT NULL DROP VIEW dbo.vw_cuota;
IF OBJECT_ID(N'dbo.asistencia',      N'U') IS NOT NULL DROP TABLE dbo.asistencia;
IF OBJECT_ID(N'dbo.pago',            N'U') IS NOT NULL DROP TABLE dbo.pago;
IF OBJECT_ID(N'dbo.cuota',           N'U') IS NOT NULL DROP TABLE dbo.cuota;
IF OBJECT_ID(N'dbo.socio_historial', N'U') IS NOT NULL DROP TABLE dbo.socio_historial;
IF OBJECT_ID(N'dbo.membresia',       N'U') IS NOT NULL DROP TABLE dbo.membresia;
IF OBJECT_ID(N'dbo.socio',           N'U') IS NOT NULL DROP TABLE dbo.socio;
IF OBJECT_ID(N'dbo.plan_historial',  N'U') IS NOT NULL DROP TABLE dbo.plan_historial;
IF OBJECT_ID(N'dbo.plan_membresia',  N'U') IS NOT NULL DROP TABLE dbo.plan_membresia;
IF OBJECT_ID(N'dbo.usuario',         N'U') IS NOT NULL DROP TABLE dbo.usuario;
IF OBJECT_ID(N'dbo.rol_permiso',     N'U') IS NOT NULL DROP TABLE dbo.rol_permiso;
IF OBJECT_ID(N'dbo.permiso',         N'U') IS NOT NULL DROP TABLE dbo.permiso;
IF OBJECT_ID(N'dbo.rol',             N'U') IS NOT NULL DROP TABLE dbo.rol;
-- Procedimiento de la versión anterior que ya no se usa.
DROP PROCEDURE IF EXISTS dbo.SP_RegistrarCuota;
GO

-- ROL: los tipos de usuario del sistema (Administrador, Recepcionista).
CREATE TABLE dbo.rol (
    id_rol  INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_rol PRIMARY KEY,
    nombre  NVARCHAR(30)      NOT NULL CONSTRAINT uq_rol_nombre UNIQUE
);
GO

-- PERMISO: cada operación que se puede autorizar.
CREATE TABLE dbo.permiso (
    id_permiso  INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_permiso PRIMARY KEY,
    codigo      NVARCHAR(30)      NOT NULL CONSTRAINT uq_permiso_codigo UNIQUE,
    descripcion NVARCHAR(100)     NOT NULL
);
GO

-- ROL_PERMISO: qué puede hacer cada rol (relación muchos a muchos).
CREATE TABLE dbo.rol_permiso (
    id_rol     INT NOT NULL,
    id_permiso INT NOT NULL,
    CONSTRAINT pk_rol_permiso PRIMARY KEY (id_rol, id_permiso),
    CONSTRAINT fk_rolpermiso_rol     FOREIGN KEY (id_rol)     REFERENCES dbo.rol (id_rol),
    CONSTRAINT fk_rolpermiso_permiso FOREIGN KEY (id_permiso) REFERENCES dbo.permiso (id_permiso)
);
GO

-- USUARIO: las personas que inician sesión. La clave se guarda como hash SHA-256, nunca en texto plano.
CREATE TABLE dbo.usuario (
    id_usuario      INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_usuario PRIMARY KEY,
    documento       NVARCHAR(15)      NOT NULL CONSTRAINT uq_usuario_documento UNIQUE,
    nombre_completo NVARCHAR(100)     NOT NULL,
    clave_hash      CHAR(64)          NOT NULL,          -- SHA-256 en hexadecimal
    id_rol          INT               NOT NULL,
    estado          BIT               NOT NULL CONSTRAINT df_usuario_estado DEFAULT 1,
    fecha_creacion  DATETIME          NOT NULL CONSTRAINT df_usuario_fecha DEFAULT GETDATE(),
    CONSTRAINT fk_usuario_rol FOREIGN KEY (id_rol) REFERENCES dbo.rol (id_rol)
);
GO

-- PLAN_MEMBRESIA: los planes que se venden, con sus condiciones ACTUALES.
CREATE TABLE dbo.plan_membresia (
    id_plan        INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_plan PRIMARY KEY,
    nombre         NVARCHAR(60)      NOT NULL CONSTRAINT uq_plan_nombre UNIQUE,
    precio         DECIMAL(10,2)     NOT NULL,
    duracion_dias  INT               NOT NULL,
    estado         BIT               NOT NULL CONSTRAINT df_plan_estado DEFAULT 1,
    CONSTRAINT ck_plan_precio   CHECK (precio > 0),
    CONSTRAINT ck_plan_duracion CHECK (duracion_dias BETWEEN 1 AND 730)
);
GO

-- PLAN_HISTORIAL: cada alta o cambio de precio, duración o estado de un plan, con quién lo hizo.
CREATE TABLE dbo.plan_historial (
    id_historial  INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_plan_historial PRIMARY KEY,
    id_plan       INT               NOT NULL,
    nombre        NVARCHAR(60)      NOT NULL,
    precio        DECIMAL(10,2)     NOT NULL,
    duracion_dias INT               NOT NULL,
    estado        BIT               NOT NULL,
    fecha_cambio  DATETIME          NOT NULL CONSTRAINT df_planhist_fecha DEFAULT GETDATE(),
    id_usuario    INT               NOT NULL,
    CONSTRAINT fk_planhist_plan    FOREIGN KEY (id_plan)    REFERENCES dbo.plan_membresia (id_plan),
    CONSTRAINT fk_planhist_usuario FOREIGN KEY (id_usuario) REFERENCES dbo.usuario (id_usuario)
);
GO

-- SOCIO: los clientes del gimnasio. estado = 0 es una baja LÓGICA.
-- El estado del socio es independiente del estado de sus cuotas. El plan está en MEMBRESIA.
CREATE TABLE dbo.socio (
    id_socio   INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_socio PRIMARY KEY,
    dni        NVARCHAR(8)       NOT NULL CONSTRAINT uq_socio_dni UNIQUE,
    nombre     NVARCHAR(60)      NOT NULL,
    apellido   NVARCHAR(60)      NOT NULL,
    telefono   NVARCHAR(20)      NULL,
    email      NVARCHAR(100)     NULL,
    fecha_alta DATE              NOT NULL,
    estado     BIT               NOT NULL CONSTRAINT df_socio_estado DEFAULT 1
);
GO

-- MEMBRESIA: historial de planes de cada socio. fecha_fin NULL = membresía actual.
CREATE TABLE dbo.membresia (
    id_membresia INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_membresia PRIMARY KEY,
    id_socio     INT               NOT NULL,
    id_plan      INT               NOT NULL,
    fecha_inicio DATE              NOT NULL,
    fecha_fin    DATE              NULL,
    id_usuario   INT               NOT NULL,       -- quién la asignó
    fecha_registro DATETIME        NOT NULL CONSTRAINT df_membresia_registro DEFAULT GETDATE(),
    CONSTRAINT fk_membresia_socio   FOREIGN KEY (id_socio)   REFERENCES dbo.socio (id_socio),
    CONSTRAINT fk_membresia_plan    FOREIGN KEY (id_plan)    REFERENCES dbo.plan_membresia (id_plan),
    CONSTRAINT fk_membresia_usuario FOREIGN KEY (id_usuario) REFERENCES dbo.usuario (id_usuario),
    CONSTRAINT ck_membresia_fechas  CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio)
);
GO
-- Un socio solo puede tener UNA membresía actual.
CREATE UNIQUE INDEX uq_membresia_actual ON dbo.membresia (id_socio) WHERE fecha_fin IS NULL;
GO

-- SOCIO_HISTORIAL: altas, modificaciones, bajas y reactivaciones de socios.
CREATE TABLE dbo.socio_historial (
    id_historial INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_socio_historial PRIMARY KEY,
    id_socio     INT               NOT NULL,
    fecha        DATETIME          NOT NULL CONSTRAINT df_sociohist_fecha DEFAULT GETDATE(),
    detalle      NVARCHAR(600)     NOT NULL,
    id_usuario   INT               NOT NULL,
    CONSTRAINT fk_sociohist_socio   FOREIGN KEY (id_socio)   REFERENCES dbo.socio (id_socio),
    CONSTRAINT fk_sociohist_usuario FOREIGN KEY (id_usuario) REFERENCES dbo.usuario (id_usuario)
);
GO

-- CUOTA: un período a pagar. importe y duracion_dias son una COPIA de las condiciones del plan
-- al generarla, así un cambio posterior del plan no la afecta.
-- No se guarda si está pagada: se calcula con la suma de sus pagos (vista vw_cuota).
CREATE TABLE dbo.cuota (
    id_cuota             INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_cuota PRIMARY KEY,
    id_membresia         INT               NOT NULL,
    fecha_generacion     DATETIME          NOT NULL,
    fecha_desde          DATE              NOT NULL,
    fecha_hasta          DATE              NOT NULL,        -- último día válido (inclusive)
    duracion_dias        INT               NOT NULL,
    importe              DECIMAL(10,2)     NOT NULL,
    id_usuario           INT               NOT NULL,        -- quién la generó
    fecha_anulacion      DATETIME          NULL,
    id_usuario_anulacion INT               NULL,
    motivo_anulacion     NVARCHAR(150)     NULL,
    CONSTRAINT fk_cuota_membresia FOREIGN KEY (id_membresia)         REFERENCES dbo.membresia (id_membresia),
    CONSTRAINT fk_cuota_usuario   FOREIGN KEY (id_usuario)           REFERENCES dbo.usuario (id_usuario),
    CONSTRAINT fk_cuota_anulo     FOREIGN KEY (id_usuario_anulacion) REFERENCES dbo.usuario (id_usuario),
    CONSTRAINT ck_cuota_fechas    CHECK (fecha_hasta >= fecha_desde),
    CONSTRAINT ck_cuota_importe   CHECK (importe > 0),
    CONSTRAINT ck_cuota_anulacion CHECK (
        (fecha_anulacion IS NULL     AND id_usuario_anulacion IS NULL     AND motivo_anulacion IS NULL) OR
        (fecha_anulacion IS NOT NULL AND id_usuario_anulacion IS NOT NULL AND motivo_anulacion IS NOT NULL))
);
GO
CREATE INDEX ix_cuota_membresia ON dbo.cuota (id_membresia, fecha_hasta);
GO

-- PAGO: cada cobro. Una cuota admite varios (pagos parciales y distintos medios).
CREATE TABLE dbo.pago (
    id_pago    INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_pago PRIMARY KEY,
    id_cuota   INT               NOT NULL,
    fecha_pago DATETIME          NOT NULL,
    monto      DECIMAL(10,2)     NOT NULL,
    medio_pago NVARCHAR(20)      NOT NULL,
    id_usuario INT               NOT NULL,                  -- quién cobró
    CONSTRAINT fk_pago_cuota   FOREIGN KEY (id_cuota)   REFERENCES dbo.cuota (id_cuota),
    CONSTRAINT fk_pago_usuario FOREIGN KEY (id_usuario) REFERENCES dbo.usuario (id_usuario),
    CONSTRAINT ck_pago_monto   CHECK (monto > 0),
    CONSTRAINT ck_pago_medio   CHECK (medio_pago IN (N'Efectivo', N'Transferencia', N'Tarjeta', N'Mercado Pago'))
);
GO
CREATE INDEX ix_pago_cuota ON dbo.pago (id_cuota);
CREATE INDEX ix_pago_fecha ON dbo.pago (fecha_pago);
GO

-- ASISTENCIA: cada intento de ingreso, permitido (1) o denegado (0) con su motivo.
CREATE TABLE dbo.asistencia (
    id_asistencia INT IDENTITY(1,1) NOT NULL CONSTRAINT pk_asistencia PRIMARY KEY,
    id_socio      INT               NOT NULL,
    fecha_hora    DATETIME          NOT NULL,
    permitido     BIT               NOT NULL,
    motivo        NVARCHAR(150)     NULL,
    id_usuario    INT               NOT NULL,
    CONSTRAINT fk_asistencia_socio   FOREIGN KEY (id_socio)   REFERENCES dbo.socio (id_socio),
    CONSTRAINT fk_asistencia_usuario FOREIGN KEY (id_usuario) REFERENCES dbo.usuario (id_usuario)
);
GO
CREATE INDEX ix_asistencia_fecha ON dbo.asistencia (fecha_hora);
GO

-- CONTROL: un socio no puede tener dos cuotas (no anuladas) con períodos superpuestos.
CREATE TRIGGER dbo.tr_cuota_sin_superposicion ON dbo.cuota
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1
               FROM inserted i
               INNER JOIN dbo.membresia mi ON mi.id_membresia = i.id_membresia
               INNER JOIN dbo.membresia mo ON mo.id_socio = mi.id_socio
               INNER JOIN dbo.cuota c ON c.id_membresia = mo.id_membresia AND c.id_cuota <> i.id_cuota
               WHERE i.fecha_anulacion IS NULL AND c.fecha_anulacion IS NULL
                 AND i.fecha_desde <= c.fecha_hasta AND c.fecha_desde <= i.fecha_hasta)
        THROW 50001, N'El período se superpone con otra cuota del socio.', 1;
END
GO

-- CONTROL: los pagos de una cuota no pueden superar su importe, ni cargarse en una cuota anulada.
CREATE TRIGGER dbo.tr_pago_control ON dbo.pago
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM inserted i
               INNER JOIN dbo.cuota c ON c.id_cuota = i.id_cuota
               WHERE c.fecha_anulacion IS NOT NULL)
        THROW 50002, N'No se puede pagar una cuota anulada.', 1;

    IF EXISTS (SELECT 1 FROM dbo.cuota c
               WHERE c.id_cuota IN (SELECT id_cuota FROM inserted)
                 AND (SELECT SUM(p.monto) FROM dbo.pago p WHERE p.id_cuota = c.id_cuota) > c.importe)
        THROW 50003, N'Los pagos superan el importe de la cuota.', 1;
END
GO

-- Los registros de socio_historial no se pueden modificar ni borrar.
CREATE TRIGGER dbo.tr_socio_historial_inalterable ON dbo.socio_historial
AFTER UPDATE, DELETE
AS
BEGIN
    THROW 50005, N'Los registros de auditoría no se pueden modificar ni borrar.', 1;
END
GO

-- Los registros de plan_historial no se pueden modificar ni borrar.
CREATE TRIGGER dbo.tr_plan_historial_inalterable ON dbo.plan_historial
AFTER UPDATE, DELETE
AS
BEGIN
    THROW 50005, N'Los registros de auditoría no se pueden modificar ni borrar.', 1;
END
GO

-- Los registros de pago no se pueden modificar ni borrar.
CREATE TRIGGER dbo.tr_pago_inalterable ON dbo.pago
AFTER UPDATE, DELETE
AS
BEGIN
    THROW 50005, N'Los registros de auditoría no se pueden modificar ni borrar.', 1;
END
GO

-- =====================================================================
-- Gym Control (SQL Server) - 03: datos de prueba
-- Las fechas son relativas a hoy (GETDATE()), así el dashboard siempre
-- muestra socios al día, por vencer y morosos sin importar cuándo se ejecute.
--
-- Usuarios de prueba:
--   Administrador  documento 10000001   clave admin123
--   Recepcionista  documento 10000002   clave recep123
-- =====================================================================
USE bd_gimnasio;
GO
SET NOCOUNT ON;

DECLARE @hoy DATE = CAST(GETDATE() AS DATE);

SET IDENTITY_INSERT dbo.rol ON;
INSERT INTO dbo.rol (id_rol, nombre) VALUES
(1, N'Administrador'),
(2, N'Recepcionista');
SET IDENTITY_INSERT dbo.rol OFF;

SET IDENTITY_INSERT dbo.permiso ON;
INSERT INTO dbo.permiso (id_permiso, codigo, descripcion) VALUES
(1, N'SOCIO_GUARDAR',     N'Registrar y modificar socios (incluye cambio de plan)'),
(2, N'SOCIO_BAJA',        N'Dar de baja y reactivar socios'),
(3, N'PLAN_GESTIONAR',    N'Crear y modificar planes'),
(4, N'PAGO_REGISTRAR',    N'Generar cuotas y registrar pagos'),
(5, N'CUOTA_ANULAR',      N'Anular cuotas sin pagos'),
(6, N'INGRESO_REGISTRAR', N'Controlar el ingreso de socios'),
(7, N'AUDITORIA_VER',     N'Consultar el registro de auditoría');
SET IDENTITY_INSERT dbo.permiso OFF;

INSERT INTO dbo.rol_permiso (id_rol, id_permiso) VALUES
(1, 1), (1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (1, 7),
(2, 1), (2, 4), (2, 6);

SET IDENTITY_INSERT dbo.usuario ON;
INSERT INTO dbo.usuario (id_usuario, documento, nombre_completo, clave_hash, id_rol, estado) VALUES
(1, N'10000001', N'Carolina Benítez', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 1),
(2, N'10000002', N'Diego Romero',     '5d37ed314cf2b5c8462b52b12cd512e2ac4a180e75598da4f12bfb0dea6d0a67', 1);
SET IDENTITY_INSERT dbo.usuario OFF;

SET IDENTITY_INSERT dbo.plan_membresia ON;
INSERT INTO dbo.plan_membresia (id_plan, nombre, precio, duracion_dias, estado) VALUES
(1, N'Mensual 3 veces por semana', 18000.00,  30, 1),
(2, N'Mensual libre',              25000.00,  30, 1),
(3, N'Trimestral libre',           65000.00,  90, 1),
(4, N'Anual libre',               220000.00, 365, 1);
SET IDENTITY_INSERT dbo.plan_membresia OFF;

INSERT INTO dbo.plan_historial (id_plan, nombre, precio, duracion_dias, estado, id_usuario)
SELECT id_plan, nombre, precio, duracion_dias, estado, 1 FROM dbo.plan_membresia;

SET IDENTITY_INSERT dbo.socio ON;
INSERT INTO dbo.socio (id_socio, dni, nombre, apellido, telefono, email, fecha_alta, estado) VALUES
(1, N'40123456', N'Lucas', N'Fernández', N'3815550101', N'lucas.fernandez@mail.com', DATEADD(DAY, -200, @hoy), 1),
(2, N'38234567', N'Camila', N'Rojas', N'3815550102', N'camila.rojas@mail.com', DATEADD(DAY, -150, @hoy), 1),
(3, N'41345678', N'Mateo', N'Gómez', N'3815550103', NULL, DATEADD(DAY, -90, @hoy), 1),
(4, N'36456789', N'Sofía', N'Herrera', N'3815550104', N'sofia.herrera@mail.com', DATEADD(DAY, -120, @hoy), 1),
(5, N'42567890', N'Tomás', N'Aguirre', N'3815550105', NULL, DATEADD(DAY, -100, @hoy), 1),
(6, N'39678901', N'Valentina', N'Díaz', N'3815550106', N'vale.diaz@mail.com', DATEADD(DAY, -80, @hoy), 1),
(7, N'37789012', N'Joaquín', N'Paz', N'3815550107', NULL, DATEADD(DAY, -140, @hoy), 1),
(8, N'43890123', N'Martina', N'Soria', N'3815550108', N'martina.soria@mail.com', DATEADD(DAY, -165, @hoy), 1),
(9, N'35901234', N'Nicolás', N'Vega', N'3815550109', NULL, @hoy, 1),
(10, N'44012345', N'Agustina', N'Ruiz', N'3815550110', N'agus.ruiz@mail.com', DATEADD(DAY, -60, @hoy), 1),
(11, N'34123450', N'Facundo', N'Luna', NULL, NULL, DATEADD(DAY, -220, @hoy), 0),
(12, N'45234561', N'Julieta', N'Medina', N'3815550112', N'juli.medina@mail.com', DATEADD(DAY, -83, @hoy), 1);
SET IDENTITY_INSERT dbo.socio OFF;

-- Membresía actual de cada socio (en estos datos, id_membresia = id_socio).
SET IDENTITY_INSERT dbo.membresia ON;
INSERT INTO dbo.membresia (id_membresia, id_socio, id_plan, fecha_inicio, id_usuario, fecha_registro)
SELECT v.id, v.id, v.id_plan, s.fecha_alta, 1, s.fecha_alta
FROM (VALUES (1, 2), (2, 2), (3, 1), (4, 3), (5, 2), (6, 1), (7, 2), (8, 4), (9, 2), (10, 1), (11, 2), (12, 3)) AS v (id, id_plan)
INNER JOIN dbo.socio s ON s.id_socio = v.id;
SET IDENTITY_INSERT dbo.membresia OFF;

INSERT INTO dbo.socio_historial (id_socio, fecha, detalle, id_usuario)
SELECT id_socio, fecha_alta, N'Alta de socio', 1 FROM dbo.socio;

-- Cuotas: fecha_hasta = fecha_desde + duración - 1 (último día válido).
-- Nicolás (9) no tiene cuotas. Valentina (6) tiene una Parcial y Joaquín (7) una Pendiente.
-- Facundo (11) está dado de baja. Sofía (4) pagó con dos medios.
SET IDENTITY_INSERT dbo.cuota ON;
INSERT INTO dbo.cuota (id_cuota, id_membresia, fecha_generacion, fecha_desde, fecha_hasta, duracion_dias, importe, id_usuario) VALUES
(1, 1, DATEADD(MINUTE, 615, CAST(DATEADD(DAY, -40, @hoy) AS DATETIME)), DATEADD(DAY, -40, @hoy), DATEADD(DAY, -11, @hoy), 30, 25000.00, 2),
(2, 1, DATEADD(MINUTE, 615, CAST(DATEADD(DAY, -10, @hoy) AS DATETIME)), DATEADD(DAY, -10, @hoy), DATEADD(DAY, 19, @hoy), 30, 25000.00, 2),
(3, 2, DATEADD(MINUTE, 1100, CAST(DATEADD(DAY, -55, @hoy) AS DATETIME)), DATEADD(DAY, -55, @hoy), DATEADD(DAY, -26, @hoy), 30, 25000.00, 1),
(4, 2, DATEADD(MINUTE, 1100, CAST(DATEADD(DAY, -25, @hoy) AS DATETIME)), DATEADD(DAY, -25, @hoy), DATEADD(DAY, 4, @hoy), 30, 25000.00, 1),
(5, 3, DATEADD(MINUTE, 540, CAST(DATEADD(DAY, -27, @hoy) AS DATETIME)), DATEADD(DAY, -27, @hoy), DATEADD(DAY, 2, @hoy), 30, 18000.00, 2),
(6, 4, DATEADD(MINUTE, 690, CAST(DATEADD(DAY, -29, @hoy) AS DATETIME)), DATEADD(DAY, -29, @hoy), DATEADD(DAY, 60, @hoy), 90, 65000.00, 1),
(7, 5, DATEADD(MINUTE, 1150, CAST(DATEADD(DAY, -34, @hoy) AS DATETIME)), DATEADD(DAY, -34, @hoy), DATEADD(DAY, -5, @hoy), 30, 25000.00, 2),
(8, 6, DATEADD(MINUTE, 1065, CAST(DATEADD(DAY, -41, @hoy) AS DATETIME)), DATEADD(DAY, -41, @hoy), DATEADD(DAY, -12, @hoy), 30, 18000.00, 2),
(9, 7, DATEADD(MINUTE, 520, CAST(DATEADD(DAY, -59, @hoy) AS DATETIME)), DATEADD(DAY, -59, @hoy), DATEADD(DAY, -30, @hoy), 30, 25000.00, 1),
(10, 8, DATEADD(MINUTE, 720, CAST(DATEADD(DAY, -165, @hoy) AS DATETIME)), DATEADD(DAY, -165, @hoy), DATEADD(DAY, 199, @hoy), 365, 220000.00, 1),
(11, 10, GETDATE(), @hoy, DATEADD(DAY, 29, @hoy), 30, 18000.00, 2),
(12, 11, DATEADD(MINUTE, 960, CAST(DATEADD(DAY, -119, @hoy) AS DATETIME)), DATEADD(DAY, -119, @hoy), DATEADD(DAY, -90, @hoy), 30, 25000.00, 2),
(13, 12, DATEADD(MINUTE, 630, CAST(DATEADD(DAY, -83, @hoy) AS DATETIME)), DATEADD(DAY, -83, @hoy), DATEADD(DAY, 6, @hoy), 90, 65000.00, 1),
(14, 6, GETDATE(), @hoy, DATEADD(DAY, 29, @hoy), 30, 18000.00, 2),
(15, 7, GETDATE(), @hoy, DATEADD(DAY, 29, @hoy), 30, 25000.00, 1);
SET IDENTITY_INSERT dbo.cuota OFF;

INSERT INTO dbo.pago (id_cuota, fecha_pago, monto, medio_pago, id_usuario) VALUES
(1, DATEADD(MINUTE, 615, CAST(DATEADD(DAY, -40, @hoy) AS DATETIME)), 25000.00, N'Efectivo', 2),
(2, DATEADD(MINUTE, 615, CAST(DATEADD(DAY, -10, @hoy) AS DATETIME)), 25000.00, N'Transferencia', 2),
(3, DATEADD(MINUTE, 1100, CAST(DATEADD(DAY, -55, @hoy) AS DATETIME)), 25000.00, N'Tarjeta', 1),
(4, DATEADD(MINUTE, 1100, CAST(DATEADD(DAY, -25, @hoy) AS DATETIME)), 25000.00, N'Tarjeta', 1),
(5, DATEADD(MINUTE, 540, CAST(DATEADD(DAY, -27, @hoy) AS DATETIME)), 18000.00, N'Efectivo', 2),
(6, DATEADD(MINUTE, 690, CAST(DATEADD(DAY, -29, @hoy) AS DATETIME)), 40000.00, N'Transferencia', 1),
(6, DATEADD(MINUTE, 690, CAST(DATEADD(DAY, -29, @hoy) AS DATETIME)), 25000.00, N'Efectivo', 1),
(7, DATEADD(MINUTE, 1150, CAST(DATEADD(DAY, -34, @hoy) AS DATETIME)), 25000.00, N'Efectivo', 2),
(8, DATEADD(MINUTE, 1065, CAST(DATEADD(DAY, -41, @hoy) AS DATETIME)), 18000.00, N'Mercado Pago', 2),
(9, DATEADD(MINUTE, 520, CAST(DATEADD(DAY, -59, @hoy) AS DATETIME)), 25000.00, N'Efectivo', 1),
(10, DATEADD(MINUTE, 720, CAST(DATEADD(DAY, -165, @hoy) AS DATETIME)), 220000.00, N'Transferencia', 1),
(11, GETDATE(), 18000.00, N'Mercado Pago', 2),
(12, DATEADD(MINUTE, 960, CAST(DATEADD(DAY, -119, @hoy) AS DATETIME)), 25000.00, N'Efectivo', 2),
(13, DATEADD(MINUTE, 630, CAST(DATEADD(DAY, -83, @hoy) AS DATETIME)), 65000.00, N'Tarjeta', 1),
(14, GETDATE(), 10000.00, N'Efectivo', 2);

INSERT INTO dbo.asistencia (id_socio, fecha_hora, permitido, motivo, id_usuario) VALUES
(1, DATEADD(MINUTE, 1120, CAST(DATEADD(DAY, -6, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(2, DATEADD(MINUTE, 485, CAST(DATEADD(DAY, -6, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(4, DATEADD(MINUTE, 740, CAST(DATEADD(DAY, -6, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(8, DATEADD(MINUTE, 1195, CAST(DATEADD(DAY, -6, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(12, DATEADD(MINUTE, 570, CAST(DATEADD(DAY, -6, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(1, DATEADD(MINUTE, 1035, CAST(DATEADD(DAY, -5, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(3, DATEADD(MINUTE, 430, CAST(DATEADD(DAY, -5, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(4, DATEADD(MINUTE, 645, CAST(DATEADD(DAY, -5, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(8, DATEADD(MINUTE, 1120, CAST(DATEADD(DAY, -5, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(1, DATEADD(MINUTE, 740, CAST(DATEADD(DAY, -4, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(2, DATEADD(MINUTE, 1195, CAST(DATEADD(DAY, -4, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(3, DATEADD(MINUTE, 570, CAST(DATEADD(DAY, -4, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(4, DATEADD(MINUTE, 1035, CAST(DATEADD(DAY, -4, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(8, DATEADD(MINUTE, 430, CAST(DATEADD(DAY, -4, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(12, DATEADD(MINUTE, 645, CAST(DATEADD(DAY, -4, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(1, DATEADD(MINUTE, 645, CAST(DATEADD(DAY, -3, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(4, DATEADD(MINUTE, 1120, CAST(DATEADD(DAY, -3, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(8, DATEADD(MINUTE, 485, CAST(DATEADD(DAY, -3, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(1, DATEADD(MINUTE, 570, CAST(DATEADD(DAY, -2, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(2, DATEADD(MINUTE, 1035, CAST(DATEADD(DAY, -2, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(3, DATEADD(MINUTE, 430, CAST(DATEADD(DAY, -2, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(4, DATEADD(MINUTE, 645, CAST(DATEADD(DAY, -2, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(8, DATEADD(MINUTE, 1120, CAST(DATEADD(DAY, -2, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(12, DATEADD(MINUTE, 485, CAST(DATEADD(DAY, -2, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(1, DATEADD(MINUTE, 485, CAST(DATEADD(DAY, -1, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(2, DATEADD(MINUTE, 740, CAST(DATEADD(DAY, -1, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(3, DATEADD(MINUTE, 1195, CAST(DATEADD(DAY, -1, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(4, DATEADD(MINUTE, 570, CAST(DATEADD(DAY, -1, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(8, DATEADD(MINUTE, 1035, CAST(DATEADD(DAY, -1, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 1),
(12, DATEADD(MINUTE, 430, CAST(DATEADD(DAY, -1, @hoy) AS DATETIME)), 1, N'Ingreso correcto', 2),
(4, DATEADD(MINUTE, 430, CAST(@hoy AS DATETIME)), 1, N'Ingreso correcto', 1),
(8, DATEADD(MINUTE, 645, CAST(@hoy AS DATETIME)), 1, N'Ingreso correcto', 2),
(5, DATEADD(MINUTE, 665, CAST(DATEADD(DAY, -2, @hoy) AS DATETIME)), 0, N'Cuota vencida', 2),
(6, DATEADD(MINUTE, 665, CAST(DATEADD(DAY, -1, @hoy) AS DATETIME)), 0, N'La cuota venció.', 2),
(7, DATEADD(MINUTE, 665, CAST(DATEADD(DAY, -1, @hoy) AS DATETIME)), 0, N'Cuota vencida', 2),
(5, DATEADD(MINUTE, 665, CAST(@hoy AS DATETIME)), 0, N'Cuota vencida', 2);
GO

-- =====================================================================
-- Gym Control (SQL Server) - 04: vistas y función que usa la aplicación
-- =====================================================================
USE bd_gimnasio;
GO

IF OBJECT_ID(N'dbo.vw_socio_estado', N'V') IS NOT NULL DROP VIEW dbo.vw_socio_estado;
IF OBJECT_ID(N'dbo.vw_cuota',        N'V') IS NOT NULL DROP VIEW dbo.vw_cuota;
GO

-- Cada cuota con lo pagado, el saldo y su estado: Pendiente, Parcial, Abonada o Anulada.
CREATE VIEW dbo.vw_cuota AS
SELECT  c.id_cuota, c.id_membresia, m.id_socio, m.id_plan, p.nombre AS nombre_plan,
        c.fecha_generacion, c.fecha_desde, c.fecha_hasta, c.duracion_dias, c.importe,
        pagos.pagado,
        CASE WHEN c.fecha_anulacion IS NOT NULL THEN 0 ELSE c.importe - pagos.pagado END AS saldo,
        CASE WHEN c.fecha_anulacion IS NOT NULL THEN N'Anulada'
             WHEN pagos.pagado >= c.importe     THEN N'Abonada'
             WHEN pagos.pagado > 0              THEN N'Parcial'
             ELSE N'Pendiente' END AS estado_pago
FROM dbo.cuota c
INNER JOIN dbo.membresia m      ON m.id_membresia = c.id_membresia
INNER JOIN dbo.plan_membresia p ON p.id_plan = m.id_plan
CROSS APPLY (SELECT COALESCE(SUM(g.monto), 0) AS pagado FROM dbo.pago g WHERE g.id_cuota = c.id_cuota) AS pagos;
GO

-- Cada socio con su membresía actual y la condición de su cuota.
--   estado             = situación del SOCIO (activo o baja)
--   estado_cuota       = situación de su CUOTA: 'Al día', 'Pago parcial', 'Pendiente', 'Vencida', 'Sin cuotas'
--   ultimo_vencimiento = fin del último período totalmente pagado
CREATE VIEW dbo.vw_socio_estado AS
SELECT  s.id_socio, s.dni, s.nombre, s.apellido, s.telefono, s.email, s.fecha_alta,
        m.id_plan, p.nombre AS nombre_plan, s.estado,
        CASE WHEN s.estado = 1 THEN N'Activo' ELSE N'Baja' END AS estado_texto,
        (SELECT MAX(c.fecha_hasta) FROM dbo.vw_cuota c
          WHERE c.id_socio = s.id_socio AND c.estado_pago = N'Abonada') AS ultimo_vencimiento,
        CASE WHEN hoy.estado_pago = N'Abonada'   THEN N'Al día'
             WHEN hoy.estado_pago = N'Parcial'   THEN N'Pago parcial'
             WHEN hoy.estado_pago = N'Pendiente' THEN N'Pendiente'
             WHEN EXISTS (SELECT 1 FROM dbo.vw_cuota c
                           WHERE c.id_socio = s.id_socio AND c.estado_pago <> N'Anulada') THEN N'Vencida'
             ELSE N'Sin cuotas' END AS estado_cuota
FROM    dbo.socio s
INNER JOIN dbo.membresia m      ON m.id_socio = s.id_socio AND m.fecha_fin IS NULL
INNER JOIN dbo.plan_membresia p ON p.id_plan = m.id_plan
OUTER APPLY (SELECT TOP 1 c.estado_pago FROM dbo.vw_cuota c
              WHERE c.id_socio = s.id_socio AND c.estado_pago <> N'Anulada'
                AND CAST(GETDATE() AS DATE) BETWEEN c.fecha_desde AND c.fecha_hasta) AS hoy;
GO

-- Devuelve 1 si el usuario está habilitado y su rol tiene ese permiso.
CREATE OR ALTER FUNCTION dbo.fn_TienePermiso (@IdUsuario INT, @Codigo NVARCHAR(30))
RETURNS BIT
AS
BEGIN
    IF EXISTS (SELECT 1
               FROM dbo.usuario u
               INNER JOIN dbo.rol_permiso rp ON rp.id_rol = u.id_rol
               INNER JOIN dbo.permiso pe ON pe.id_permiso = rp.id_permiso
               WHERE u.id_usuario = @IdUsuario AND u.estado = 1 AND pe.codigo = @Codigo)
        RETURN 1;
    RETURN 0;
END
GO

-- =====================================================================
-- Gym Control (SQL Server) - 05: procedimientos almacenados
-- Un procedimiento almacenado (stored procedure) es una consulta guardada en la base con un nombre.
-- La aplicación C# no escribe SQL: solo llama a estos procedimientos y les pasa parámetros.
-- Convención: SP_<Acción><Tema>. Los que modifican datos devuelven @Mensaje (OUTPUT):
--   '' (vacío) = salió bien, cualquier otro texto = el motivo del error.
-- =====================================================================
USE bd_gimnasio;
GO

-- ===================================================================== USUARIOS
CREATE OR ALTER PROCEDURE dbo.SP_ObtenerUsuario
    @Documento NVARCHAR(15)
AS
BEGIN
    SELECT TOP 1 u.id_usuario, u.documento, u.nombre_completo, u.clave_hash, r.nombre AS rol, u.estado
    FROM dbo.usuario u
    INNER JOIN dbo.rol r ON r.id_rol = u.id_rol
    WHERE u.documento = @Documento
END
GO

CREATE OR ALTER PROCEDURE dbo.SP_ListarPermisos
    @IdUsuario INT
AS
BEGIN
    SELECT pe.codigo
    FROM dbo.usuario u
    INNER JOIN dbo.rol_permiso rp ON rp.id_rol = u.id_rol
    INNER JOIN dbo.permiso pe ON pe.id_permiso = rp.id_permiso
    WHERE u.id_usuario = @IdUsuario AND u.estado = 1
END
GO

-- ===================================================================== PLANES
CREATE OR ALTER PROCEDURE dbo.SP_ListarPlanes
AS
BEGIN
    SELECT id_plan, nombre, precio, duracion_dias, estado
    FROM dbo.plan_membresia
    ORDER BY duracion_dias, precio
END
GO

CREATE OR ALTER PROCEDURE dbo.SP_ObtenerPlan
    @IdPlan INT
AS
BEGIN
    SELECT id_plan, nombre, precio, duracion_dias, estado
    FROM dbo.plan_membresia
    WHERE id_plan = @IdPlan
END
GO

CREATE OR ALTER PROCEDURE dbo.SP_RegistrarPlan
    @Nombre        NVARCHAR(60),
    @Precio        DECIMAL(10,2),
    @DuracionDias  INT,
    @Estado        BIT,
    @IdUsuario     INT,
    @Mensaje       NVARCHAR(500) OUTPUT
AS
BEGIN
    SET NOCOUNT ON
    SET XACT_ABORT ON
    SET @Mensaje = ''

    IF dbo.fn_TienePermiso(@IdUsuario, N'PLAN_GESTIONAR') = 0
    BEGIN
        SET @Mensaje = N'No tenés permiso para esta operación.'
        RETURN
    END

    IF EXISTS (SELECT 1 FROM dbo.plan_membresia WHERE nombre = @Nombre)
    BEGIN
        SET @Mensaje = N'Ya existe un plan con ese nombre.'
        RETURN
    END

    BEGIN TRANSACTION
        INSERT INTO dbo.plan_membresia (nombre, precio, duracion_dias, estado)
        VALUES (@Nombre, @Precio, @DuracionDias, @Estado)

        INSERT INTO dbo.plan_historial (id_plan, nombre, precio, duracion_dias, estado, id_usuario)
        VALUES (SCOPE_IDENTITY(), @Nombre, @Precio, @DuracionDias, @Estado, @IdUsuario)
    COMMIT
END
GO

-- Editar un plan NO modifica las cuotas ya generadas: cada una guarda su importe y duración.
CREATE OR ALTER PROCEDURE dbo.SP_EditarPlan
    @IdPlan        INT,
    @Nombre        NVARCHAR(60),
    @Precio        DECIMAL(10,2),
    @DuracionDias  INT,
    @Estado        BIT,
    @IdUsuario     INT,
    @Mensaje       NVARCHAR(500) OUTPUT
AS
BEGIN
    SET NOCOUNT ON
    SET XACT_ABORT ON
    SET @Mensaje = ''

    IF dbo.fn_TienePermiso(@IdUsuario, N'PLAN_GESTIONAR') = 0
    BEGIN
        SET @Mensaje = N'No tenés permiso para esta operación.'
        RETURN
    END

    IF EXISTS (SELECT 1 FROM dbo.plan_membresia WHERE nombre = @Nombre AND id_plan <> @IdPlan)
    BEGIN
        SET @Mensaje = N'Ya existe un plan con ese nombre.'
        RETURN
    END

    BEGIN TRANSACTION
        -- Solo se guarda historial si algo cambia.
        INSERT INTO dbo.plan_historial (id_plan, nombre, precio, duracion_dias, estado, id_usuario)
        SELECT id_plan, @Nombre, @Precio, @DuracionDias, @Estado, @IdUsuario
        FROM dbo.plan_membresia
        WHERE id_plan = @IdPlan
          AND (nombre <> @Nombre OR precio <> @Precio OR duracion_dias <> @DuracionDias OR estado <> @Estado)

        UPDATE dbo.plan_membresia
        SET nombre = @Nombre, precio = @Precio, duracion_dias = @DuracionDias, estado = @Estado
        WHERE id_plan = @IdPlan
    COMMIT
END
GO

-- ===================================================================== SOCIOS
CREATE OR ALTER PROCEDURE dbo.SP_ListarSocios
    @Texto NVARCHAR(100)
AS
BEGIN
    SELECT *
    FROM dbo.vw_socio_estado
    WHERE dni LIKE '%' + @Texto + '%' OR nombre LIKE '%' + @Texto + '%' OR apellido LIKE '%' + @Texto + '%'
    ORDER BY apellido, nombre
END
GO

CREATE OR ALTER PROCEDURE dbo.SP_ObtenerSocioPorId
    @IdSocio INT
AS
BEGIN
    SELECT * FROM dbo.vw_socio_estado WHERE id_socio = @IdSocio
END
GO

CREATE OR ALTER PROCEDURE dbo.SP_ObtenerSocioPorDni
    @Dni NVARCHAR(8)
AS
BEGIN
    SELECT * FROM dbo.vw_socio_estado WHERE dni = @Dni
END
GO

CREATE OR ALTER PROCEDURE dbo.SP_RegistrarSocio
    @Dni       NVARCHAR(8),
    @Nombre    NVARCHAR(60),
    @Apellido  NVARCHAR(60),
    @Telefono  NVARCHAR(20),
    @Email     NVARCHAR(100),
    @IdPlan    INT,
    @IdUsuario INT,
    @Mensaje   NVARCHAR(500) OUTPUT
AS
BEGIN
    SET NOCOUNT ON
    SET XACT_ABORT ON
    SET @Mensaje = ''

    IF dbo.fn_TienePermiso(@IdUsuario, N'SOCIO_GUARDAR') = 0
    BEGIN
        SET @Mensaje = N'No tenés permiso para esta operación.'
        RETURN
    END

    IF EXISTS (SELECT 1 FROM dbo.socio WHERE dni = @Dni)
    BEGIN
        SET @Mensaje = N'Ya existe un socio con ese DNI.'
        RETURN
    END

    IF NOT EXISTS (SELECT 1 FROM dbo.plan_membresia WHERE id_plan = @IdPlan AND estado = 1)
    BEGIN
        SET @Mensaje = N'El plan elegido está dado de baja.'
        RETURN
    END

    BEGIN TRANSACTION
        INSERT INTO dbo.socio (dni, nombre, apellido, telefono, email, fecha_alta, estado)
        VALUES (@Dni, @Nombre, @Apellido, @Telefono, @Email, CAST(GETDATE() AS DATE), 1)

        DECLARE @IdSocio INT = SCOPE_IDENTITY()

        INSERT INTO dbo.membresia (id_socio, id_plan, fecha_inicio, id_usuario)
        VALUES (@IdSocio, @IdPlan, CAST(GETDATE() AS DATE), @IdUsuario)

        INSERT INTO dbo.socio_historial (id_socio, detalle, id_usuario)
        VALUES (@IdSocio, N'Alta de socio', @IdUsuario)
    COMMIT
END
GO

-- No cambia el estado del socio (eso es SP_CambiarEstadoSocio, con otro permiso).
-- CAMBIO DE PLAN: se cierra la membresía actual y se abre otra. Las cuotas ya iniciadas o con pagos
-- se respetan; el plan nuevo se aplica desde la próxima cuota que se genere.
CREATE OR ALTER PROCEDURE dbo.SP_EditarSocio
    @IdSocio   INT,
    @Dni       NVARCHAR(8),
    @Nombre    NVARCHAR(60),
    @Apellido  NVARCHAR(60),
    @Telefono  NVARCHAR(20),
    @Email     NVARCHAR(100),
    @IdPlan    INT,
    @IdUsuario INT,
    @Mensaje   NVARCHAR(500) OUTPUT
AS
BEGIN
    SET NOCOUNT ON
    SET XACT_ABORT ON
    SET @Mensaje = ''

    IF dbo.fn_TienePermiso(@IdUsuario, N'SOCIO_GUARDAR') = 0
    BEGIN
        SET @Mensaje = N'No tenés permiso para esta operación.'
        RETURN
    END

    IF EXISTS (SELECT 1 FROM dbo.socio WHERE dni = @Dni AND id_socio <> @IdSocio)
    BEGIN
        SET @Mensaje = N'Ya existe un socio con ese DNI.'
        RETURN
    END

    DECLARE @PlanActual INT =
        (SELECT id_plan FROM dbo.membresia WHERE id_socio = @IdSocio AND fecha_fin IS NULL)

    -- El plan solo se exige activo si se está cambiando.
    IF @IdPlan <> @PlanActual
       AND NOT EXISTS (SELECT 1 FROM dbo.plan_membresia WHERE id_plan = @IdPlan AND estado = 1)
    BEGIN
        SET @Mensaje = N'El plan elegido está dado de baja.'
        RETURN
    END

    BEGIN TRANSACTION
        -- Se anota el valor anterior y el nuevo de cada dato que cambia.
        DECLARE @Cambios NVARCHAR(600)
        SELECT @Cambios = CONCAT(
            CASE WHEN dni <> @Dni THEN CONCAT(N'DNI: ', dni, N' -> ', @Dni, N'; ') END,
            CASE WHEN nombre <> @Nombre THEN CONCAT(N'Nombre: ', nombre, N' -> ', @Nombre, N'; ') END,
            CASE WHEN apellido <> @Apellido THEN CONCAT(N'Apellido: ', apellido, N' -> ', @Apellido, N'; ') END,
            CASE WHEN ISNULL(telefono, N'') <> ISNULL(@Telefono, N'') THEN CONCAT(N'Teléfono: ', telefono, N' -> ', @Telefono, N'; ') END,
            CASE WHEN ISNULL(email, N'') <> ISNULL(@Email, N'') THEN CONCAT(N'Email: ', email, N' -> ', @Email, N'; ') END)
        FROM dbo.socio WHERE id_socio = @IdSocio

        IF @Cambios <> N''
            INSERT INTO dbo.socio_historial (id_socio, detalle, id_usuario)
            VALUES (@IdSocio, @Cambios, @IdUsuario)

        UPDATE dbo.socio
        SET dni = @Dni, nombre = @Nombre, apellido = @Apellido, telefono = @Telefono, email = @Email
        WHERE id_socio = @IdSocio

        IF @IdPlan <> @PlanActual
        BEGIN
            -- Las cuotas futuras sin ningún pago eran del plan anterior: se anulan.
            UPDATE c
            SET fecha_anulacion = GETDATE(), id_usuario_anulacion = @IdUsuario,
                motivo_anulacion = N'Cambio de plan'
            FROM dbo.cuota c
            INNER JOIN dbo.membresia m ON m.id_membresia = c.id_membresia
            WHERE m.id_socio = @IdSocio AND c.fecha_anulacion IS NULL
              AND c.fecha_desde > CAST(GETDATE() AS DATE)
              AND NOT EXISTS (SELECT 1 FROM dbo.pago g WHERE g.id_cuota = c.id_cuota)

            UPDATE dbo.membresia SET fecha_fin = CAST(GETDATE() AS DATE)
            WHERE id_socio = @IdSocio AND fecha_fin IS NULL

            INSERT INTO dbo.membresia (id_socio, id_plan, fecha_inicio, id_usuario)
            VALUES (@IdSocio, @IdPlan, CAST(GETDATE() AS DATE), @IdUsuario)
        END
    COMMIT
END
GO

-- Baja o reactivación: solo cambia el campo estado, el socio no se borra.
CREATE OR ALTER PROCEDURE dbo.SP_CambiarEstadoSocio
    @IdSocio   INT,
    @Estado    BIT,
    @IdUsuario INT,
    @Mensaje   NVARCHAR(500) OUTPUT
AS
BEGIN
    SET @Mensaje = ''

    IF dbo.fn_TienePermiso(@IdUsuario, N'SOCIO_BAJA') = 0
    BEGIN
        SET @Mensaje = N'No tenés permiso para esta operación.'
        RETURN
    END

    SET XACT_ABORT ON
    BEGIN TRANSACTION
        INSERT INTO dbo.socio_historial (id_socio, detalle, id_usuario)
        SELECT id_socio, CASE WHEN @Estado = 1 THEN N'Reactivación' ELSE N'Baja' END, @IdUsuario
        FROM dbo.socio WHERE id_socio = @IdSocio AND estado <> @Estado

        UPDATE dbo.socio SET estado = @Estado WHERE id_socio = @IdSocio
    COMMIT
END
GO

-- Historial de membresías (planes) de un socio.
CREATE OR ALTER PROCEDURE dbo.SP_ListarMembresiasSocio
    @IdSocio INT
AS
BEGIN
    SELECT p.nombre AS nombre_plan, m.fecha_inicio, m.fecha_fin, u.nombre_completo AS asignada_por
    FROM dbo.membresia m
    INNER JOIN dbo.plan_membresia p ON p.id_plan = m.id_plan
    INNER JOIN dbo.usuario u ON u.id_usuario = m.id_usuario
    WHERE m.id_socio = @IdSocio
    ORDER BY m.id_membresia DESC
END
GO

-- ===================================================================== CUOTAS Y PAGOS
-- Genera la próxima cuota (queda Pendiente). Con vigencia: empieza al día siguiente. Si no: hoy.
CREATE OR ALTER PROCEDURE dbo.SP_GenerarCuota
    @IdSocio   INT,
    @IdUsuario INT,
    @Mensaje   NVARCHAR(500) OUTPUT
AS
BEGIN
    SET NOCOUNT ON
    SET XACT_ABORT ON
    SET @Mensaje = ''

    IF dbo.fn_TienePermiso(@IdUsuario, N'PAGO_REGISTRAR') = 0
    BEGIN
        SET @Mensaje = N'No tenés permiso para esta operación.'
        RETURN
    END

    DECLARE @Hoy DATE = CAST(GETDATE() AS DATE)
    DECLARE @IdMembresia INT, @Importe DECIMAL(10,2), @Duracion INT, @PlanActivo BIT, @Desde DATE

    BEGIN TRANSACTION
        -- El bloqueo del socio evita que dos puestos generen la misma cuota a la vez.
        IF NOT EXISTS (SELECT 1 FROM dbo.socio WITH (UPDLOCK, HOLDLOCK) WHERE id_socio = @IdSocio AND estado = 1)
            SET @Mensaje = N'El socio no existe o está dado de baja.'

        SELECT @IdMembresia = m.id_membresia, @Importe = p.precio, @Duracion = p.duracion_dias, @PlanActivo = p.estado
        FROM dbo.membresia m
        INNER JOIN dbo.plan_membresia p ON p.id_plan = m.id_plan
        WHERE m.id_socio = @IdSocio AND m.fecha_fin IS NULL

        IF @Mensaje = '' AND @PlanActivo = 0
            SET @Mensaje = N'El plan del socio está dado de baja: asignale otro plan.'

        IF @Mensaje = '' AND EXISTS (SELECT 1 FROM dbo.vw_cuota WHERE id_socio = @IdSocio AND saldo > 0)
            SET @Mensaje = N'El socio ya tiene una cuota con saldo pendiente.'

        IF @Mensaje = '' AND EXISTS (SELECT 1 FROM dbo.vw_cuota
                                     WHERE id_socio = @IdSocio AND estado_pago <> N'Anulada' AND fecha_desde > @Hoy)
            SET @Mensaje = N'El próximo período ya está generado.'

        IF @Mensaje = ''
        BEGIN
            SELECT @Desde = DATEADD(DAY, 1, MAX(fecha_hasta))
            FROM dbo.vw_cuota
            WHERE id_socio = @IdSocio AND estado_pago <> N'Anulada'

            IF @Desde IS NULL OR @Desde < @Hoy SET @Desde = @Hoy

            INSERT INTO dbo.cuota (id_membresia, fecha_generacion, fecha_desde, fecha_hasta, duracion_dias, importe, id_usuario)
            VALUES (@IdMembresia, GETDATE(), @Desde, DATEADD(DAY, @Duracion - 1, @Desde), @Duracion, @Importe, @IdUsuario)
        END
    COMMIT
END
GO

-- Registra un pago total o parcial de una cuota.
CREATE OR ALTER PROCEDURE dbo.SP_RegistrarPago
    @IdCuota   INT,
    @Monto     DECIMAL(10,2),
    @MedioPago NVARCHAR(20),
    @IdUsuario INT,
    @Mensaje   NVARCHAR(500) OUTPUT
AS
BEGIN
    SET NOCOUNT ON
    SET XACT_ABORT ON
    SET @Mensaje = ''

    IF dbo.fn_TienePermiso(@IdUsuario, N'PAGO_REGISTRAR') = 0
    BEGIN
        SET @Mensaje = N'No tenés permiso para esta operación.'
        RETURN
    END

    DECLARE @Saldo DECIMAL(10,2), @SocioActivo BIT

    BEGIN TRANSACTION
        IF NOT EXISTS (SELECT 1 FROM dbo.cuota WITH (UPDLOCK, HOLDLOCK) WHERE id_cuota = @IdCuota)
            SET @Mensaje = N'La cuota no existe.'

        SELECT @Saldo = c.saldo, @SocioActivo = s.estado
        FROM dbo.vw_cuota c
        INNER JOIN dbo.socio s ON s.id_socio = c.id_socio
        WHERE c.id_cuota = @IdCuota

        IF @Mensaje = '' AND @SocioActivo = 0
            SET @Mensaje = N'El socio está dado de baja.'
        IF @Mensaje = '' AND @Saldo <= 0
            SET @Mensaje = N'La cuota no tiene saldo pendiente.'
        IF @Mensaje = '' AND (@Monto <= 0 OR @Monto > @Saldo)
            SET @Mensaje = N'El monto debe ser mayor a cero y no superar el saldo.'

        -- Control de duplicados: mismo pago repetido en menos de un minuto.
        IF @Mensaje = '' AND EXISTS (SELECT 1 FROM dbo.pago
                                     WHERE id_cuota = @IdCuota AND monto = @Monto AND medio_pago = @MedioPago
                                       AND fecha_pago > DATEADD(SECOND, -60, GETDATE()))
            SET @Mensaje = N'Ese pago ya se registró hace instantes. Revisá el historial.'

        IF @Mensaje = ''
            INSERT INTO dbo.pago (id_cuota, fecha_pago, monto, medio_pago, id_usuario)
            VALUES (@IdCuota, GETDATE(), @Monto, @MedioPago, @IdUsuario)
    COMMIT
END
GO

-- Anula una cuota que no tenga pagos. No se borra: queda quién, cuándo y por qué.
CREATE OR ALTER PROCEDURE dbo.SP_AnularCuota
    @IdCuota   INT,
    @Motivo    NVARCHAR(150),
    @IdUsuario INT,
    @Mensaje   NVARCHAR(500) OUTPUT
AS
BEGIN
    SET NOCOUNT ON
    SET @Mensaje = ''

    IF dbo.fn_TienePermiso(@IdUsuario, N'CUOTA_ANULAR') = 0
    BEGIN
        SET @Mensaje = N'No tenés permiso para esta operación.'
        RETURN
    END

    IF LTRIM(RTRIM(ISNULL(@Motivo, N''))) = N''
    BEGIN
        SET @Mensaje = N'Ingresá el motivo de la anulación.'
        RETURN
    END

    UPDATE dbo.cuota
    SET fecha_anulacion = GETDATE(), id_usuario_anulacion = @IdUsuario, motivo_anulacion = @Motivo
    WHERE id_cuota = @IdCuota AND fecha_anulacion IS NULL
      AND NOT EXISTS (SELECT 1 FROM dbo.pago WHERE id_cuota = @IdCuota)

    IF @@ROWCOUNT = 0
        SET @Mensaje = N'Solo se puede anular una cuota sin pagos y no anulada.'
END
GO

CREATE OR ALTER PROCEDURE dbo.SP_ListarCuotasSocio
    @IdSocio INT
AS
BEGIN
    SELECT c.id_cuota, c.nombre_plan, c.fecha_desde, c.fecha_hasta, c.importe, c.pagado, c.saldo, c.estado_pago,
           STUFF((SELECT N', ' + g.medio_pago + N' $' + CONVERT(NVARCHAR(20), g.monto)
                  FROM dbo.pago g WHERE g.id_cuota = c.id_cuota ORDER BY g.id_pago
                  FOR XML PATH(''), TYPE).value('.', 'NVARCHAR(MAX)'), 1, 2, N'') AS detalle_pagos
    FROM dbo.vw_cuota c
    WHERE c.id_socio = @IdSocio
    ORDER BY c.fecha_desde DESC, c.id_cuota DESC
END
GO

-- ===================================================================== ASISTENCIAS
CREATE OR ALTER PROCEDURE dbo.SP_RegistrarAsistencia
    @IdSocio    INT,
    @Permitido  BIT,
    @Motivo     NVARCHAR(150),
    @IdUsuario  INT
AS
BEGIN
    IF dbo.fn_TienePermiso(@IdUsuario, N'INGRESO_REGISTRAR') = 0
        THROW 50004, N'No tenés permiso para registrar ingresos.', 1;

    INSERT INTO dbo.asistencia (id_socio, fecha_hora, permitido, motivo, id_usuario)
    VALUES (@IdSocio, GETDATE(), @Permitido, @Motivo, @IdUsuario)
END
GO

CREATE OR ALTER PROCEDURE dbo.SP_ListarAsistenciasHoy
AS
BEGIN
    SELECT CONVERT(VARCHAR(5), a.fecha_hora, 108) AS hora,
           s.dni,
           s.apellido + ', ' + s.nombre AS socio,
           CASE WHEN a.permitido = 1 THEN 'Permitido' ELSE 'Denegado' END AS resultado,
           a.motivo
    FROM dbo.asistencia a
    INNER JOIN dbo.socio s ON s.id_socio = a.id_socio
    WHERE CAST(a.fecha_hora AS DATE) = CAST(GETDATE() AS DATE)
    ORDER BY a.fecha_hora DESC
END
GO

-- ===================================================================== DASHBOARD
-- Devuelve UNA fila con los cinco números de las tarjetas.
CREATE OR ALTER PROCEDURE dbo.SP_ResumenDashboard
AS
BEGIN
    SELECT
        (SELECT COUNT(*) FROM dbo.socio WHERE estado = 1) AS socios_activos,
        (SELECT COUNT(*) FROM dbo.vw_socio_estado WHERE estado = 1 AND estado_cuota = N'Al día') AS socios_al_dia,
        (SELECT COUNT(*) FROM dbo.vw_socio_estado WHERE estado = 1 AND estado_cuota <> N'Al día') AS morosos,
        (SELECT COALESCE(SUM(monto), 0) FROM dbo.pago
          WHERE MONTH(fecha_pago) = MONTH(GETDATE()) AND YEAR(fecha_pago) = YEAR(GETDATE())) AS ingresos_mes,
        (SELECT COUNT(*) FROM dbo.asistencia
          WHERE permitido = 1 AND CAST(fecha_hora AS DATE) = CAST(GETDATE() AS DATE)) AS asistencias_hoy
END
GO

CREATE OR ALTER PROCEDURE dbo.SP_ListarMorosos
AS
BEGIN
    SELECT dni, apellido, nombre, telefono, nombre_plan, ultimo_vencimiento,
           DATEDIFF(DAY, ultimo_vencimiento, GETDATE()) AS dias_atraso
    FROM dbo.vw_socio_estado
    WHERE estado = 1 AND estado_cuota <> N'Al día'
    ORDER BY ultimo_vencimiento, apellido
END
GO

CREATE OR ALTER PROCEDURE dbo.SP_ListarPorVencer
AS
BEGIN
    SELECT dni, apellido, nombre, telefono, nombre_plan, ultimo_vencimiento,
           DATEDIFF(DAY, GETDATE(), ultimo_vencimiento) AS dias_restantes
    FROM dbo.vw_socio_estado
    WHERE estado = 1
      AND ultimo_vencimiento >= CAST(GETDATE() AS DATE)
      AND ultimo_vencimiento <= DATEADD(DAY, 7, CAST(GETDATE() AS DATE))
    ORDER BY ultimo_vencimiento, apellido
END
GO

-- Ingresos permitidos por día de los últimos 7 días (para el gráfico).
CREATE OR ALTER PROCEDURE dbo.SP_IngresosPorDia
AS
BEGIN
    SELECT CAST(fecha_hora AS DATE) AS dia, COUNT(*) AS cantidad
    FROM dbo.asistencia
    WHERE permitido = 1 AND fecha_hora >= DATEADD(DAY, -6, CAST(GETDATE() AS DATE))
    GROUP BY CAST(fecha_hora AS DATE)
    ORDER BY dia
END
GO

-- ===================================================================== AUDITORÍA
-- Une en una sola lista todo lo que quedó registrado: qué, cuándo, sobre quién y qué usuario.
CREATE OR ALTER PROCEDURE dbo.SP_ListarAuditoria
    @IdUsuario INT,
    @Desde     DATE,
    @Hasta     DATE,
    @Dni       NVARCHAR(8),     -- '' = todos
    @Tipo      NVARCHAR(20)     -- '' = todos
AS
BEGIN
    SET NOCOUNT ON
    IF dbo.fn_TienePermiso(@IdUsuario, N'AUDITORIA_VER') = 0
        THROW 50006, N'No tenés permiso para ver la auditoría.', 1;

    SELECT r.fecha, r.tipo, s.dni, s.apellido + N', ' + s.nombre AS socio, r.detalle,
           u.nombre_completo AS usuario
    FROM (
        SELECT h.fecha, CAST(N'Socio' AS NVARCHAR(20)) AS tipo, h.id_socio,
               CAST(h.detalle AS NVARCHAR(700)) AS detalle, h.id_usuario
        FROM dbo.socio_historial h
        UNION ALL
        SELECT m.fecha_registro, N'Membresía', m.id_socio, CONCAT(N'Plan asignado: ', p.nombre), m.id_usuario
        FROM dbo.membresia m
        INNER JOIN dbo.plan_membresia p ON p.id_plan = m.id_plan
        UNION ALL
        SELECT c.fecha_generacion, N'Cuota', m.id_socio,
               CONCAT(N'Cuota generada del ', CONVERT(NVARCHAR(10), c.fecha_desde, 103),
                      N' al ', CONVERT(NVARCHAR(10), c.fecha_hasta, 103), N' por $', c.importe), c.id_usuario
        FROM dbo.cuota c
        INNER JOIN dbo.membresia m ON m.id_membresia = c.id_membresia
        UNION ALL
        SELECT c.fecha_anulacion, N'Anulación', m.id_socio,
               CONCAT(N'Cuota del ', CONVERT(NVARCHAR(10), c.fecha_desde, 103), N' anulada. Motivo: ', c.motivo_anulacion),
               c.id_usuario_anulacion
        FROM dbo.cuota c
        INNER JOIN dbo.membresia m ON m.id_membresia = c.id_membresia
        WHERE c.fecha_anulacion IS NOT NULL
        UNION ALL
        SELECT g.fecha_pago, N'Pago', m.id_socio, CONCAT(N'Pago de $', g.monto, N' en ', g.medio_pago), g.id_usuario
        FROM dbo.pago g
        INNER JOIN dbo.cuota c ON c.id_cuota = g.id_cuota
        INNER JOIN dbo.membresia m ON m.id_membresia = c.id_membresia
        UNION ALL
        SELECT h.fecha_cambio, N'Plan', NULL,
               CONCAT(h.nombre, N': $', h.precio, N', ', h.duracion_dias, N' días, ',
                      CASE WHEN h.estado = 1 THEN N'activo' ELSE N'baja' END), h.id_usuario
        FROM dbo.plan_historial h
        UNION ALL
        SELECT a.fecha_hora, N'Ingreso', a.id_socio,
               CONCAT(CASE WHEN a.permitido = 1 THEN N'Permitido. ' ELSE N'Denegado. ' END, a.motivo), a.id_usuario
        FROM dbo.asistencia a
    ) AS r
    INNER JOIN dbo.usuario u ON u.id_usuario = r.id_usuario
    LEFT JOIN dbo.socio s ON s.id_socio = r.id_socio
    WHERE r.fecha >= @Desde AND r.fecha < DATEADD(DAY, 1, @Hasta)
      AND (@Dni = N'' OR s.dni = @Dni)
      AND (@Tipo = N'' OR r.tipo = @Tipo)
    ORDER BY r.fecha DESC
END
GO
