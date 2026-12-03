using System;
using System.Data;
using System.Drawing;
using System.Windows.Forms;
using CapaEntidad;
using CapaNegocio;

namespace CapaPresentacion
{
    /// <summary>
    /// Pantalla 4: control de ingreso (arriba) y cuotas y pagos (abajo).
    /// El diseño está en frmCuotas.Designer.cs.
    /// </summary>
    public partial class frmCuotas : Form
    {
        private CN_Asistencia negocioAsistencia = new CN_Asistencia();
        private CN_Socio negocioSocio = new CN_Socio();
        private CN_Plan negocioPlan = new CN_Plan();
        private CN_Cuota negocioCuota = new CN_Cuota();

        // El socio buscado y su plan actual (null si todavía no se buscó ninguno).
        private Socio socioActual = null;
        private Plan planDelSocio = null;

        public frmCuotas()
        {
            InitializeComponent();
        }

        private void frmCuotas_Load(object sender, EventArgs e)
        {
            if (DesignMode) return;

            cmbMedio.DataSource = CN_Cuota.MediosDePago;
            btnAnular.Visible = Sesion.Puede("CUOTA_ANULAR");
            lblMotivo.Visible = btnAnular.Visible;
            txtMotivo.Visible = btnAnular.Visible;
            LimpiarSocio();
            CargarIngresosDeHoy();
        }

        // =================================================================== CONTROL DE INGRESO

