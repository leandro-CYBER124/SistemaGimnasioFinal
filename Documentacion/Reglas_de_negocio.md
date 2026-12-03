# Reglas de negocio

## Estado del socio y estado de la cuota
Son independientes.
- **Socio:** Activo o Baja (campo `socio.estado`). La baja es lógica.
- **Cuota del socio:** Al día (la cuota de hoy está abonada), Pago parcial, Pendiente, Vencida (ningún período cubre hoy) o Sin cuotas.
- Un socio puede estar Activo y tener la cuota Vencida.

## Membresías y cambio de plan
- La tabla `membresia` guarda cada plan que tuvo el socio, con fecha de inicio y fin.
- Al cambiar de plan se cierra la membresía actual y se abre otra.
- Las cuotas ya iniciadas o con pagos se respetan con sus condiciones. El plan nuevo se aplica desde la próxima cuota que se genere.
- Las cuotas futuras sin pagos se anulan, con motivo «Cambio de plan».
- No hay prorrateo ni devoluciones.

## Cuotas y renovación
- Primero se genera la cuota (queda Pendiente) y después se registran sus pagos.
- Si hay un período vigente, la nueva empieza el día siguiente; si no, empieza hoy.
- Vence a los (duración - 1) días, porque el día de inicio cuenta como el primero.
- Se puede renovar antes del vencimiento, con un solo período por adelantado.
- No se genera una cuota nueva si hay otra con saldo pendiente.
- No se generan cuotas a socios dados de baja ni con un plan dado de baja.

## Pagos
- Una cuota admite varios pagos, parciales y con distintos medios.
- El pago no puede superar el saldo.
- Se rechaza un pago idéntico (misma cuota, monto y medio) repetido en menos de 60 segundos.
- Se puede anular solo una cuota sin pagos, indicando el motivo. No se borra.
- A un socio dado de baja no se le registran pagos.

## Planes
- Cada cuota copia el importe y la duración del plan al generarse. Cambiar un plan no modifica cuotas ya generadas.
- Los cambios de nombre, precio, duración o estado quedan en `plan_historial`.
- Un plan dado de baja no se puede asignar. Quien lo tenía conserva sus cuotas, pero para renovar debe cambiar de plan.

## Condiciones de ingreso (en este orden)
1. El DNI corresponde a un socio. Si no existe, se rechaza y no se guarda (no hay socio al cual asociarlo).
2. El socio está Activo.
3. La cuota cuyo período incluye hoy está totalmente **abonada**. Con pago parcial o pendiente no ingresa.

El último día del período todavía permite el ingreso. Se puede ingresar más de una vez por día. Cada intento de un socio existente queda guardado con su motivo.

## Roles y permisos

| Operación | Permiso | Administrador | Recepcionista |
|---|---|---|---|
| Ver inicio, listados y cuotas | (iniciar sesión) | Sí | Sí |
| Registrar y modificar socios, cambiar plan | SOCIO_GUARDAR | Sí | Sí |
| Dar de baja y reactivar socios | SOCIO_BAJA | Sí | No |
| Crear y modificar planes | PLAN_GESTIONAR | Sí | No |
| Generar cuotas y registrar pagos | PAGO_REGISTRAR | Sí | Sí |
| Anular cuotas | CUOTA_ANULAR | Sí | No |
| Controlar ingresos | INGRESO_REGISTRAR | Sí | Sí |
| Consultar la auditoría | AUDITORIA_VER | Sí | No |

La pantalla oculta lo que no corresponde y, además, cada procedimiento almacenado que modifica datos verifica el permiso con `fn_TienePermiso`.
Alcance: el control confía en el usuario que informa la aplicación; alguien con acceso directo a la base de datos podría saltearlo.

## Auditoría
- Pantalla de solo lectura con fecha, tipo, socio, detalle y usuario; filtra por fechas, tipo y DNI.
- Incluye altas, modificaciones, bajas y reactivaciones de socios, membresías, cuotas, anulaciones, pagos, planes e ingresos.
- No incluye inicios de sesión ni intentos rechazados por falta de permiso. Un ingreso con DNI inexistente no se guarda.
- Los historiales de socios y planes y los pagos no admiten cambios ni borrado (un administrador de la base podría desactivar ese control).

## Socios y planes
- DNI: 7 u 8 números y sin repetir. Nombre y apellido obligatorios.
- Plan: nombre sin repetir, precio y duración mayores a cero.

## Usuarios
- La clave se guarda como hash SHA-256.
