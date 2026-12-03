using System;
using System.Data;
using System.Windows.Forms;
using CapaNegocio;

namespace CapaPresentacion
{
    /// <summary>Pantalla 5: registro de auditoría (solo lectura). El diseño está en frmAuditoria.Designer.cs.</summary>
    public partial class frmAuditoria : Form
    {
        private CN_Auditoria negocioAuditoria = new CN_Auditoria();

        public frmAuditoria()
        {
            InitializeComponent();
        }

        private void frmAuditoria_Load(object sender, EventArgs e)
        {
            if (DesignMode) return;

            cmbTipo.DataSource = CN_Auditoria.Tipos;
            dtpDesde.Value = DateTime.Today.AddDays(-30);
            dtpHasta.Value = DateTime.Today;
            Buscar();
        }

        private void btnBuscar_Click(object sender, EventArgs e)
        {
            Buscar();
        }

        private void Buscar()
        {
            if (dtpDesde.Value.Date > dtpHasta.Value.Date)
            {
                MessageBox.Show("La fecha \"Desde\" no puede ser posterior a \"Hasta\".", "Revisá los datos");
                return;
            }

            try
            {
                DataTable registros = negocioAuditoria.Listar(Sesion.Usuario.IdUsuario, dtpDesde.Value, dtpHasta.Value,
                                                              txtDni.Text, cmbTipo.SelectedItem.ToString());

                lvAuditoria.Items.Clear();
                foreach (DataRow fila in registros.Rows)
                {
                    ListViewItem item = new ListViewItem(Convert.ToDateTime(fila["fecha"]).ToString("dd/MM/yyyy HH:mm"));
                    item.SubItems.Add(fila["tipo"].ToString());
                    item.SubItems.Add(fila["dni"].ToString());
                    item.SubItems.Add(fila["socio"].ToString());
                    item.SubItems.Add(fila["detalle"].ToString());
                    item.SubItems.Add(fila["usuario"].ToString());
                    lvAuditoria.Items.Add(item);
                }
                lblTotal.Text = registros.Rows.Count + " registros";
            }
            catch (Exception excepcion)
            {
                MostrarError(excepcion);
            }
        }

        private void MostrarError(Exception excepcion)
        {
            MessageBox.Show("Ocurrió un error al usar la base de datos:\n\n" + excepcion.Message,
                            "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
    }
}
