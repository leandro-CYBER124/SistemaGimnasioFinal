# Gym Control - Sistema de gestión de gimnasio (versión básica)

Aplicación de escritorio en **C# (Windows Forms, .NET Framework 4.8)** con base de datos **SQL Server** y **procedimientos almacenados**. Está organizada en 4 capas y tiene 5 pantallas.

## Estructura

```
SistemaGimnasio.sln
├── CapaEntidad        Clases con los datos (Socio, Plan, Usuario...)
├── CapaDatos          Llama a los procedimientos almacenados (clases CD_...)
├── CapaNegocio        Validaciones y reglas (clases CN_...)
├── CapaPresentacion   Las 5 pantallas (formularios)
├── BaseDatos          Scripts SQL (tablas, vistas y procedimientos)
└── Documentacion      Mapa del código, reglas y modelo de datos
```

## Cómo ponerlo a andar

1. En **SSMS** abrí `BaseDatos/00_instalar_todo.sql` y ejecutalo con **F5** (sin texto seleccionado). Crea la base `bd_gimnasio` con tablas, datos de prueba, las vistas y los 24 procedimientos almacenados.
2. Verificá en `CapaPresentacion/app.config` que `Data Source` sea el servidor que usás en SSMS (por defecto `(localdb)\MSSQLLocalDB`).
3. Abrí `SistemaGimnasio.sln` en Visual Studio, dejá **CapaPresentacion** como proyecto de inicio y ejecutá con **F5**.

## Usuarios de prueba

| Rol | Documento | Clave |
|---|---|---|
| Administrador | 10000001 | admin123 |
| Recepcionista | 10000002 | recep123 |

## Las 5 pantallas

1. **Login** (usuarios con roles).
2. **Inicio**: resumen con números, ingresos de los últimos 7 días y listas de morosos y vencimientos.
3. **Socios y planes**: alta y modificación de socios y planes. La pestaña Planes y la baja de socios son solo del administrador.
4. **Cuotas e ingreso**: control de ingreso (cartel verde = puede entrar, rojo = no), generación de cuotas, pagos y anulaciones.
5. **Auditoría** (solo administrador): quién hizo qué y cuándo.

## Ver y editar las pantallas

Cada pantalla tiene dos archivos: `frmX.cs` (qué hace cada botón) y `frmX.Designer.cs` (el diseño). Clic derecho sobre `frmX.cs` > **Ver diseñador** (o `Shift+F7`). Doble clic sobre un botón abre su código.

## Si venís de la versión anterior

El modelo cambió: hay que ejecutar `00_instalar_todo.sql` completo. **Borra los datos cargados** y vuelve a poner los de prueba.

## Si algo falla

- *No se pudo conectar con la base de datos*: SQL Server no está iniciado o el `Data Source` de app.config no coincide con el de SSMS.
- *Cannot open database 'bd_gimnasio'* o *Invalid object name*: falta ejecutar `00_instalar_todo.sql`.
- *Could not find stored procedure 'SP_...'*: falta ejecutar el script `05_procedimientos_almacenados.sql` (o el 00 completo).
- Volver a ejecutar `00_instalar_todo.sql` reinicia todos los datos.
