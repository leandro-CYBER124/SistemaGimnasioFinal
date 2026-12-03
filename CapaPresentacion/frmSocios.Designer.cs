namespace CapaPresentacion
{
    partial class frmSocios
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
            this.tabs = new System.Windows.Forms.TabControl();
            this.tabSocios = new System.Windows.Forms.TabPage();
            this.lblBuscar = new System.Windows.Forms.Label();
            this.txtBuscar = new System.Windows.Forms.TextBox();
            this.lblTotal = new System.Windows.Forms.Label();
            this.lvSocios = new System.Windows.Forms.ListView();
            this.colDni = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colApellido = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colNombre = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colPlan = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colVence = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colEstadoCuota = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colEstado = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.gbSocio = new System.Windows.Forms.GroupBox();
            this.lblDni = new System.Windows.Forms.Label();
            this.txtDni = new System.Windows.Forms.TextBox();
            this.lblNombre = new System.Windows.Forms.Label();
            this.txtNombre = new System.Windows.Forms.TextBox();
            this.lblApellido = new System.Windows.Forms.Label();
            this.txtApellido = new System.Windows.Forms.TextBox();
            this.lblTelefono = new System.Windows.Forms.Label();
            this.txtTelefono = new System.Windows.Forms.TextBox();
            this.lblEmail = new System.Windows.Forms.Label();
            this.txtEmail = new System.Windows.Forms.TextBox();
            this.lblPlan = new System.Windows.Forms.Label();
            this.cmbPlan = new System.Windows.Forms.ComboBox();
            this.lblCuota = new System.Windows.Forms.Label();
            this.btnNuevoSocio = new System.Windows.Forms.Button();
            this.btnGuardarSocio = new System.Windows.Forms.Button();
            this.btnBaja = new System.Windows.Forms.Button();
            this.tabPlanes = new System.Windows.Forms.TabPage();
            this.lvPlanes = new System.Windows.Forms.ListView();
            this.colPlanNombre = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colPlanPrecio = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colPlanDuracion = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colPlanEstado = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.gbPlan = new System.Windows.Forms.GroupBox();
            this.lblPlanNombre = new System.Windows.Forms.Label();
            this.txtPlanNombre = new System.Windows.Forms.TextBox();
            this.lblPrecio = new System.Windows.Forms.Label();
            this.numPrecio = new System.Windows.Forms.NumericUpDown();
            this.lblDuracion = new System.Windows.Forms.Label();
            this.numDuracion = new System.Windows.Forms.NumericUpDown();
            this.chkPlanActivo = new System.Windows.Forms.CheckBox();
            this.btnNuevoPlan = new System.Windows.Forms.Button();
            this.btnGuardarPlan = new System.Windows.Forms.Button();
            this.panel1 = new System.Windows.Forms.Panel();
            this.panel2 = new System.Windows.Forms.Panel();
            this.tabs.SuspendLayout();
            this.tabSocios.SuspendLayout();
            this.gbSocio.SuspendLayout();
            this.tabPlanes.SuspendLayout();
            this.gbPlan.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.numPrecio)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.numDuracion)).BeginInit();
            this.SuspendLayout();
            // 
            // tabs
            // 
            this.tabs.Controls.Add(this.tabSocios);
            this.tabs.Controls.Add(this.tabPlanes);
            this.tabs.Location = new System.Drawing.Point(8, 12);
            this.tabs.Name = "tabs";
            this.tabs.SelectedIndex = 0;
            this.tabs.Size = new System.Drawing.Size(840, 496);
            this.tabs.TabIndex = 0;
            // 
            // tabSocios
            // 
            this.tabSocios.Controls.Add(this.lblBuscar);
            this.tabSocios.Controls.Add(this.txtBuscar);
            this.tabSocios.Controls.Add(this.lblTotal);
            this.tabSocios.Controls.Add(this.lvSocios);
            this.tabSocios.Controls.Add(this.gbSocio);
            this.tabSocios.Controls.Add(this.panel1);
            this.tabSocios.Location = new System.Drawing.Point(4, 22);
            this.tabSocios.Name = "tabSocios";
            this.tabSocios.Padding = new System.Windows.Forms.Padding(3);
            this.tabSocios.Size = new System.Drawing.Size(832, 470);
            this.tabSocios.TabIndex = 0;
            this.tabSocios.Text = "Socios";
            this.tabSocios.UseVisualStyleBackColor = true;
            // 
            // lblBuscar
            // 
            this.lblBuscar.AutoSize = true;
            this.lblBuscar.Location = new System.Drawing.Point(10, 15);
            this.lblBuscar.Name = "lblBuscar";
            this.lblBuscar.Size = new System.Drawing.Size(172, 13);
            this.lblBuscar.TabIndex = 0;
            this.lblBuscar.Text = "Buscar por DNI, nombre o apellido:";
            // 
            // txtBuscar
            // 
            this.txtBuscar.Location = new System.Drawing.Point(210, 12);
            this.txtBuscar.Name = "txtBuscar";
            this.txtBuscar.Size = new System.Drawing.Size(200, 20);
            this.txtBuscar.TabIndex = 1;
            this.txtBuscar.TextChanged += new System.EventHandler(this.txtBuscar_TextChanged);
            // 
            // lblTotal
            // 
            this.lblTotal.AutoSize = true;
            this.lblTotal.Location = new System.Drawing.Point(430, 15);
            this.lblTotal.Name = "lblTotal";
            this.lblTotal.Size = new System.Drawing.Size(46, 13);
            this.lblTotal.TabIndex = 2;
            this.lblTotal.Text = "0 socios";
            // 
            // lvSocios
            // 
            this.lvSocios.Columns.AddRange(new System.Windows.Forms.ColumnHeader[] {
            this.colDni,
            this.colApellido,
            this.colNombre,
            this.colPlan,
            this.colVence,
            this.colEstadoCuota,
            this.colEstado});
            this.lvSocios.FullRowSelect = true;
            this.lvSocios.GridLines = true;
            this.lvSocios.HideSelection = false;
            this.lvSocios.Location = new System.Drawing.Point(10, 40);
            this.lvSocios.MultiSelect = false;
            this.lvSocios.Name = "lvSocios";
            this.lvSocios.Size = new System.Drawing.Size(810, 200);
            this.lvSocios.TabIndex = 3;
            this.lvSocios.UseCompatibleStateImageBehavior = false;
            this.lvSocios.View = System.Windows.Forms.View.Details;
            this.lvSocios.SelectedIndexChanged += new System.EventHandler(this.lvSocios_SelectedIndexChanged);
            // 
            // colDni
            // 
            this.colDni.Text = "DNI";
            this.colDni.Width = 80;
            // 
            // colApellido
            // 
            this.colApellido.Text = "Apellido";
            this.colApellido.Width = 120;
            // 
            // colNombre
            // 
            this.colNombre.Text = "Nombre";
            this.colNombre.Width = 120;
            // 
            // colPlan
            // 
            this.colPlan.Text = "Plan";
            this.colPlan.Width = 140;
            // 
            // colVence
            // 
            this.colVence.Text = "Vence";
            this.colVence.Width = 90;
            // 
            // colEstadoCuota
            // 
            this.colEstadoCuota.Text = "Cuota";
            this.colEstadoCuota.Width = 100;
            // 
            // colEstado
            // 
            this.colEstado.Text = "Estado";
            this.colEstado.Width = 70;
            // 
            // gbSocio
            // 
            this.gbSocio.Controls.Add(this.lblDni);
            this.gbSocio.Controls.Add(this.txtDni);
            this.gbSocio.Controls.Add(this.lblNombre);
            this.gbSocio.Controls.Add(this.txtNombre);
            this.gbSocio.Controls.Add(this.lblApellido);
            this.gbSocio.Controls.Add(this.txtApellido);
            this.gbSocio.Controls.Add(this.lblTelefono);
            this.gbSocio.Controls.Add(this.txtTelefono);
            this.gbSocio.Controls.Add(this.lblEmail);
            this.gbSocio.Controls.Add(this.txtEmail);
            this.gbSocio.Controls.Add(this.lblPlan);
            this.gbSocio.Controls.Add(this.cmbPlan);
            this.gbSocio.Controls.Add(this.lblCuota);
            this.gbSocio.Controls.Add(this.btnNuevoSocio);
            this.gbSocio.Controls.Add(this.btnGuardarSocio);
            this.gbSocio.Controls.Add(this.btnBaja);
            this.gbSocio.Location = new System.Drawing.Point(10, 250);
            this.gbSocio.Name = "gbSocio";
            this.gbSocio.Size = new System.Drawing.Size(810, 160);
            this.gbSocio.TabIndex = 4;
            this.gbSocio.TabStop = false;
            this.gbSocio.Text = "Datos del socio";
            // 
            // lblDni
            // 
            this.lblDni.AutoSize = true;
            this.lblDni.Location = new System.Drawing.Point(15, 28);
            this.lblDni.Name = "lblDni";
            this.lblDni.Size = new System.Drawing.Size(29, 13);
            this.lblDni.TabIndex = 0;
            this.lblDni.Text = "DNI:";
            // 
            // txtDni
            // 
            this.txtDni.Location = new System.Drawing.Point(100, 25);
            this.txtDni.MaxLength = 8;
            this.txtDni.Name = "txtDni";
            this.txtDni.Size = new System.Drawing.Size(150, 20);
            this.txtDni.TabIndex = 1;
            // 
            // lblNombre
            // 
            this.lblNombre.AutoSize = true;
            this.lblNombre.Location = new System.Drawing.Point(15, 58);
            this.lblNombre.Name = "lblNombre";
            this.lblNombre.Size = new System.Drawing.Size(47, 13);
            this.lblNombre.TabIndex = 2;
            this.lblNombre.Text = "Nombre:";
            // 
            // txtNombre
            // 
            this.txtNombre.Location = new System.Drawing.Point(100, 55);
            this.txtNombre.MaxLength = 60;
            this.txtNombre.Name = "txtNombre";
            this.txtNombre.Size = new System.Drawing.Size(150, 20);
            this.txtNombre.TabIndex = 3;
            // 
            // lblApellido
            // 
            this.lblApellido.AutoSize = true;
            this.lblApellido.Location = new System.Drawing.Point(15, 88);
            this.lblApellido.Name = "lblApellido";
            this.lblApellido.Size = new System.Drawing.Size(47, 13);
            this.lblApellido.TabIndex = 4;
            this.lblApellido.Text = "Apellido:";
            // 
            // txtApellido
            // 
            this.txtApellido.Location = new System.Drawing.Point(100, 85);
            this.txtApellido.MaxLength = 60;
            this.txtApellido.Name = "txtApellido";
            this.txtApellido.Size = new System.Drawing.Size(150, 20);
            this.txtApellido.TabIndex = 5;
            // 
            // lblTelefono
            // 
            this.lblTelefono.AutoSize = true;
            this.lblTelefono.Location = new System.Drawing.Point(300, 28);
            this.lblTelefono.Name = "lblTelefono";
            this.lblTelefono.Size = new System.Drawing.Size(52, 13);
            this.lblTelefono.TabIndex = 6;
            this.lblTelefono.Text = "Teléfono:";
            // 
            // txtTelefono
            // 
            this.txtTelefono.Location = new System.Drawing.Point(380, 25);
            this.txtTelefono.MaxLength = 20;
            this.txtTelefono.Name = "txtTelefono";
            this.txtTelefono.Size = new System.Drawing.Size(150, 20);
            this.txtTelefono.TabIndex = 7;
            // 
            // lblEmail
            // 
            this.lblEmail.AutoSize = true;
            this.lblEmail.Location = new System.Drawing.Point(300, 58);
            this.lblEmail.Name = "lblEmail";
            this.lblEmail.Size = new System.Drawing.Size(35, 13);
            this.lblEmail.TabIndex = 8;
            this.lblEmail.Text = "Email:";
            // 
            // txtEmail
            // 
            this.txtEmail.Location = new System.Drawing.Point(380, 55);
            this.txtEmail.MaxLength = 100;
            this.txtEmail.Name = "txtEmail";
            this.txtEmail.Size = new System.Drawing.Size(220, 20);
            this.txtEmail.TabIndex = 9;
            // 
            // lblPlan
            // 
            this.lblPlan.AutoSize = true;
            this.lblPlan.Location = new System.Drawing.Point(300, 88);
            this.lblPlan.Name = "lblPlan";
            this.lblPlan.Size = new System.Drawing.Size(31, 13);
            this.lblPlan.TabIndex = 10;
            this.lblPlan.Text = "Plan:";
            // 
            // cmbPlan
            // 
            this.cmbPlan.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.cmbPlan.Location = new System.Drawing.Point(380, 85);
            this.cmbPlan.Name = "cmbPlan";
            this.cmbPlan.Size = new System.Drawing.Size(220, 21);
            this.cmbPlan.TabIndex = 11;
            // 
            // lblCuota
            // 
            this.lblCuota.AutoSize = true;
            this.lblCuota.Location = new System.Drawing.Point(15, 125);
            this.lblCuota.Name = "lblCuota";
            this.lblCuota.Size = new System.Drawing.Size(0, 13);
            this.lblCuota.TabIndex = 12;
            // 
            // btnNuevoSocio
            // 
            this.btnNuevoSocio.Location = new System.Drawing.Point(640, 25);
            this.btnNuevoSocio.Name = "btnNuevoSocio";
            this.btnNuevoSocio.Size = new System.Drawing.Size(150, 28);
            this.btnNuevoSocio.TabIndex = 13;
            this.btnNuevoSocio.Text = "Nuevo";
            this.btnNuevoSocio.UseVisualStyleBackColor = true;
            this.btnNuevoSocio.Click += new System.EventHandler(this.btnNuevoSocio_Click);
            // 
            // btnGuardarSocio
            // 
            this.btnGuardarSocio.Location = new System.Drawing.Point(640, 60);
            this.btnGuardarSocio.Name = "btnGuardarSocio";
            this.btnGuardarSocio.Size = new System.Drawing.Size(150, 28);
            this.btnGuardarSocio.TabIndex = 14;
            this.btnGuardarSocio.Text = "Guardar";
            this.btnGuardarSocio.UseVisualStyleBackColor = true;
            this.btnGuardarSocio.Click += new System.EventHandler(this.btnGuardarSocio_Click);
            // 
            // btnBaja
            // 
            this.btnBaja.Location = new System.Drawing.Point(640, 95);
            this.btnBaja.Name = "btnBaja";
            this.btnBaja.Size = new System.Drawing.Size(150, 28);
            this.btnBaja.TabIndex = 15;
            this.btnBaja.Text = "Dar de baja";
            this.btnBaja.UseVisualStyleBackColor = true;
            this.btnBaja.Click += new System.EventHandler(this.btnBaja_Click);
            // 
            // tabPlanes
            // 
            this.tabPlanes.Controls.Add(this.lvPlanes);
            this.tabPlanes.Controls.Add(this.gbPlan);
            this.tabPlanes.Controls.Add(this.panel2);
            this.tabPlanes.Location = new System.Drawing.Point(4, 22);
            this.tabPlanes.Name = "tabPlanes";
            this.tabPlanes.Padding = new System.Windows.Forms.Padding(3);
            this.tabPlanes.Size = new System.Drawing.Size(832, 470);
            this.tabPlanes.TabIndex = 1;
            this.tabPlanes.Text = "Planes";
            this.tabPlanes.UseVisualStyleBackColor = true;
            // 
            // lvPlanes
            // 
            this.lvPlanes.Columns.AddRange(new System.Windows.Forms.ColumnHeader[] {
            this.colPlanNombre,
            this.colPlanPrecio,
            this.colPlanDuracion,
            this.colPlanEstado});
            this.lvPlanes.FullRowSelect = true;
            this.lvPlanes.GridLines = true;
            this.lvPlanes.HideSelection = false;
            this.lvPlanes.Location = new System.Drawing.Point(10, 10);
            this.lvPlanes.MultiSelect = false;
            this.lvPlanes.Name = "lvPlanes";
            this.lvPlanes.Size = new System.Drawing.Size(810, 220);
            this.lvPlanes.TabIndex = 0;
            this.lvPlanes.UseCompatibleStateImageBehavior = false;
            this.lvPlanes.View = System.Windows.Forms.View.Details;
            this.lvPlanes.SelectedIndexChanged += new System.EventHandler(this.lvPlanes_SelectedIndexChanged);
            // 
            // colPlanNombre
            // 
            this.colPlanNombre.Text = "Plan";
            this.colPlanNombre.Width = 200;
            // 
            // colPlanPrecio
            // 
            this.colPlanPrecio.Text = "Precio";
            this.colPlanPrecio.Width = 100;
            // 
            // colPlanDuracion
            // 
            this.colPlanDuracion.Text = "Duración (días)";
            this.colPlanDuracion.Width = 110;
            // 
            // colPlanEstado
            // 
            this.colPlanEstado.Text = "Estado";
            this.colPlanEstado.Width = 80;
            // 
            // gbPlan
            // 
            this.gbPlan.Controls.Add(this.lblPlanNombre);
            this.gbPlan.Controls.Add(this.txtPlanNombre);
            this.gbPlan.Controls.Add(this.lblPrecio);
            this.gbPlan.Controls.Add(this.numPrecio);
            this.gbPlan.Controls.Add(this.lblDuracion);
            this.gbPlan.Controls.Add(this.numDuracion);
            this.gbPlan.Controls.Add(this.chkPlanActivo);
            this.gbPlan.Controls.Add(this.btnNuevoPlan);
            this.gbPlan.Controls.Add(this.btnGuardarPlan);
            this.gbPlan.Location = new System.Drawing.Point(10, 240);
            this.gbPlan.Name = "gbPlan";
            this.gbPlan.Size = new System.Drawing.Size(810, 150);
            this.gbPlan.TabIndex = 1;
            this.gbPlan.TabStop = false;
            this.gbPlan.Text = "Datos del plan";
            // 
            // lblPlanNombre
            // 
            this.lblPlanNombre.AutoSize = true;
            this.lblPlanNombre.Location = new System.Drawing.Point(15, 28);
            this.lblPlanNombre.Name = "lblPlanNombre";
            this.lblPlanNombre.Size = new System.Drawing.Size(47, 13);
            this.lblPlanNombre.TabIndex = 0;
            this.lblPlanNombre.Text = "Nombre:";
            // 
            // txtPlanNombre
            // 
            this.txtPlanNombre.Location = new System.Drawing.Point(100, 25);
            this.txtPlanNombre.MaxLength = 60;
            this.txtPlanNombre.Name = "txtPlanNombre";
            this.txtPlanNombre.Size = new System.Drawing.Size(200, 20);
            this.txtPlanNombre.TabIndex = 1;
            // 
            // lblPrecio
            // 
            this.lblPrecio.AutoSize = true;
            this.lblPrecio.Location = new System.Drawing.Point(15, 58);
            this.lblPrecio.Name = "lblPrecio";
            this.lblPrecio.Size = new System.Drawing.Size(55, 13);
            this.lblPrecio.TabIndex = 2;
            this.lblPrecio.Text = "Precio ($):";
            // 
            // numPrecio
            // 
            this.numPrecio.DecimalPlaces = 2;
            this.numPrecio.Location = new System.Drawing.Point(100, 55);
            this.numPrecio.Maximum = new decimal(new int[] {
            10000000,
            0,
            0,
            0});
            this.numPrecio.Name = "numPrecio";
            this.numPrecio.Size = new System.Drawing.Size(100, 20);
            this.numPrecio.TabIndex = 3;
            // 
            // lblDuracion
            // 
            this.lblDuracion.AutoSize = true;
            this.lblDuracion.Location = new System.Drawing.Point(15, 88);
            this.lblDuracion.Name = "lblDuracion";
            this.lblDuracion.Size = new System.Drawing.Size(83, 13);
            this.lblDuracion.TabIndex = 4;
            this.lblDuracion.Text = "Duración (días):";
            // 
            // numDuracion
            // 
            this.numDuracion.Location = new System.Drawing.Point(100, 85);
            this.numDuracion.Maximum = new decimal(new int[] {
            730,
            0,
            0,
            0});
            this.numDuracion.Minimum = new decimal(new int[] {
            1,
            0,
            0,
            0});
            this.numDuracion.Name = "numDuracion";
            this.numDuracion.Size = new System.Drawing.Size(100, 20);
            this.numDuracion.TabIndex = 5;
            this.numDuracion.Value = new decimal(new int[] {
            30,
            0,
            0,
            0});
            // 
            // chkPlanActivo
            // 
            this.chkPlanActivo.AutoSize = true;
            this.chkPlanActivo.Checked = true;
            this.chkPlanActivo.CheckState = System.Windows.Forms.CheckState.Checked;
            this.chkPlanActivo.Location = new System.Drawing.Point(15, 118);
            this.chkPlanActivo.Name = "chkPlanActivo";
            this.chkPlanActivo.Size = new System.Drawing.Size(79, 17);
            this.chkPlanActivo.TabIndex = 6;
            this.chkPlanActivo.Text = "Plan activo";
            this.chkPlanActivo.UseVisualStyleBackColor = true;
            // 
            // btnNuevoPlan
            // 
            this.btnNuevoPlan.Location = new System.Drawing.Point(640, 25);
            this.btnNuevoPlan.Name = "btnNuevoPlan";
            this.btnNuevoPlan.Size = new System.Drawing.Size(150, 28);
            this.btnNuevoPlan.TabIndex = 7;
            this.btnNuevoPlan.Text = "Nuevo";
            this.btnNuevoPlan.UseVisualStyleBackColor = true;
            this.btnNuevoPlan.Click += new System.EventHandler(this.btnNuevoPlan_Click);
            // 
            // btnGuardarPlan
            // 
            this.btnGuardarPlan.Location = new System.Drawing.Point(640, 60);
            this.btnGuardarPlan.Name = "btnGuardarPlan";
            this.btnGuardarPlan.Size = new System.Drawing.Size(150, 28);
            this.btnGuardarPlan.TabIndex = 8;
            this.btnGuardarPlan.Text = "Guardar";
            this.btnGuardarPlan.UseVisualStyleBackColor = true;
            this.btnGuardarPlan.Click += new System.EventHandler(this.btnGuardarPlan_Click);
            // 
            // panel1
            // 
            this.panel1.BackColor = System.Drawing.Color.Teal;
            this.panel1.Location = new System.Drawing.Point(-18, -31);
            this.panel1.Name = "panel1";
            this.panel1.Size = new System.Drawing.Size(869, 523);
            this.panel1.TabIndex = 5;
            // 
            // panel2
            // 
            this.panel2.AutoSizeMode = System.Windows.Forms.AutoSizeMode.GrowAndShrink;
            this.panel2.BackColor = System.Drawing.Color.SteelBlue;
            this.panel2.Location = new System.Drawing.Point(-15, -38);
            this.panel2.Name = "panel2";
            this.panel2.Size = new System.Drawing.Size(865, 530);
            this.panel2.TabIndex = 2;
            // 
            // frmSocios
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(860, 520);
            this.Controls.Add(this.tabs);
            this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedSingle;
            this.MaximizeBox = false;
            this.Name = "frmSocios";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterParent;
            this.Text = "Socios y planes";
            this.Load += new System.EventHandler(this.frmSocios_Load);
            this.tabs.ResumeLayout(false);
            this.tabSocios.ResumeLayout(false);
            this.tabSocios.PerformLayout();
            this.gbSocio.ResumeLayout(false);
            this.gbSocio.PerformLayout();
            this.tabPlanes.ResumeLayout(false);
            this.gbPlan.ResumeLayout(false);
            this.gbPlan.PerformLayout();
            ((System.ComponentModel.ISupportInitialize)(this.numPrecio)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.numDuracion)).EndInit();
            this.ResumeLayout(false);

        }

        #endregion

        private System.Windows.Forms.TabControl tabs;
        private System.Windows.Forms.TabPage tabSocios;
        private System.Windows.Forms.TabPage tabPlanes;
        private System.Windows.Forms.Label lblBuscar;
        private System.Windows.Forms.TextBox txtBuscar;
        private System.Windows.Forms.Label lblTotal;
        private System.Windows.Forms.ListView lvSocios;
        private System.Windows.Forms.GroupBox gbSocio;
        private System.Windows.Forms.Label lblDni;
        private System.Windows.Forms.TextBox txtDni;
        private System.Windows.Forms.Label lblNombre;
        private System.Windows.Forms.TextBox txtNombre;
        private System.Windows.Forms.Label lblApellido;
        private System.Windows.Forms.TextBox txtApellido;
        private System.Windows.Forms.Label lblTelefono;
        private System.Windows.Forms.TextBox txtTelefono;
        private System.Windows.Forms.Label lblEmail;
        private System.Windows.Forms.TextBox txtEmail;
        private System.Windows.Forms.Label lblPlan;
        private System.Windows.Forms.ComboBox cmbPlan;
        private System.Windows.Forms.Label lblCuota;
        private System.Windows.Forms.Button btnNuevoSocio;
        private System.Windows.Forms.Button btnGuardarSocio;
        private System.Windows.Forms.Button btnBaja;
        private System.Windows.Forms.ListView lvPlanes;
        private System.Windows.Forms.GroupBox gbPlan;
        private System.Windows.Forms.Label lblPlanNombre;
        private System.Windows.Forms.TextBox txtPlanNombre;
        private System.Windows.Forms.Label lblPrecio;
        private System.Windows.Forms.NumericUpDown numPrecio;
        private System.Windows.Forms.Label lblDuracion;
        private System.Windows.Forms.NumericUpDown numDuracion;
        private System.Windows.Forms.CheckBox chkPlanActivo;
        private System.Windows.Forms.Button btnNuevoPlan;
        private System.Windows.Forms.Button btnGuardarPlan;
        private System.Windows.Forms.ColumnHeader colDni;
        private System.Windows.Forms.ColumnHeader colApellido;
        private System.Windows.Forms.ColumnHeader colNombre;
        private System.Windows.Forms.ColumnHeader colPlan;
        private System.Windows.Forms.ColumnHeader colVence;
        private System.Windows.Forms.ColumnHeader colEstadoCuota;
        private System.Windows.Forms.ColumnHeader colEstado;
        private System.Windows.Forms.ColumnHeader colPlanNombre;
        private System.Windows.Forms.ColumnHeader colPlanPrecio;
        private System.Windows.Forms.ColumnHeader colPlanDuracion;
        private System.Windows.Forms.ColumnHeader colPlanEstado;
        private System.Windows.Forms.Panel panel1;
        private System.Windows.Forms.Panel panel2;
    }
}
