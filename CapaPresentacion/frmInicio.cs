using System;
using System.Data;
using System.Windows.Forms;
using CapaEntidad;
using CapaNegocio;

namespace CapaPresentacion
{
    /// <summary>Pantalla 2: inicio con el resumen del gimnasio. El diseño está en frmInicio.Designer.cs.</summary>
    public partial class frmInicio : Form
    {
        private CN_Dashboard negocioDashboard = new CN_Dashboard();

        public frmInicio()
        {
            InitializeComponent();
        }

        /// <summary>Se ejecuta una vez, justo antes de mostrar la pantalla.</summary>
        private void frmInicio_Load(object sender, EventArgs e)
        {
            if (DesignMode) return; // el diseñador de Visual Studio también ejecuta este código: ahí no hay sesión

            lblUsuario.Text = "Usuario: " + Sesion.Usuario.NombreCompleto + " (" + Sesion.Usuario.Rol + ")";
            btnAuditoria.Visible = Sesion.Puede("AUDITORIA_VER");
            ActualizarDashboard();
        }

        private void btnSocios_Click(object sender, EventArgs e)
        {
            frmSocios pantallaSocios = new frmSocios();
            pantallaSocios.ShowDialog();   // espera a que se cierre
            ActualizarDashboard();         // y recalcula los números
        }

        private void btnCuotas_Click(object sender, EventArgs e)
        {
            frmCuotas pantallaCuotas = new frmCuotas();
            pantallaCuotas.ShowDialog();
            ActualizarDashboard();
        }

        private void btnAuditoria_Click(object sender, EventArgs e)
        {
            frmAuditoria pantallaAuditoria = new frmAuditoria();
            pantallaAuditoria.ShowDialog();
        }

        private void btnActualizar_Click(object sender, EventArgs e)
        {
            ActualizarDashboard();
        }

        private void btnCerrarSesion_Click(object sender, EventArgs e)
        {
            Sesion.CerroSesion = true;
            Close();
        }

        /// <summary>Vuelve a leer la base y completa los números y las listas.</summary>
        private void ActualizarDashboard()
        {
            try
            {
                // Números del resumen
                ResumenDashboard resumen = negocioDashboard.Resumen();
                lblValActivos.Text = resumen.SociosActivos.ToString();
                lblValAlDia.Text = resumen.SociosAlDia.ToString();
                lblValMorosos.Text = resumen.Morosos.ToString();
                lblValIngresos.Text = resumen.IngresosMes.ToString("C0"); // "C0" = moneda sin decimales
                lblValHoy.Text = resumen.AsistenciasHoy.ToString();

                // Ingresos permitidos de los últimos 7 días
                lvIngresosPorDia.Items.Clear();
                DataTable ingresosPorDia = negocioDashboard.IngresosPorDia();
                foreach (DataRow fila in ingresosPorDia.Rows)
                {
                    ListViewItem item = new ListViewItem(FechaCorta(fila["dia"]));
                    item.SubItems.Add(fila["cantidad"].ToString());
                    lvIngresosPorDia.Items.Add(item);
                }

                // Lista de morosos
                lvMorosos.Items.Clear();
                DataTable morosos = negocioDashboard.ListarMorosos();
                foreach (DataRow fila in morosos.Rows)
                {
                    ListViewItem item = new ListViewItem(fila["dni"].ToString());
                    item.SubItems.Add(fila["apellido"].ToString());
                    item.SubItems.Add(fila["nombre"].ToString());
                    item.SubItems.Add(fila["telefono"].ToString());
                    item.SubItems.Add(fila["nombre_plan"].ToString());
                    item.SubItems.Add(FechaCorta(fila["ultimo_vencimiento"]));
                    item.SubItems.Add(fila["dias_atraso"].ToString());
                    lvMorosos.Items.Add(item);
                }
                tabMorosos.Text = "Morosos (" + morosos.Rows.Count + ")";

                // Lista de cuotas que vencen en los próximos 7 días
                lvPorVencer.Items.Clear();
                DataTable porVencer = negocioDashboard.ListarPorVencer();
                foreach (DataRow fila in porVencer.Rows)
                {
                    ListViewItem item = new ListViewItem(fila["dni"].ToString());
                    item.SubItems.Add(fila["apellido"].ToString());
                    item.SubItems.Add(fila["nombre"].ToString());
                    item.SubItems.Add(fila["telefono"].ToString());
                    item.SubItems.Add(fila["nombre_plan"].ToString());
                    item.SubItems.Add(FechaCorta(fila["ultimo_vencimiento"]));
                    item.SubItems.Add(fila["dias_restantes"].ToString());
                    lvPorVencer.Items.Add(item);
                }
                tabPorVencer.Text = "Vencen en 7 días (" + porVencer.Rows.Count + ")";
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        /// <summary>Convierte una fecha de la base a texto. Si viene vacía (null) devuelve "".</summary>
        private string FechaCorta(object valor)
        {
            if (valor == null || valor == DBNull.Value) return "";
            return Convert.ToDateTime(valor).ToString("dd/MM/yyyy");
        }

        private void MostrarError(Exception excepcion)
        {
            MessageBox.Show("Ocurrió un error al usar la base de datos:\n\n" + excepcion.Message,
                            "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
    }
}
