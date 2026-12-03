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
