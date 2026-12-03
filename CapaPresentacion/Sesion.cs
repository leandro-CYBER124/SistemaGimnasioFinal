using CapaEntidad;

namespace CapaPresentacion
{
    /// <summary>Guarda quién inició sesión. Es "static" para que todas las pantallas lo puedan usar.</summary>
    public static class Sesion
    {
        public static Usuario Usuario;
        public static bool CerroSesion;

        /// <summary>
        /// Sirve para mostrar u ocultar controles. El control real lo hace cada procedimiento
        /// almacenado con la función fn_TienePermiso.
        /// </summary>
        public static bool Puede(string permiso)
        {
            return Usuario != null && Usuario.TienePermiso(permiso);
        }
    }
}
