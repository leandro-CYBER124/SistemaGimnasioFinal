using System;
using System.Data;
using System.Data.SqlClient;

namespace CapaDatos
{
    /// <summary>Llama a los procedimientos de cuotas y pagos.</summary>
    public class CD_Cuota
    {
        /// <summary>Genera la próxima cuota del socio. Devuelve "" o el mensaje de error.</summary>
        public string Generar(int idSocio, int idUsuario)
        {
            SqlParameter mensaje = Conexion.ParametroMensaje();

            Conexion.EjecutarProcedimiento("SP_GenerarCuota",
                Conexion.Parametro("@IdSocio", idSocio),
                Conexion.Parametro("@IdUsuario", idUsuario),
                mensaje);

            return Convert.ToString(mensaje.Value);
        }

        /// <summary>Guarda un pago total o parcial. Devuelve "" o el mensaje de error.</summary>
        public string RegistrarPago(int idCuota, decimal monto, string medioDePago, int idUsuario)
        {
            SqlParameter mensaje = Conexion.ParametroMensaje();

            Conexion.EjecutarProcedimiento("SP_RegistrarPago",
                Conexion.Parametro("@IdCuota", idCuota),
                Conexion.Parametro("@Monto", monto),
                Conexion.Parametro("@MedioPago", medioDePago),
                Conexion.Parametro("@IdUsuario", idUsuario),
                mensaje);

            return Convert.ToString(mensaje.Value);
        }

        /// <summary>Anula una cuota sin pagos. Devuelve "" o el mensaje de error.</summary>
        public string Anular(int idCuota, string motivo, int idUsuario)
        {
            SqlParameter mensaje = Conexion.ParametroMensaje();

            Conexion.EjecutarProcedimiento("SP_AnularCuota",
                Conexion.Parametro("@IdCuota", idCuota),
                Conexion.Parametro("@Motivo", motivo),
                Conexion.Parametro("@IdUsuario", idUsuario),
                mensaje);

            return Convert.ToString(mensaje.Value);
        }

        /// <summary>Cuotas de un socio con su saldo y estado, de la más reciente a la más antigua.</summary>
        public DataTable ListarPorSocio(int idSocio)
        {
            return Conexion.ObtenerTabla("SP_ListarCuotasSocio",
                Conexion.Parametro("@IdSocio", idSocio));
        }
    }
}
