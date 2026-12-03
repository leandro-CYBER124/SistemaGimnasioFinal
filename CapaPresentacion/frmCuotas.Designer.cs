namespace CapaPresentacion
{
    partial class frmCuotas
    {
        /// <summary>
        /// Variable del diseñador necesaria.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Limpiar los recursos que se estén usando.
        /// </summary>
        /// <param name="disposing">true si los recursos administrados se deben desechar; false en caso contrario.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Código generado por el Diseñador de Windows Forms

        /// <summary>
        /// Método necesario para admitir el Diseñador. No se puede modificar
        /// el contenido de este método con el editor de código.
        /// </summary>
        private void InitializeComponent()
        {
            this.gbIngreso = new System.Windows.Forms.GroupBox();
            this.lblDniIngreso = new System.Windows.Forms.Label();
            this.txtDniIngreso = new System.Windows.Forms.TextBox();
            this.btnVerificar = new System.Windows.Forms.Button();
            this.lblResultadoTitulo = new System.Windows.Forms.Label();
            this.lblResultadoDetalle = new System.Windows.Forms.Label();
            this.lvHoy = new System.Windows.Forms.ListView();
            this.colHora = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colHoyDni = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colHoySocio = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colResultado = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colMotivo = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.gbCuotas = new System.Windows.Forms.GroupBox();
            this.lblDniCobro = new System.Windows.Forms.Label();
            this.txtDniCobro = new System.Windows.Forms.TextBox();
            this.btnBuscar = new System.Windows.Forms.Button();
            this.lblSocio = new System.Windows.Forms.Label();
            this.lblPlan = new System.Windows.Forms.Label();
            this.lblEstado = new System.Windows.Forms.Label();
            this.lblAviso = new System.Windows.Forms.Label();
            this.lvCuotas = new System.Windows.Forms.ListView();
            this.colCuotaPlan = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colDesde = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colHasta = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colImporte = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colPagado = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colSaldo = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colEstadoPago = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colPagos = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.lblMonto = new System.Windows.Forms.Label();
            this.numMonto = new System.Windows.Forms.NumericUpDown();
            this.lblMedio = new System.Windows.Forms.Label();
            this.cmbMedio = new System.Windows.Forms.ComboBox();
            this.btnCobrar = new System.Windows.Forms.Button();
            this.btnGenerar = new System.Windows.Forms.Button();
            this.lblMotivo = new System.Windows.Forms.Label();
            this.txtMotivo = new System.Windows.Forms.TextBox();
            this.btnAnular = new System.Windows.Forms.Button();
            this.panel1 = new System.Windows.Forms.Panel();
            this.gbIngreso.SuspendLayout();
            this.gbCuotas.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.numMonto)).BeginInit();
            this.SuspendLayout();
            // 
            // gbIngreso
            // 
            this.gbIngreso.Controls.Add(this.lblDniIngreso);
            this.gbIngreso.Controls.Add(this.txtDniIngreso);
            this.gbIngreso.Controls.Add(this.btnVerificar);
            this.gbIngreso.Controls.Add(this.lblResultadoTitulo);
            this.gbIngreso.Controls.Add(this.lblResultadoDetalle);
            this.gbIngreso.Controls.Add(this.lvHoy);
            this.gbIngreso.Location = new System.Drawing.Point(10, 10);
            this.gbIngreso.Name = "gbIngreso";
            this.gbIngreso.Size = new System.Drawing.Size(960, 230);
            this.gbIngreso.TabIndex = 0;
            this.gbIngreso.TabStop = false;
            this.gbIngreso.Text = "Control de ingreso";
            // 
            // lblDniIngreso
            // 
            this.lblDniIngreso.AutoSize = true;
            this.lblDniIngreso.Location = new System.Drawing.Point(15, 28);
            this.lblDniIngreso.Name = "lblDniIngreso";
            this.lblDniIngreso.Size = new System.Drawing.Size(29, 13);
            this.lblDniIngreso.TabIndex = 0;
            this.lblDniIngreso.Text = "DNI:";
            // 
            // txtDniIngreso
            // 
            this.txtDniIngreso.Location = new System.Drawing.Point(55, 25);
            this.txtDniIngreso.MaxLength = 8;
            this.txtDniIngreso.Name = "txtDniIngreso";
            this.txtDniIngreso.Size = new System.Drawing.Size(120, 20);
            this.txtDniIngreso.TabIndex = 1;
            this.txtDniIngreso.KeyDown += new System.Windows.Forms.KeyEventHandler(this.txtDniIngreso_KeyDown);
            // 
            // btnVerificar
            // 
            this.btnVerificar.Location = new System.Drawing.Point(185, 23);
            this.btnVerificar.Name = "btnVerificar";
            this.btnVerificar.Size = new System.Drawing.Size(90, 25);
            this.btnVerificar.TabIndex = 2;
            this.btnVerificar.Text = "Verificar";
            this.btnVerificar.UseVisualStyleBackColor = true;
            this.btnVerificar.Click += new System.EventHandler(this.btnVerificar_Click);
            // 
            // lblResultadoTitulo
            // 
            this.lblResultadoTitulo.Font = new System.Drawing.Font("Microsoft Sans Serif", 12F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.lblResultadoTitulo.Location = new System.Drawing.Point(15, 70);
            this.lblResultadoTitulo.Name = "lblResultadoTitulo";
            this.lblResultadoTitulo.Size = new System.Drawing.Size(260, 35);
            this.lblResultadoTitulo.TabIndex = 3;
            this.lblResultadoTitulo.TextAlign = System.Drawing.ContentAlignment.MiddleCenter;
            // 
            // lblResultadoDetalle
            // 
            this.lblResultadoDetalle.Location = new System.Drawing.Point(15, 115);
            this.lblResultadoDetalle.Name = "lblResultadoDetalle";
            this.lblResultadoDetalle.Size = new System.Drawing.Size(260, 90);
            this.lblResultadoDetalle.TabIndex = 4;
            // 
            // lvHoy
            // 
            this.lvHoy.Columns.AddRange(new System.Windows.Forms.ColumnHeader[] {
            this.colHora,
            this.colHoyDni,
            this.colHoySocio,
            this.colResultado,
            this.colMotivo});
            this.lvHoy.FullRowSelect = true;
            this.lvHoy.GridLines = true;
            this.lvHoy.HideSelection = false;
            this.lvHoy.Location = new System.Drawing.Point(290, 20);
            this.lvHoy.MultiSelect = false;
            this.lvHoy.Name = "lvHoy";
            this.lvHoy.Size = new System.Drawing.Size(660, 195);
            this.lvHoy.TabIndex = 5;
            this.lvHoy.UseCompatibleStateImageBehavior = false;
            this.lvHoy.View = System.Windows.Forms.View.Details;
            // 
            // colHora
            // 
            this.colHora.Text = "Hora";
            // 
            // colHoyDni
            // 
            this.colHoyDni.Text = "DNI";
            this.colHoyDni.Width = 80;
            // 
            // colHoySocio
            // 
            this.colHoySocio.Text = "Socio";
            this.colHoySocio.Width = 190;
            // 
            // colResultado
            // 
            this.colResultado.Text = "Resultado";
            this.colResultado.Width = 80;
            // 
            // colMotivo
            // 
            this.colMotivo.Text = "Detalle";
            this.colMotivo.Width = 230;
            // 
            // gbCuotas
            // 
            this.gbCuotas.Controls.Add(this.lblDniCobro);
            this.gbCuotas.Controls.Add(this.txtDniCobro);
            this.gbCuotas.Controls.Add(this.btnBuscar);
            this.gbCuotas.Controls.Add(this.lblSocio);
            this.gbCuotas.Controls.Add(this.lblPlan);
            this.gbCuotas.Controls.Add(this.lblEstado);
            this.gbCuotas.Controls.Add(this.lblAviso);
            this.gbCuotas.Controls.Add(this.lvCuotas);
            this.gbCuotas.Controls.Add(this.lblMonto);
            this.gbCuotas.Controls.Add(this.numMonto);
            this.gbCuotas.Controls.Add(this.lblMedio);
            this.gbCuotas.Controls.Add(this.cmbMedio);
            this.gbCuotas.Controls.Add(this.btnCobrar);
            this.gbCuotas.Controls.Add(this.btnGenerar);
            this.gbCuotas.Controls.Add(this.lblMotivo);
            this.gbCuotas.Controls.Add(this.txtMotivo);
            this.gbCuotas.Controls.Add(this.btnAnular);
            this.gbCuotas.Location = new System.Drawing.Point(10, 250);
            this.gbCuotas.Name = "gbCuotas";
            this.gbCuotas.Size = new System.Drawing.Size(960, 305);
            this.gbCuotas.TabIndex = 1;
            this.gbCuotas.TabStop = false;
            this.gbCuotas.Text = "Cuotas y pagos";
            // 
            // lblDniCobro
            // 
            this.lblDniCobro.AutoSize = true;
            this.lblDniCobro.Location = new System.Drawing.Point(15, 28);
            this.lblDniCobro.Name = "lblDniCobro";
            this.lblDniCobro.Size = new System.Drawing.Size(29, 13);
            this.lblDniCobro.TabIndex = 0;
            this.lblDniCobro.Text = "DNI:";
            // 
            // txtDniCobro
            // 
            this.txtDniCobro.Location = new System.Drawing.Point(55, 25);
            this.txtDniCobro.MaxLength = 8;
            this.txtDniCobro.Name = "txtDniCobro";
            this.txtDniCobro.Size = new System.Drawing.Size(120, 20);
            this.txtDniCobro.TabIndex = 1;
            this.txtDniCobro.KeyDown += new System.Windows.Forms.KeyEventHandler(this.txtDniCobro_KeyDown);
            // 
            // btnBuscar
            // 
            this.btnBuscar.Location = new System.Drawing.Point(185, 23);
            this.btnBuscar.Name = "btnBuscar";
            this.btnBuscar.Size = new System.Drawing.Size(90, 25);
            this.btnBuscar.TabIndex = 2;
            this.btnBuscar.Text = "Buscar";
            this.btnBuscar.UseVisualStyleBackColor = true;
            this.btnBuscar.Click += new System.EventHandler(this.btnBuscar_Click);
            // 
            // lblSocio
            // 
            this.lblSocio.AutoSize = true;
            this.lblSocio.Location = new System.Drawing.Point(300, 28);
            this.lblSocio.Name = "lblSocio";
            this.lblSocio.Size = new System.Drawing.Size(0, 13);
            this.lblSocio.TabIndex = 3;
            // 
            // lblPlan
            // 
            this.lblPlan.AutoSize = true;
            this.lblPlan.Location = new System.Drawing.Point(15, 58);
            this.lblPlan.Name = "lblPlan";
            this.lblPlan.Size = new System.Drawing.Size(0, 13);
            this.lblPlan.TabIndex = 4;
            // 
            // lblEstado
            // 
            this.lblEstado.AutoSize = true;
            this.lblEstado.Location = new System.Drawing.Point(300, 58);
            this.lblEstado.Name = "lblEstado";
            this.lblEstado.Size = new System.Drawing.Size(0, 13);
            this.lblEstado.TabIndex = 5;
            // 
            // lblAviso
            // 
            this.lblAviso.ForeColor = System.Drawing.Color.Red;
            this.lblAviso.Location = new System.Drawing.Point(15, 78);
            this.lblAviso.Name = "lblAviso";
            this.lblAviso.Size = new System.Drawing.Size(930, 15);
            this.lblAviso.TabIndex = 6;
            // 
            // lvCuotas
            // 
            this.lvCuotas.Columns.AddRange(new System.Windows.Forms.ColumnHeader[] {
            this.colCuotaPlan,
            this.colDesde,
            this.colHasta,
            this.colImporte,
            this.colPagado,
            this.colSaldo,
            this.colEstadoPago,
            this.colPagos});
            this.lvCuotas.FullRowSelect = true;
            this.lvCuotas.GridLines = true;
            this.lvCuotas.HideSelection = false;
            this.lvCuotas.Location = new System.Drawing.Point(15, 100);
            this.lvCuotas.MultiSelect = false;
            this.lvCuotas.Name = "lvCuotas";
            this.lvCuotas.Size = new System.Drawing.Size(930, 115);
            this.lvCuotas.TabIndex = 7;
            this.lvCuotas.UseCompatibleStateImageBehavior = false;
            this.lvCuotas.View = System.Windows.Forms.View.Details;
            this.lvCuotas.SelectedIndexChanged += new System.EventHandler(this.lvCuotas_SelectedIndexChanged);
            // 
            // colCuotaPlan
            // 
            this.colCuotaPlan.Text = "Plan";
            this.colCuotaPlan.Width = 130;
            // 
            // colDesde
            // 
            this.colDesde.Text = "Desde";
            this.colDesde.Width = 80;
            // 
            // colHasta
            // 
            this.colHasta.Text = "Hasta";
            this.colHasta.Width = 80;
            // 
            // colImporte
            // 
            this.colImporte.Text = "Importe";
            this.colImporte.Width = 80;
            // 
            // colPagado
            // 
            this.colPagado.Text = "Pagado";
            this.colPagado.Width = 80;
            // 
            // colSaldo
            // 
            this.colSaldo.Text = "Saldo";
            this.colSaldo.Width = 80;
            // 
            // colEstadoPago
            // 
            this.colEstadoPago.Text = "Estado";
            this.colEstadoPago.Width = 80;
            // 
            // colPagos
            // 
            this.colPagos.Text = "Pagos";
            this.colPagos.Width = 290;
            // 
            // lblMonto
            // 
            this.lblMonto.AutoSize = true;
            this.lblMonto.Location = new System.Drawing.Point(15, 233);
            this.lblMonto.Name = "lblMonto";
            this.lblMonto.Size = new System.Drawing.Size(40, 13);
            this.lblMonto.TabIndex = 8;
            this.lblMonto.Text = "Monto:";
            // 
            // numMonto
            // 
            this.numMonto.DecimalPlaces = 2;
            this.numMonto.Location = new System.Drawing.Point(60, 230);
            this.numMonto.Maximum = new decimal(new int[] {
            10000000,
            0,
            0,
            0});
            this.numMonto.Name = "numMonto";
            this.numMonto.Size = new System.Drawing.Size(100, 20);
            this.numMonto.TabIndex = 9;
            // 
            // lblMedio
            // 
            this.lblMedio.AutoSize = true;
            this.lblMedio.Location = new System.Drawing.Point(180, 233);
            this.lblMedio.Name = "lblMedio";
            this.lblMedio.Size = new System.Drawing.Size(81, 13);
            this.lblMedio.TabIndex = 10;
            this.lblMedio.Text = "Medio de pago:";
            // 
            // cmbMedio
            // 
            this.cmbMedio.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbMedio.Location = new System.Drawing.Point(265, 230);
            this.cmbMedio.Name = "cmbMedio";
            this.cmbMedio.Size = new System.Drawing.Size(120, 21);
            this.cmbMedio.TabIndex = 11;
            // 
            // btnCobrar
            // 
            this.btnCobrar.Location = new System.Drawing.Point(400, 228);
            this.btnCobrar.Name = "btnCobrar";
            this.btnCobrar.Size = new System.Drawing.Size(100, 25);
            this.btnCobrar.TabIndex = 12;
            this.btnCobrar.Text = "Cobrar";
            this.btnCobrar.UseVisualStyleBackColor = true;
            this.btnCobrar.Click += new System.EventHandler(this.btnCobrar_Click);
            // 
            // btnGenerar
            // 
            this.btnGenerar.Location = new System.Drawing.Point(520, 228);
            this.btnGenerar.Name = "btnGenerar";
            this.btnGenerar.Size = new System.Drawing.Size(160, 25);
            this.btnGenerar.TabIndex = 13;
            this.btnGenerar.Text = "Generar próxima cuota";
            this.btnGenerar.UseVisualStyleBackColor = true;
            this.btnGenerar.Click += new System.EventHandler(this.btnGenerar_Click);
            // 
            // lblMotivo
            // 
            this.lblMotivo.AutoSize = true;
            this.lblMotivo.Location = new System.Drawing.Point(15, 273);
            this.lblMotivo.Name = "lblMotivo";
            this.lblMotivo.Size = new System.Drawing.Size(106, 13);
            this.lblMotivo.TabIndex = 14;
            this.lblMotivo.Text = "Motivo de anulación:";
            // 
            // txtMotivo
            // 
            this.txtMotivo.Location = new System.Drawing.Point(125, 270);
            this.txtMotivo.MaxLength = 150;
            this.txtMotivo.Name = "txtMotivo";
            this.txtMotivo.Size = new System.Drawing.Size(300, 20);
            this.txtMotivo.TabIndex = 15;
            // 
            // btnAnular
            // 
            this.btnAnular.Location = new System.Drawing.Point(440, 268);
            this.btnAnular.Name = "btnAnular";
            this.btnAnular.Size = new System.Drawing.Size(120, 25);
            this.btnAnular.TabIndex = 16;
            this.btnAnular.Text = "Anular cuota";
            this.btnAnular.UseVisualStyleBackColor = true;
            this.btnAnular.Click += new System.EventHandler(this.btnAnular_Click);
            // 
            // panel1
            // 
            this.panel1.BackColor = System.Drawing.Color.DarkGreen;
            this.panel1.Location = new System.Drawing.Point(0, 0);
            this.panel1.Name = "panel1";
            this.panel1.Size = new System.Drawing.Size(988, 573);
            this.panel1.TabIndex = 2;
            // 
            // frmCuotas
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(980, 565);
            this.Controls.Add(this.gbIngreso);
            this.Controls.Add(this.gbCuotas);
            this.Controls.Add(this.panel1);
            this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedSingle;
            this.MaximizeBox = false;
            this.Name = "frmCuotas";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterParent;
            this.Text = "Cuotas e ingreso";
            this.Load += new System.EventHandler(this.frmCuotas_Load);
            this.gbIngreso.ResumeLayout(false);
            this.gbIngreso.PerformLayout();
            this.gbCuotas.ResumeLayout(false);
            this.gbCuotas.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.numMonto)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.GroupBox gbIngreso;
        private System.Windows.Forms.Label lblDniIngreso;
        private System.Windows.Forms.TextBox txtDniIngreso;
        private System.Windows.Forms.Button btnVerificar;
        private System.Windows.Forms.Label lblResultadoTitulo;
        private System.Windows.Forms.Label lblResultadoDetalle;
        private System.Windows.Forms.ListView lvHoy;
        private System.Windows.Forms.GroupBox gbCuotas;
        private System.Windows.Forms.Label lblDniCobro;
        private System.Windows.Forms.TextBox txtDniCobro;
        private System.Windows.Forms.Button btnBuscar;
        private System.Windows.Forms.Label lblSocio;
        private System.Windows.Forms.Label lblPlan;
        private System.Windows.Forms.Label lblEstado;
        private System.Windows.Forms.Label lblAviso;
        private System.Windows.Forms.ListView lvCuotas;
        private System.Windows.Forms.Label lblMonto;
        private System.Windows.Forms.NumericUpDown numMonto;
        private System.Windows.Forms.Label lblMedio;
        private System.Windows.Forms.ComboBox cmbMedio;
        private System.Windows.Forms.Button btnCobrar;
        private System.Windows.Forms.Button btnGenerar;
        private System.Windows.Forms.Label lblMotivo;
        private System.Windows.Forms.TextBox txtMotivo;
        private System.Windows.Forms.Button btnAnular;
        private System.Windows.Forms.ColumnHeader colHora;
        private System.Windows.Forms.ColumnHeader colHoyDni;
        private System.Windows.Forms.ColumnHeader colHoySocio;
        private System.Windows.Forms.ColumnHeader colResultado;
        private System.Windows.Forms.ColumnHeader colMotivo;
        private System.Windows.Forms.ColumnHeader colCuotaPlan;
        private System.Windows.Forms.ColumnHeader colDesde;
        private System.Windows.Forms.ColumnHeader colHasta;
        private System.Windows.Forms.ColumnHeader colImporte;
        private System.Windows.Forms.ColumnHeader colPagado;
        private System.Windows.Forms.ColumnHeader colSaldo;
        private System.Windows.Forms.ColumnHeader colEstadoPago;
        private System.Windows.Forms.ColumnHeader colPagos;
        private System.Windows.Forms.Panel panel1;
    }
}
