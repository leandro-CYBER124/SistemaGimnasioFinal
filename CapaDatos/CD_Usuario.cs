using System;
using System.Collections.Generic;
using System.Data;
using CapaEntidad;

namespace CapaDatos
{
    /// <summary>Llama a los procedimientos de usuarios.</summary>
    public class CD_Usuario
    {
        /// <summary>Busca un usuario por documento. Devuelve null si no existe.</summary>
        public Usuario ObtenerPorDocumento(string documento)
        {
            DataTable tabla = Conexion.ObtenerTabla("SP_ObtenerUsuario",
                Conexion.Parametro("@Documento", documento));

            if (tabla.Rows.Count == 0) return null;

            DataRow fila = tabla.Rows[0];
            Usuario usuario = new Usuario();
            usuario.IdUsuario = Convert.ToInt32(fila["id_usuario"]);
            usuario.Documento = Convert.ToString(fila["documento"]);
            usuario.NombreCompleto = Convert.ToString(fila["nombre_completo"]);
            usuario.ClaveHash = Convert.ToString(fila["clave_hash"]);
            usuario.Rol = Convert.ToString(fila["rol"]);
            usuario.Estado = Convert.ToBoolean(fila["estado"]);
            return usuario;
        }

        /// <summary>Códigos de las operaciones que puede hacer el usuario según su rol.</summary>
        public List<string> ListarPermisos(int idUsuario)
        {
            DataTable tabla = Conexion.ObtenerTabla("SP_ListarPermisos",
                Conexion.Parametro("@IdUsuario", idUsuario));

            List<string> permisos = new List<string>();
            foreach (DataRow fila in tabla.Rows)
                permisos.Add(Convert.ToString(fila["codigo"]));
            return permisos;
        }
    }
}
