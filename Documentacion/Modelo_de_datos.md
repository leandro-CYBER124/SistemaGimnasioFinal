# Modelo de datos - bd_gimnasio (SQL Server)

## Diagrama relacional

```mermaid
erDiagram
    rol ||--o{ usuario : tiene
    rol ||--o{ rol_permiso : otorga
    permiso ||--o{ rol_permiso : "se asigna en"
    plan_membresia ||--o{ plan_historial : registra
    plan_membresia ||--o{ membresia : "se contrata en"
    socio ||--o{ membresia : "historial"
    socio ||--o{ socio_historial : registra
    usuario ||--o{ socio_historial : realiza
    membresia ||--o{ cuota : genera
    cuota ||--o{ pago : "se paga con"
    socio ||--o{ asistencia : registra
    usuario ||--o{ membresia : asigna
    usuario ||--o{ cuota : "genera o anula"
    usuario ||--o{ pago : cobra
    usuario ||--o{ asistencia : controla
    usuario ||--o{ plan_historial : modifica
```

## Tablas (PK = clave primaria, FK = clave foránea, UQ = único)

| Tabla | Columnas |
|---|---|
| rol | id_rol PK, nombre UQ |
| permiso | id_permiso PK, codigo UQ, descripcion |
| rol_permiso | id_rol PK FK, id_permiso PK FK |
| usuario | id_usuario PK, documento UQ, nombre_completo, clave_hash, id_rol FK, estado, fecha_creacion |
| plan_membresia | id_plan PK, nombre UQ, precio, duracion_dias, estado |
| plan_historial | id_historial PK, id_plan FK, nombre, precio, duracion_dias, estado, fecha_cambio, id_usuario FK |
| socio | id_socio PK, dni UQ, nombre, apellido, telefono, email, fecha_alta, estado |
| membresia | id_membresia PK, id_socio FK, id_plan FK, fecha_inicio, fecha_fin (NULL = actual), id_usuario FK, fecha_registro |
| socio_historial | id_historial PK, id_socio FK, fecha, detalle, id_usuario FK |
| cuota | id_cuota PK, id_membresia FK, fecha_generacion, fecha_desde, fecha_hasta, duracion_dias, importe, id_usuario FK, fecha_anulacion, id_usuario_anulacion FK, motivo_anulacion |
| pago | id_pago PK, id_cuota FK, fecha_pago, monto, medio_pago, id_usuario FK |
| asistencia | id_asistencia PK, id_socio FK, fecha_hora, permitido, motivo, id_usuario FK |

## Restricciones

- `uq_membresia_actual`: un socio tiene una sola membresía actual.
- `tr_cuota_sin_superposicion`: no hay dos cuotas no anuladas de un socio con fechas superpuestas.
- `tr_pago_control`: los pagos no superan el importe ni se cargan en cuotas anuladas.
- `tr_..._inalterable`: no se pueden modificar ni borrar `socio_historial`, `plan_historial` ni `pago`.
- CHECK: precio, importe y monto mayores a cero; duración entre 1 y 730; medio de pago de la lista; fechas coherentes.

## Datos calculados (no se guardan)

- `vw_cuota`: pagado, saldo y estado de cada cuota (Pendiente, Parcial, Abonada, Anulada).
- `vw_socio_estado`: membresía actual, estado del socio y condición de su cuota.
