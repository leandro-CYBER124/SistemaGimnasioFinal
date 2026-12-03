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
