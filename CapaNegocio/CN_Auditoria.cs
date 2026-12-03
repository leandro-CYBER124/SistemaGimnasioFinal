using System;
using System.Data;
using CapaDatos;

namespace CapaNegocio
{
    /// <summary>Registro de auditoría. El permiso lo controla el procedimiento almacenado.</summary>
    public class CN_Auditoria
    {
        /// <summary>Opciones del filtro; la primera significa "sin filtrar".</summary>
        public static string[] Tipos = { "Todos", "Socio", "Membresía", "Cuota", "Anulación", "Pago", "Plan", "Ingreso" };

        private CD_Auditoria datosAuditoria = new CD_Auditoria();

        public DataTable Listar(int idUsuario, DateTime desde, DateTime hasta, string dni, string tipo)
        {
            if (tipo == Tipos[0]) tipo = "";
            return datosAuditoria.Listar(idUsuario, desde, hasta, dni.Trim(), tipo);
        }
    }
}
