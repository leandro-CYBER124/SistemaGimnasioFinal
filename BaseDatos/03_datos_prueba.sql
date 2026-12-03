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