        /// <summary>Permite verificar apretando Enter, sin usar el mouse.</summary>
        private void txtDniIngreso_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.KeyCode == Keys.Enter)
            {
                e.SuppressKeyPress = true; // evita el "beep" de Windows
                VerificarIngreso();
            }
        }

        private void btnVerificar_Click(object sender, EventArgs e)
        {
            VerificarIngreso();
        }

        private void VerificarIngreso()
        {
            try
            {
                // La capa de negocio decide si puede entrar. La pantalla solo muestra el resultado.
                ResultadoIngreso resultado = negocioAsistencia.RegistrarIngreso(txtDniIngreso.Text, Sesion.Usuario.IdUsuario);

                if (resultado.Permitido)
                {
                    lblResultadoTitulo.BackColor = Color.Green;
                    lblResultadoTitulo.Text = "INGRESO PERMITIDO";
                }
                else
                {
                    lblResultadoTitulo.BackColor = Color.Red;
                    lblResultadoTitulo.Text = "INGRESO DENEGADO";
                }
                lblResultadoTitulo.ForeColor = Color.White;
                lblResultadoDetalle.Text = resultado.Mensaje;

                CargarIngresosDeHoy();
                txtDniIngreso.SelectAll();
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        private void CargarIngresosDeHoy()
        {
            try
            {
                lvHoy.Items.Clear();
                DataTable ingresosDeHoy = negocioAsistencia.ListarDeHoy();
                foreach (DataRow fila in ingresosDeHoy.Rows)
                {
                    ListViewItem item = new ListViewItem(fila["hora"].ToString());
                    item.SubItems.Add(fila["dni"].ToString());
                    item.SubItems.Add(fila["socio"].ToString());
                    item.SubItems.Add(fila["resultado"].ToString());
                    item.SubItems.Add(fila["motivo"].ToString());
                    lvHoy.Items.Add(item);
                }
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        // =================================================================== CUOTAS Y PAGOS

        private void txtDniCobro_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.KeyCode == Keys.Enter)
            {
                e.SuppressKeyPress = true;
                BuscarSocio();
            }
        }

        private void btnBuscar_Click(object sender, EventArgs e)
        {
            BuscarSocio();
        }

        private void LimpiarSocio()
        {
            socioActual = null;
            planDelSocio = null;
            lblSocio.Text = "";
            lblPlan.Text = "";
            lblEstado.Text = "";
            lblAviso.Text = "";
            txtMotivo.Clear();
            lvCuotas.Items.Clear();
            numMonto.Value = 0;
            btnGenerar.Enabled = false;
            btnCobrar.Enabled = false;
            btnAnular.Enabled = false;
        }

        /// <summary>Busca al socio por DNI y muestra sus datos y sus cuotas.</summary>
        private void BuscarSocio()
        {
            try
            {
                LimpiarSocio();

                socioActual = negocioSocio.ObtenerPorDni(txtDniCobro.Text);
                if (socioActual == null)
                {
                    lblAviso.Text = "No existe ningún socio con ese DNI.";
                    return;
                }

                planDelSocio = negocioPlan.ObtenerPorId(socioActual.IdPlan);

                lblSocio.Text = "Socio: " + socioActual.NombreCompleto;
                lblPlan.Text = "Plan: " + planDelSocio.Nombre + " - $" + planDelSocio.Precio.ToString("N0");
                lblEstado.Text = (socioActual.Estado ? "Activo" : "Baja") + "  -  Cuota: " + socioActual.EstadoCuota;

                if (socioActual.Estado == false)
                    lblAviso.Text = "El socio está dado de baja: no se le puede cobrar.";
                else if (planDelSocio.Estado == false)
                    lblAviso.Text = "Su plan está dado de baja: asignale otro para generar cuotas.";

                btnGenerar.Enabled = socioActual.Estado && planDelSocio.Estado && Sesion.Puede("PAGO_REGISTRAR");

                // Se llena la lista con las cuotas del socio. En Tag se guarda la fila completa.
                DataTable cuotas = negocioCuota.ListarPorSocio(socioActual.IdSocio);
                foreach (DataRow fila in cuotas.Rows)
                {
                    string pagos = fila["detalle_pagos"].ToString();
                    if (pagos == "") pagos = "Sin pagos";

                    ListViewItem item = new ListViewItem(fila["nombre_plan"].ToString());
                    item.SubItems.Add(FechaCorta(fila["fecha_desde"]));
                    item.SubItems.Add(FechaCorta(fila["fecha_hasta"]));
                    item.SubItems.Add(Convert.ToDecimal(fila["importe"]).ToString("N2"));
                    item.SubItems.Add(Convert.ToDecimal(fila["pagado"]).ToString("N2"));
                    item.SubItems.Add(Convert.ToDecimal(fila["saldo"]).ToString("N2"));
                    item.SubItems.Add(fila["estado_pago"].ToString());
                    item.SubItems.Add(pagos);
                    item.Tag = fila;
                    lvCuotas.Items.Add(item);
                }

                // Deja elegida la primera cuota que tiene saldo, si hay alguna.
                foreach (ListViewItem item in lvCuotas.Items)
                {
                    DataRow fila = (DataRow)item.Tag;
                    if (Convert.ToDecimal(fila["saldo"]) > 0)
                    {
                        item.Selected = true;
                        break;
                    }
                }
                MostrarCuotaSeleccionada();
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        /// <summary>Devuelve la fila de la cuota elegida en la lista, o null si no hay ninguna.</summary>
        private DataRow CuotaSeleccionada()
        {
            if (lvCuotas.SelectedItems.Count == 0) return null;
            return (DataRow)lvCuotas.SelectedItems[0].Tag;
        }

        private void lvCuotas_SelectedIndexChanged(object sender, EventArgs e)
        {
            MostrarCuotaSeleccionada();
        }

        /// <summary>Habilita los botones según la cuota elegida y completa el monto con su saldo.</summary>
        private void MostrarCuotaSeleccionada()
        {
            btnCobrar.Enabled = false;
            btnAnular.Enabled = false;

            DataRow cuota = CuotaSeleccionada();
            if (cuota == null || socioActual == null) return;

            decimal saldo = Convert.ToDecimal(cuota["saldo"]);
            decimal pagado = Convert.ToDecimal(cuota["pagado"]);

            numMonto.Value = saldo;
            btnCobrar.Enabled = saldo > 0 && socioActual.Estado && Sesion.Puede("PAGO_REGISTRAR");
            btnAnular.Enabled = pagado == 0 && Convert.ToString(cuota["estado_pago"]) != "Anulada";
        }

        private void btnGenerar_Click(object sender, EventArgs e)
        {
            if (socioActual == null) return;

            try
            {
                string pregunta = "¿Generar la próxima cuota de " + socioActual.NombreCompleto + "?\n" +
                                  planDelSocio.Nombre + " - $" + planDelSocio.Precio.ToString("N0");
                if (Confirmar(pregunta) == false) return;

                MostrarResultado(negocioCuota.Generar(socioActual.IdSocio, Sesion.Usuario.IdUsuario));
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        private void btnCobrar_Click(object sender, EventArgs e)
        {
            DataRow cuota = CuotaSeleccionada();
            if (cuota == null || socioActual == null) return;

            try
            {
                string medioDePago = cmbMedio.SelectedItem.ToString();
                string pregunta = "¿Registrar un pago de $" + numMonto.Value.ToString("N2") + " en " + medioDePago +
                                  " de " + socioActual.NombreCompleto + "?";
                if (Confirmar(pregunta) == false) return;

                MostrarResultado(negocioCuota.RegistrarPago(Convert.ToInt32(cuota["id_cuota"]), numMonto.Value,
                                                            medioDePago, Sesion.Usuario.IdUsuario));
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        private void btnAnular_Click(object sender, EventArgs e)
        {
            DataRow cuota = CuotaSeleccionada();
            if (cuota == null) return;

            try
            {
                if (Confirmar("¿Anular la cuota seleccionada?") == false) return;

                MostrarResultado(negocioCuota.Anular(Convert.ToInt32(cuota["id_cuota"]), txtMotivo.Text,
                                                     Sesion.Usuario.IdUsuario));
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        private bool Confirmar(string pregunta)
        {
            return MessageBox.Show(pregunta, "Confirmar", MessageBoxButtons.YesNo, MessageBoxIcon.Question) == DialogResult.Yes;
        }

        /// <summary>Si hubo error lo muestra; si no, vuelve a cargar los datos del socio.</summary>
        private void MostrarResultado(string mensajeDeError)
        {
            if (mensajeDeError != "")
            {
                MessageBox.Show(mensajeDeError, "No se pudo completar");
                return;
            }

            MessageBox.Show("Operación realizada.");
            txtDniCobro.Text = socioActual.Dni;
            BuscarSocio();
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
