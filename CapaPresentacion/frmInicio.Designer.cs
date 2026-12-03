namespace CapaPresentacion
{
    partial class frmInicio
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
            this.lblUsuario = new System.Windows.Forms.Label();
            this.btnSocios = new System.Windows.Forms.Button();
            this.btnCuotas = new System.Windows.Forms.Button();
            this.btnAuditoria = new System.Windows.Forms.Button();
            this.btnActualizar = new System.Windows.Forms.Button();
            this.btnCerrarSesion = new System.Windows.Forms.Button();
            this.gbResumen = new System.Windows.Forms.GroupBox();
            this.lblTextoActivos = new System.Windows.Forms.Label();
            this.lblValActivos = new System.Windows.Forms.Label();
            this.lblTextoAlDia = new System.Windows.Forms.Label();
            this.lblValAlDia = new System.Windows.Forms.Label();
            this.lblTextoMorosos = new System.Windows.Forms.Label();
            this.lblValMorosos = new System.Windows.Forms.Label();
            this.lblTextoIngresos = new System.Windows.Forms.Label();
            this.lblValIngresos = new System.Windows.Forms.Label();
            this.lblTextoHoy = new System.Windows.Forms.Label();
            this.lblValHoy = new System.Windows.Forms.Label();
            this.gbIngresosPorDia = new System.Windows.Forms.GroupBox();
            this.lvIngresosPorDia = new System.Windows.Forms.ListView();
            this.colDia = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colCantidad = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.tabListas = new System.Windows.Forms.TabControl();
            this.tabMorosos = new System.Windows.Forms.TabPage();
            this.lvMorosos = new System.Windows.Forms.ListView();
            this.colMorDni = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colMorApellido = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colMorNombre = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colMorTelefono = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colMorPlan = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colMorVence = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colMorDias = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.tabPorVencer = new System.Windows.Forms.TabPage();
            this.lvPorVencer = new System.Windows.Forms.ListView();
            this.colVenDni = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colVenApellido = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colVenNombre = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colVenTelefono = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colVenPlan = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colVenVence = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.colVenDias = ((System.Windows.Forms.ColumnHeader)(new System.Windows.Forms.ColumnHeader()));
            this.panel1 = new System.Windows.Forms.Panel();
            this.gbResumen.SuspendLayout();
            this.gbIngresosPorDia.SuspendLayout();
            this.tabListas.SuspendLayout();
            this.tabMorosos.SuspendLayout();
            this.tabPorVencer.SuspendLayout();
            this.SuspendLayout();
            // 
            // lblUsuario
            // 
            this.lblUsuario.AutoSize = true;
            this.lblUsuario.BorderStyle = System.Windows.Forms.BorderStyle.FixedSingle;
            this.lblUsuario.Location = new System.Drawing.Point(12, 12);
            this.lblUsuario.Name = "lblUsuario";
            this.lblUsuario.Size = new System.Drawing.Size(45, 15);
            this.lblUsuario.TabIndex = 0;
            this.lblUsuario.Text = "Usuario";
            // 
            // btnSocios
            // 
            this.btnSocios.Location = new System.Drawing.Point(12, 40);
            this.btnSocios.Name = "btnSocios";
            this.btnSocios.Size = new System.Drawing.Size(130, 28);
            this.btnSocios.TabIndex = 1;
            this.btnSocios.Text = "Socios y planes";
            this.btnSocios.UseVisualStyleBackColor = true;
            this.btnSocios.Click += new System.EventHandler(this.btnSocios_Click);
            // 
            // btnCuotas
            // 
            this.btnCuotas.Location = new System.Drawing.Point(150, 40);
            this.btnCuotas.Name = "btnCuotas";
            this.btnCuotas.Size = new System.Drawing.Size(130, 28);
            this.btnCuotas.TabIndex = 2;
            this.btnCuotas.Text = "Cuotas e ingreso";
            this.btnCuotas.UseVisualStyleBackColor = true;
            this.btnCuotas.Click += new System.EventHandler(this.btnCuotas_Click);
            // 
            // btnAuditoria
            // 
            this.btnAuditoria.Location = new System.Drawing.Point(288, 40);
            this.btnAuditoria.Name = "btnAuditoria";
            this.btnAuditoria.Size = new System.Drawing.Size(130, 28);
            this.btnAuditoria.TabIndex = 3;
            this.btnAuditoria.Text = "Auditoría";
            this.btnAuditoria.UseVisualStyleBackColor = true;
            this.btnAuditoria.Click += new System.EventHandler(this.btnAuditoria_Click);
            // 
            // btnActualizar
            // 
            this.btnActualizar.Location = new System.Drawing.Point(560, 40);
            this.btnActualizar.Name = "btnActualizar";
            this.btnActualizar.Size = new System.Drawing.Size(110, 28);
            this.btnActualizar.TabIndex = 4;
            this.btnActualizar.Text = "Actualizar";
            this.btnActualizar.UseVisualStyleBackColor = true;
            this.btnActualizar.Click += new System.EventHandler(this.btnActualizar_Click);
            // 
            // btnCerrarSesion
            // 
            this.btnCerrarSesion.Location = new System.Drawing.Point(678, 40);
            this.btnCerrarSesion.Name = "btnCerrarSesion";
            this.btnCerrarSesion.Size = new System.Drawing.Size(110, 28);
            this.btnCerrarSesion.TabIndex = 5;
            this.btnCerrarSesion.Text = "Cerrar sesión";
            this.btnCerrarSesion.UseVisualStyleBackColor = true;
            this.btnCerrarSesion.Click += new System.EventHandler(this.btnCerrarSesion_Click);
            // 
            // gbResumen
            // 
            this.gbResumen.Controls.Add(this.lblTextoActivos);
            this.gbResumen.Controls.Add(this.lblValActivos);
            this.gbResumen.Controls.Add(this.lblTextoAlDia);
            this.gbResumen.Controls.Add(this.lblValAlDia);
            this.gbResumen.Controls.Add(this.lblTextoMorosos);
            this.gbResumen.Controls.Add(this.lblValMorosos);
            this.gbResumen.Controls.Add(this.lblTextoIngresos);
            this.gbResumen.Controls.Add(this.lblValIngresos);
            this.gbResumen.Controls.Add(this.lblTextoHoy);
            this.gbResumen.Controls.Add(this.lblValHoy);
            this.gbResumen.Location = new System.Drawing.Point(12, 80);
            this.gbResumen.Name = "gbResumen";
            this.gbResumen.Size = new System.Drawing.Size(380, 150);
            this.gbResumen.TabIndex = 6;
            this.gbResumen.TabStop = false;
            this.gbResumen.Text = "Resumen";
            // 
            // lblTextoActivos
            // 
            this.lblTextoActivos.AutoSize = true;
            this.lblTextoActivos.Location = new System.Drawing.Point(15, 28);
            this.lblTextoActivos.Name = "lblTextoActivos";
            this.lblTextoActivos.Size = new System.Drawing.Size(79, 13);
            this.lblTextoActivos.TabIndex = 0;
            this.lblTextoActivos.Text = "Socios activos:";
            // 
            // lblValActivos
            // 
            this.lblValActivos.AutoSize = true;
            this.lblValActivos.Location = new System.Drawing.Point(200, 28);
            this.lblValActivos.Name = "lblValActivos";
            this.lblValActivos.Size = new System.Drawing.Size(13, 13);
            this.lblValActivos.TabIndex = 1;
            this.lblValActivos.Text = "0";
            // 
            // lblTextoAlDia
            // 
            this.lblTextoAlDia.AutoSize = true;
            this.lblTextoAlDia.Location = new System.Drawing.Point(15, 50);
            this.lblTextoAlDia.Name = "lblTextoAlDia";
            this.lblTextoAlDia.Size = new System.Drawing.Size(72, 13);
            this.lblTextoAlDia.TabIndex = 2;
            this.lblTextoAlDia.Text = "Socios al día:";
            // 
            // lblValAlDia
            // 
            this.lblValAlDia.AutoSize = true;
            this.lblValAlDia.Location = new System.Drawing.Point(200, 50);
            this.lblValAlDia.Name = "lblValAlDia";
            this.lblValAlDia.Size = new System.Drawing.Size(13, 13);
            this.lblValAlDia.TabIndex = 3;
            this.lblValAlDia.Text = "0";
            // 
            // lblTextoMorosos
            // 
            this.lblTextoMorosos.AutoSize = true;
            this.lblTextoMorosos.Location = new System.Drawing.Point(15, 72);
            this.lblTextoMorosos.Name = "lblTextoMorosos";
            this.lblTextoMorosos.Size = new System.Drawing.Size(50, 13);
            this.lblTextoMorosos.TabIndex = 4;
            this.lblTextoMorosos.Text = "Morosos:";
            // 
            // lblValMorosos
            // 
            this.lblValMorosos.AutoSize = true;
            this.lblValMorosos.Location = new System.Drawing.Point(200, 72);
            this.lblValMorosos.Name = "lblValMorosos";
            this.lblValMorosos.Size = new System.Drawing.Size(13, 13);
            this.lblValMorosos.TabIndex = 5;
            this.lblValMorosos.Text = "0";
            // 
            // lblTextoIngresos
            // 
            this.lblTextoIngresos.AutoSize = true;
            this.lblTextoIngresos.Location = new System.Drawing.Point(15, 94);
            this.lblTextoIngresos.Name = "lblTextoIngresos";
            this.lblTextoIngresos.Size = new System.Drawing.Size(89, 13);
            this.lblTextoIngresos.TabIndex = 6;
            this.lblTextoIngresos.Text = "Ingresos del mes:";
            // 
            // lblValIngresos
            // 
            this.lblValIngresos.AutoSize = true;
            this.lblValIngresos.Location = new System.Drawing.Point(200, 94);
            this.lblValIngresos.Name = "lblValIngresos";
            this.lblValIngresos.Size = new System.Drawing.Size(19, 13);
            this.lblValIngresos.TabIndex = 7;
            this.lblValIngresos.Text = "$0";
            // 
            // lblTextoHoy
            // 
            this.lblTextoHoy.AutoSize = true;
            this.lblTextoHoy.Location = new System.Drawing.Point(15, 116);
            this.lblTextoHoy.Name = "lblTextoHoy";
            this.lblTextoHoy.Size = new System.Drawing.Size(98, 13);
            this.lblTextoHoy.TabIndex = 8;
            this.lblTextoHoy.Text = "Asistencias de hoy:";
            // 
            // lblValHoy
            // 
            this.lblValHoy.AutoSize = true;
            this.lblValHoy.Location = new System.Drawing.Point(200, 116);
            this.lblValHoy.Name = "lblValHoy";
            this.lblValHoy.Size = new System.Drawing.Size(13, 13);
            this.lblValHoy.TabIndex = 9;
            this.lblValHoy.Text = "0";
            // 
            // gbIngresosPorDia
            // 
            this.gbIngresosPorDia.Controls.Add(this.lvIngresosPorDia);
            this.gbIngresosPorDia.Location = new System.Drawing.Point(400, 80);
            this.gbIngresosPorDia.Name = "gbIngresosPorDia";
            this.gbIngresosPorDia.Size = new System.Drawing.Size(388, 150);
            this.gbIngresosPorDia.TabIndex = 7;
            this.gbIngresosPorDia.TabStop = false;
            this.gbIngresosPorDia.Text = "Ingresos de los últimos 7 días";
            // 
            // lvIngresosPorDia
            // 
            this.lvIngresosPorDia.Columns.AddRange(new System.Windows.Forms.ColumnHeader[] {
            this.colDia,
            this.colCantidad});
            this.lvIngresosPorDia.FullRowSelect = true;
            this.lvIngresosPorDia.GridLines = true;
            this.lvIngresosPorDia.HideSelection = false;
            this.lvIngresosPorDia.Location = new System.Drawing.Point(10, 20);
            this.lvIngresosPorDia.MultiSelect = false;
            this.lvIngresosPorDia.Name = "lvIngresosPorDia";
            this.lvIngresosPorDia.Size = new System.Drawing.Size(368, 120);
            this.lvIngresosPorDia.TabIndex = 0;
            this.lvIngresosPorDia.UseCompatibleStateImageBehavior = false;
            this.lvIngresosPorDia.View = System.Windows.Forms.View.Details;
            // 
            // colDia
            // 
            this.colDia.Text = "Día";
            this.colDia.Width = 150;
            // 
            // colCantidad
            // 
            this.colCantidad.Text = "Ingresos";
            this.colCantidad.Width = 150;
            // 
            // tabListas
            // 
            this.tabListas.Controls.Add(this.tabMorosos);
            this.tabListas.Controls.Add(this.tabPorVencer);
            this.tabListas.Location = new System.Drawing.Point(12, 240);
            this.tabListas.Name = "tabListas";
            this.tabListas.SelectedIndex = 0;
            this.tabListas.Size = new System.Drawing.Size(776, 290);
            this.tabListas.TabIndex = 8;
            // 
            // tabMorosos
            // 
            this.tabMorosos.Controls.Add(this.lvMorosos);
            this.tabMorosos.Location = new System.Drawing.Point(4, 22);
            this.tabMorosos.Name = "tabMorosos";
            this.tabMorosos.Padding = new System.Windows.Forms.Padding(3);
            this.tabMorosos.Size = new System.Drawing.Size(768, 264);
            this.tabMorosos.TabIndex = 0;
            this.tabMorosos.Text = "Morosos";
            this.tabMorosos.UseVisualStyleBackColor = true;
            // 
            // lvMorosos
            // 
            this.lvMorosos.Columns.AddRange(new System.Windows.Forms.ColumnHeader[] {
            this.colMorDni,
            this.colMorApellido,
            this.colMorNombre,
            this.colMorTelefono,
            this.colMorPlan,
            this.colMorVence,
            this.colMorDias});
            this.lvMorosos.Dock = System.Windows.Forms.DockStyle.Fill;
            this.lvMorosos.FullRowSelect = true;
            this.lvMorosos.GridLines = true;
            this.lvMorosos.HideSelection = false;
            this.lvMorosos.Location = new System.Drawing.Point(3, 3);
            this.lvMorosos.MultiSelect = false;
            this.lvMorosos.Name = "lvMorosos";
            this.lvMorosos.Size = new System.Drawing.Size(762, 258);
            this.lvMorosos.TabIndex = 0;
            this.lvMorosos.UseCompatibleStateImageBehavior = false;
            this.lvMorosos.View = System.Windows.Forms.View.Details;
            // 
            // colMorDni
            // 
            this.colMorDni.Text = "DNI";
            this.colMorDni.Width = 80;
            // 
            // colMorApellido
            // 
            this.colMorApellido.Text = "Apellido";
            this.colMorApellido.Width = 120;
            // 
            // colMorNombre
            // 
            this.colMorNombre.Text = "Nombre";
            this.colMorNombre.Width = 120;
            // 
            // colMorTelefono
            // 
            this.colMorTelefono.Text = "Teléfono";
            this.colMorTelefono.Width = 100;
            // 
            // colMorPlan
            // 
            this.colMorPlan.Text = "Plan";
            this.colMorPlan.Width = 140;
            // 
            // colMorVence
            // 
            this.colMorVence.Text = "Venció";
            this.colMorVence.Width = 90;
            // 
            // colMorDias
            // 
            this.colMorDias.Text = "Días de atraso";
            this.colMorDias.Width = 90;
            // 
            // tabPorVencer
            // 
            this.tabPorVencer.Controls.Add(this.lvPorVencer);
            this.tabPorVencer.Location = new System.Drawing.Point(4, 22);
            this.tabPorVencer.Name = "tabPorVencer";
            this.tabPorVencer.Padding = new System.Windows.Forms.Padding(3);
            this.tabPorVencer.Size = new System.Drawing.Size(768, 264);
            this.tabPorVencer.TabIndex = 1;
            this.tabPorVencer.Text = "Vencen en 7 días";
            this.tabPorVencer.UseVisualStyleBackColor = true;
            // 
            // lvPorVencer
            // 
            this.lvPorVencer.Columns.AddRange(new System.Windows.Forms.ColumnHeader[] {
            this.colVenDni,
            this.colVenApellido,
            this.colVenNombre,
            this.colVenTelefono,
            this.colVenPlan,
            this.colVenVence,
            this.colVenDias});
            this.lvPorVencer.Dock = System.Windows.Forms.DockStyle.Fill;
            this.lvPorVencer.FullRowSelect = true;
            this.lvPorVencer.GridLines = true;
            this.lvPorVencer.HideSelection = false;
            this.lvPorVencer.Location = new System.Drawing.Point(3, 3);
            this.lvPorVencer.MultiSelect = false;
            this.lvPorVencer.Name = "lvPorVencer";
            this.lvPorVencer.Size = new System.Drawing.Size(762, 258);
            this.lvPorVencer.TabIndex = 0;
            this.lvPorVencer.UseCompatibleStateImageBehavior = false;
            this.lvPorVencer.View = System.Windows.Forms.View.Details;
            // 
            // colVenDni
            // 
            this.colVenDni.Text = "DNI";
            this.colVenDni.Width = 80;
            // 
            // colVenApellido
            // 
            this.colVenApellido.Text = "Apellido";
            this.colVenApellido.Width = 120;
            // 
            // colVenNombre
            // 
            this.colVenNombre.Text = "Nombre";
            this.colVenNombre.Width = 120;
            // 
            // colVenTelefono
            // 
            this.colVenTelefono.Text = "Teléfono";
            this.colVenTelefono.Width = 100;
            // 
            // colVenPlan
            // 
            this.colVenPlan.Text = "Plan";
            this.colVenPlan.Width = 140;
            // 
            // colVenVence
            // 
            this.colVenVence.Text = "Vence";
            this.colVenVence.Width = 90;
            // 
            // colVenDias
            // 
            this.colVenDias.Text = "Días restantes";
            this.colVenDias.Width = 90;
            // 
            // panel1
            // 
            this.panel1.BackColor = System.Drawing.Color.DarkRed;
            this.panel1.Location = new System.Drawing.Point(-8, 0);
            this.panel1.Name = "panel1";
            this.panel1.Size = new System.Drawing.Size(813, 548);
            this.panel1.TabIndex = 10;
            // 
            // frmInicio
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(800, 540);
            this.Controls.Add(this.lblUsuario);
            this.Controls.Add(this.btnSocios);
            this.Controls.Add(this.btnCuotas);
            this.Controls.Add(this.btnAuditoria);
            this.Controls.Add(this.btnActualizar);
            this.Controls.Add(this.btnCerrarSesion);
            this.Controls.Add(this.gbResumen);
            this.Controls.Add(this.gbIngresosPorDia);
            this.Controls.Add(this.tabListas);
            this.Controls.Add(this.panel1);
            this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedSingle;
            this.MaximizeBox = false;
            this.Name = "frmInicio";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Gym Control - Inicio";
            this.Load += new System.EventHandler(this.frmInicio_Load);
            this.gbResumen.ResumeLayout(false);
            this.gbResumen.PerformLayout();
            this.gbIngresosPorDia.ResumeLayout(false);
            this.tabListas.ResumeLayout(false);
            this.tabMorosos.ResumeLayout(false);
            this.tabPorVencer.ResumeLayout(false);
            this.ResumeLayout(false);
            this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.Label lblUsuario;
        private System.Windows.Forms.Button btnSocios;
        private System.Windows.Forms.Button btnCuotas;
        private System.Windows.Forms.Button btnAuditoria;
        private System.Windows.Forms.Button btnActualizar;
        private System.Windows.Forms.Button btnCerrarSesion;
        private System.Windows.Forms.GroupBox gbResumen;
        private System.Windows.Forms.Label lblTextoActivos;
        private System.Windows.Forms.Label lblValActivos;
        private System.Windows.Forms.Label lblTextoAlDia;
        private System.Windows.Forms.Label lblValAlDia;
        private System.Windows.Forms.Label lblTextoMorosos;
        private System.Windows.Forms.Label lblValMorosos;
        private System.Windows.Forms.Label lblTextoIngresos;
        private System.Windows.Forms.Label lblValIngresos;
        private System.Windows.Forms.Label lblTextoHoy;
        private System.Windows.Forms.Label lblValHoy;
        private System.Windows.Forms.GroupBox gbIngresosPorDia;
        private System.Windows.Forms.ListView lvIngresosPorDia;
        private System.Windows.Forms.TabControl tabListas;
        private System.Windows.Forms.TabPage tabMorosos;
        private System.Windows.Forms.TabPage tabPorVencer;
        private System.Windows.Forms.ListView lvMorosos;
        private System.Windows.Forms.ListView lvPorVencer;
        private System.Windows.Forms.ColumnHeader colDia;
        private System.Windows.Forms.ColumnHeader colCantidad;
        private System.Windows.Forms.ColumnHeader colMorDni;
        private System.Windows.Forms.ColumnHeader colMorApellido;
        private System.Windows.Forms.ColumnHeader colMorNombre;
        private System.Windows.Forms.ColumnHeader colMorTelefono;
        private System.Windows.Forms.ColumnHeader colMorPlan;
        private System.Windows.Forms.ColumnHeader colMorVence;
        private System.Windows.Forms.ColumnHeader colMorDias;
        private System.Windows.Forms.ColumnHeader colVenDni;
        private System.Windows.Forms.ColumnHeader colVenApellido;
        private System.Windows.Forms.ColumnHeader colVenNombre;
        private System.Windows.Forms.ColumnHeader colVenTelefono;
        private System.Windows.Forms.ColumnHeader colVenPlan;
        private System.Windows.Forms.ColumnHeader colVenVence;
        private System.Windows.Forms.ColumnHeader colVenDias;
        private System.Windows.Forms.Panel panel1;
    }
}
