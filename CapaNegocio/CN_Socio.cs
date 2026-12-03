using System.Data;
using CapaDatos;
using CapaEntidad;

namespace CapaNegocio
{
    /// <summary>Reglas de los socios.</summary>
    public class CN_Socio
    {
        private CD_Socio datosSocio = new CD_Socio();

        public DataTable Listar(string textoABuscar)
        {
            return datosSocio.Listar(textoABuscar.Trim());
        }

        public Socio ObtenerPorId(int idSocio)
        {
            return datosSocio.ObtenerPorId(idSocio);
        }

        public Socio ObtenerPorDni(string dni)
        {
            return datosSocio.ObtenerPorDni(dni.Trim());
        }

        /// <summary>
        /// Valida y guarda el socio. Devuelve el mensaje de error, o "" si se guardó bien.
        /// Por qué devuelve un texto: así la pantalla solo muestra el mensaje, sin decidir nada.
        /// </summary>
        public string Guardar(Socio socio, int idUsuario)
        {
            socio.Dni = socio.Dni.Trim();
            socio.Nombre = socio.Nombre.Trim();
            socio.Apellido = socio.Apellido.Trim();
            socio.Telefono = socio.Telefono.Trim();
            socio.Email = socio.Email.Trim();

            if (DniEsValido(socio.Dni) == false) return "El DNI debe tener 7 u 8 números.";
            if (socio.Nombre == "") return "Ingresá el nombre.";
            if (socio.Apellido == "") return "Ingresá el apellido.";
            if (socio.Telefono == "") return "Ingresá el teléfono.";
            if (TelefonoEsValido(socio.Telefono) == false) return "El teléfono debe tener entre 8 y 15 números.";
            // El email es opcional (la columna admite NULL), pero si se escribe tiene que ser válido.
            if (socio.Email != "" && EmailEsValido(socio.Email) == false) return "El email no es válido (ejemplo: nombre@correo.com).";
            if (socio.IdPlan == 0) return "Elegí un plan.";

            // Socio nuevo (IdSocio = 0): se registra. Socio existente: se edita.
            // DNI repetido, plan dado de baja y permisos los controla el procedimiento almacenado.
            if (socio.IdSocio == 0) return datosSocio.Registrar(socio, idUsuario);
            return datosSocio.Editar(socio, idUsuario);
        }

        public string CambiarEstado(int idSocio, bool nuevoEstado, int idUsuario)
        {
            return datosSocio.CambiarEstado(idSocio, nuevoEstado, idUsuario);
        }

        /// <summary>Un teléfono es válido si tiene entre 8 y 15 caracteres y todos son dígitos.</summary>
        private bool TelefonoEsValido(string telefono)
        {
            if (telefono.Length < 8 || telefono.Length > 15) return false;

            foreach (char caracter in telefono)
            {
                if (char.IsDigit(caracter) == false) return false;
            }
            return true;
        }

        /// <summary>
        /// Un email es válido si no tiene espacios, tiene una sola arroba que no está al principio
        /// y después de la arroba hay un punto con texto antes y después (ej.: nombre@correo.com).
        /// </summary>
        private bool EmailEsValido(string email)
        {
            if (email.Contains(" ")) return false;

            int posicionArroba = email.IndexOf('@');
            if (posicionArroba < 1) return false;                       // no hay arroba o está al principio
            if (email.IndexOf('@', posicionArroba + 1) != -1) return false; // hay más de una arroba

            string dominio = email.Substring(posicionArroba + 1);
            int posicionPunto = dominio.LastIndexOf('.');
            if (posicionPunto < 1) return false;                        // no hay punto o está pegado a la arroba
            if (posicionPunto == dominio.Length - 1) return false;      // termina en punto
            return true;
        }

        /// <summary>Un DNI es válido si tiene 7 u 8 caracteres y todos son dígitos.</summary>
        private bool DniEsValido(string dni)
        {
            if (dni.Length < 7 || dni.Length > 8) return false;

            foreach (char caracter in dni)
            {
                if (char.IsDigit(caracter) == false) return false;
            }
            return true;
        }
    }
}
