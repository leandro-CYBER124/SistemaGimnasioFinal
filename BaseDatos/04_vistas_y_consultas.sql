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
