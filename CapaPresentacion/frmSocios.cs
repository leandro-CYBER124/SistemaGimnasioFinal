using System;
using System.Data;
using System.Windows.Forms;
using CapaEntidad;
using CapaNegocio;

namespace CapaPresentacion
{
    /// <summary>
    /// Pantalla 3: alta, modificación y baja de socios y de planes.
    /// Cada botón se muestra según los permisos del rol. El diseño está en frmSocios.Designer.cs.
    /// </summary>
    public partial class frmSocios : Form
    {
        private CN_Socio negocioSocio = new CN_Socio();
        private CN_Plan negocioPlan = new CN_Plan();

        // El socio y el plan que se están editando. Si es null, se está cargando uno nuevo.
        private Socio socioSeleccionado = null;
        private Plan planSeleccionado = null;

        public frmSocios()
        {
            InitializeComponent();
        }

        private void frmSocios_Load(object sender, EventArgs e)
        {
            if (DesignMode) return;

            // Permisos: se oculta lo que el rol no puede usar (la base de datos igual lo controla).
            if (Sesion.Puede("PLAN_GESTIONAR") == false) tabs.TabPages.Remove(tabPlanes);
            btnGuardarSocio.Visible = Sesion.Puede("SOCIO_GUARDAR");

            try
            {
                cmbPlan.DataSource = negocioPlan.Listar();  // llena el desplegable de planes
                CargarListaDeSocios();
                LimpiarFormularioDeSocio();

                if (Sesion.Puede("PLAN_GESTIONAR"))
                {
                    CargarListaDePlanes();
                    LimpiarFormularioDePlan();
                }
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        // =================================================================== SOCIOS

        private void CargarListaDeSocios()
        {
            DataTable tablaDeSocios = negocioSocio.Listar(txtBuscar.Text);

            lvSocios.Items.Clear();
            foreach (DataRow fila in tablaDeSocios.Rows)
            {
                ListViewItem item = new ListViewItem(fila["dni"].ToString());
                item.SubItems.Add(fila["apellido"].ToString());
                item.SubItems.Add(fila["nombre"].ToString());
                item.SubItems.Add(fila["nombre_plan"].ToString());
                item.SubItems.Add(FechaCorta(fila["ultimo_vencimiento"]));
                item.SubItems.Add(fila["estado_cuota"].ToString());
                item.SubItems.Add(fila["estado_texto"].ToString());
                item.Tag = Convert.ToInt32(fila["id_socio"]);   // el id queda guardado en la fila
                lvSocios.Items.Add(item);
            }
            lblTotal.Text = tablaDeSocios.Rows.Count + " socios";
        }

        /// <summary>Se ejecuta cada vez que cambia el texto del buscador: filtra la lista mientras se escribe.</summary>
        private void txtBuscar_TextChanged(object sender, EventArgs e)
        {
            try
            {
                CargarListaDeSocios();
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        /// <summary>Al elegir una fila, se cargan los datos de ese socio en el formulario.</summary>
        private void lvSocios_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (lvSocios.SelectedItems.Count == 0) return; // no hay ninguna fila elegida

            try
            {
                int idSocio = Convert.ToInt32(lvSocios.SelectedItems[0].Tag);
                socioSeleccionado = negocioSocio.ObtenerPorId(idSocio);

                txtDni.Text = socioSeleccionado.Dni;
                txtNombre.Text = socioSeleccionado.Nombre;
                txtApellido.Text = socioSeleccionado.Apellido;
                txtTelefono.Text = socioSeleccionado.Telefono;
                txtEmail.Text = socioSeleccionado.Email;
                lblCuota.Text = "Socio: " + (socioSeleccionado.Estado ? "Activo" : "Baja") +
                                "  -  Cuota: " + socioSeleccionado.EstadoCuota;

                // Se elige en el desplegable el plan del socio.
                foreach (Plan plan in cmbPlan.Items)
                {
                    if (plan.IdPlan == socioSeleccionado.IdPlan) cmbPlan.SelectedItem = plan;
                }

                btnBaja.Visible = Sesion.Puede("SOCIO_BAJA");
                btnBaja.Text = socioSeleccionado.Estado ? "Dar de baja" : "Reactivar";
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        private void btnNuevoSocio_Click(object sender, EventArgs e)
        {
            LimpiarFormularioDeSocio();
        }

        /// <summary>Deja el formulario vacío para cargar un socio nuevo.</summary>
        private void LimpiarFormularioDeSocio()
        {
            socioSeleccionado = null;
            txtDni.Clear();
            txtNombre.Clear();
            txtApellido.Clear();
            txtTelefono.Clear();
            txtEmail.Clear();
            if (cmbPlan.Items.Count > 0) cmbPlan.SelectedIndex = 0;
            lblCuota.Text = "";
            btnBaja.Visible = false;
            txtDni.Focus();
        }

        private void btnGuardarSocio_Click(object sender, EventArgs e)
        {
            try
            {
                // PASO 1: armar un objeto Socio con lo que hay en el formulario.
                Socio socio = new Socio();
                if (socioSeleccionado != null) socio.IdSocio = socioSeleccionado.IdSocio; // si es nuevo queda en 0
                socio.Dni = txtDni.Text;
                socio.Nombre = txtNombre.Text;
                socio.Apellido = txtApellido.Text;
                socio.Telefono = txtTelefono.Text;
                socio.Email = txtEmail.Text;

                Plan planElegido = cmbPlan.SelectedItem as Plan;
                if (planElegido != null) socio.IdPlan = planElegido.IdPlan;

                // PASO 2: la capa de negocio valida y guarda. Devuelve "" si salió bien o el mensaje de error.
                string mensajeDeError = negocioSocio.Guardar(socio, Sesion.Usuario.IdUsuario);
                if (mensajeDeError != "")
                {
                    MessageBox.Show(mensajeDeError, "Revisá los datos");
                    return;
                }

                // PASO 3: actualizar la lista y dejar el formulario limpio.
                MessageBox.Show("Socio guardado correctamente.");
                CargarListaDeSocios();
                LimpiarFormularioDeSocio();
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        /// <summary>Dar de baja o reactivar: solo se cambia el estado, el socio no se borra.</summary>
        private void btnBaja_Click(object sender, EventArgs e)
        {
            if (socioSeleccionado == null) return;

            try
            {
                bool nuevoEstado = !socioSeleccionado.Estado; // si estaba activo pasa a baja y viceversa
                string pregunta = (nuevoEstado ? "¿Reactivar a " : "¿Dar de baja a ") + socioSeleccionado.NombreCompleto + "?";
                if (MessageBox.Show(pregunta, "Confirmar", MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes)
                    return;

                string mensajeDeError = negocioSocio.CambiarEstado(socioSeleccionado.IdSocio, nuevoEstado, Sesion.Usuario.IdUsuario);
                if (mensajeDeError != "") MessageBox.Show(mensajeDeError, "No se pudo cambiar");

                CargarListaDeSocios();
                LimpiarFormularioDeSocio();
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        // =================================================================== PLANES

        private void CargarListaDePlanes()
        {
            lvPlanes.Items.Clear();
            foreach (Plan plan in negocioPlan.Listar())
            {
                ListViewItem item = new ListViewItem(plan.Nombre);
                item.SubItems.Add(plan.Precio.ToString("N2"));
                item.SubItems.Add(plan.DuracionDias.ToString());
                item.SubItems.Add(plan.EstadoTexto);
                item.Tag = plan.IdPlan;
                lvPlanes.Items.Add(item);
            }
        }

        private void lvPlanes_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (lvPlanes.SelectedItems.Count == 0) return;

            try
            {
                int idPlan = Convert.ToInt32(lvPlanes.SelectedItems[0].Tag);
                planSeleccionado = negocioPlan.ObtenerPorId(idPlan);

                txtPlanNombre.Text = planSeleccionado.Nombre;
                numPrecio.Value = planSeleccionado.Precio;
                numDuracion.Value = planSeleccionado.DuracionDias;
                chkPlanActivo.Checked = planSeleccionado.Estado;
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        private void btnNuevoPlan_Click(object sender, EventArgs e)
        {
            LimpiarFormularioDePlan();
        }

        private void LimpiarFormularioDePlan()
        {
            planSeleccionado = null;
            txtPlanNombre.Clear();
            numPrecio.Value = 0;
            numDuracion.Value = 30;
            chkPlanActivo.Checked = true;
            txtPlanNombre.Focus();
        }

        private void btnGuardarPlan_Click(object sender, EventArgs e)
        {
            try
            {
                Plan plan = new Plan();
                if (planSeleccionado != null) plan.IdPlan = planSeleccionado.IdPlan; // si es nuevo queda en 0
                plan.Nombre = txtPlanNombre.Text;
                plan.Precio = numPrecio.Value;
                plan.DuracionDias = (int)numDuracion.Value;
                plan.Estado = chkPlanActivo.Checked;

                string mensajeDeError = negocioPlan.Guardar(plan, Sesion.Usuario.IdUsuario);
                if (mensajeDeError != "")
                {
                    MessageBox.Show(mensajeDeError, "Revisá los datos");
                    return;
                }

                MessageBox.Show("Plan guardado correctamente.");
                CargarListaDePlanes();
                cmbPlan.DataSource = negocioPlan.Listar(); // para que la pestaña Socios vea el cambio
                LimpiarFormularioDePlan();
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
