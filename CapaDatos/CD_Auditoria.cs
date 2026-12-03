using System;
using System.Data;

namespace CapaDatos
{
    /// <summary>Consulta el registro de auditoría.</summary>
    public class CD_Auditoria
    {
        public DataTable Listar(int idUsuario, DateTime desde, DateTime hasta, string dni, string tipo)
        {
            return Conexion.ObtenerTabla("SP_ListarAuditoria",
                Conexion.Parametro("@IdUsuario", idUsuario),
                Conexion.Parametro("@Desde", desde.Date),
                Conexion.Parametro("@Hasta", hasta.Date),
                Conexion.Parametro("@Dni", dni),
                Conexion.Parametro("@Tipo", tipo));
        }
    }
}
