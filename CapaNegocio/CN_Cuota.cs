using System.Data;
using CapaDatos;

namespace CapaNegocio
{
    /// <summary>
    /// Cuotas y pagos. Las reglas (períodos, saldo, duplicados, permisos) se controlan en los
    /// procedimientos almacenados, dentro de una transacción, para que no se puedan saltear.
    /// </summary>
    public class CN_Cuota
    {
        /// <summary>Medios de pago disponibles (deben coincidir con la restricción ck_pago_medio).</summary>
        public static string[] MediosDePago = { "Efectivo", "Transferencia", "Tarjeta", "Mercado Pago" };

        private CD_Cuota datosCuota = new CD_Cuota();

        public string Generar(int idSocio, int idUsuario)
        {
            return datosCuota.Generar(idSocio, idUsuario);
        }

        public string RegistrarPago(int idCuota, decimal monto, string medioDePago, int idUsuario)
        {
            if (monto <= 0) return "El monto debe ser mayor a cero.";
            return datosCuota.RegistrarPago(idCuota, monto, medioDePago, idUsuario);
        }

        public string Anular(int idCuota, string motivo, int idUsuario)
        {
            if (motivo.Trim() == "") return "Ingresá el motivo de la anulación.";
            return datosCuota.Anular(idCuota, motivo.Trim(), idUsuario);
        }

        public DataTable ListarPorSocio(int idSocio)
        {
            return datosCuota.ListarPorSocio(idSocio);
        }
    }
}
