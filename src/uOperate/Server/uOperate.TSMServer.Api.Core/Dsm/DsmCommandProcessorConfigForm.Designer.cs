namespace UnfinishedProjects.Tsmot.Core.Dsm {
    partial class DsmCommandProcessorConfigForm {
        /// <summary>
        /// Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose( bool disposing ) {
            if ( disposing && ( components != null ) ) {
                components.Dispose();
            }
            base.Dispose( disposing );
        }

        #region Windows Form Designer generated code

        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent() {
            this.statusStripMain = new System.Windows.Forms.StatusStrip();
            this.toolStripStatusLabelMessage = new System.Windows.Forms.ToolStripStatusLabel();
            this.toolStripMain = new System.Windows.Forms.ToolStrip();
            this.toolStripButtonSave = new System.Windows.Forms.ToolStripButton();
            this.toolStripSeparator01 = new System.Windows.Forms.ToolStripSeparator();
            this.toolStripDropDownButtonUndo = new System.Windows.Forms.ToolStripDropDownButton();
            this.toolStripMenuItemUndoLast = new System.Windows.Forms.ToolStripMenuItem();
            this.toolStripMenuItemUndoAll = new System.Windows.Forms.ToolStripMenuItem();
            this.toolStripMenuItem1 = new System.Windows.Forms.ToolStripSeparator();
            this.toolStripMenuItemUndoReset = new System.Windows.Forms.ToolStripMenuItem();
            this.toolStripSeparator02 = new System.Windows.Forms.ToolStripSeparator();
            this.toolStripButtonClose = new System.Windows.Forms.ToolStripButton();
            this.toolStripComboBoxConfigName = new System.Windows.Forms.ToolStripComboBox();
            this.toolStripButtonNew = new System.Windows.Forms.ToolStripButton();
            this.toolStripButtonDelete = new System.Windows.Forms.ToolStripButton();
            this.toolStripSeparator03 = new System.Windows.Forms.ToolStripSeparator();
            this.propertyGridMain = new System.Windows.Forms.PropertyGrid();
            this.statusStripMain.SuspendLayout();
            this.toolStripMain.SuspendLayout();
            this.SuspendLayout();
            // 
            // statusStripMain
            // 
            this.statusStripMain.Items.AddRange( new System.Windows.Forms.ToolStripItem[] {
            this.toolStripStatusLabelMessage} );
            this.statusStripMain.Location = new System.Drawing.Point( 0, 626 );
            this.statusStripMain.Name = "statusStripMain";
            this.statusStripMain.RenderMode = System.Windows.Forms.ToolStripRenderMode.ManagerRenderMode;
            this.statusStripMain.Size = new System.Drawing.Size( 534, 22 );
            this.statusStripMain.SizingGrip = false;
            this.statusStripMain.TabIndex = 0;
            this.statusStripMain.Text = "Statusmeldungen";
            // 
            // toolStripStatusLabelMessage
            // 
            this.toolStripStatusLabelMessage.ImageAlign = System.Drawing.ContentAlignment.MiddleLeft;
            this.toolStripStatusLabelMessage.Margin = new System.Windows.Forms.Padding( 2, 3, 0, 2 );
            this.toolStripStatusLabelMessage.Name = "toolStripStatusLabelMessage";
            this.toolStripStatusLabelMessage.Size = new System.Drawing.Size( 517, 17 );
            this.toolStripStatusLabelMessage.Spring = true;
            this.toolStripStatusLabelMessage.Text = "Statusmeldungen";
            this.toolStripStatusLabelMessage.TextAlign = System.Drawing.ContentAlignment.MiddleLeft;
            // 
            // toolStripMain
            // 
            this.toolStripMain.GripStyle = System.Windows.Forms.ToolStripGripStyle.Hidden;
            this.toolStripMain.Items.AddRange( new System.Windows.Forms.ToolStripItem[] {
            this.toolStripButtonSave,
            this.toolStripSeparator01,
            this.toolStripDropDownButtonUndo,
            this.toolStripSeparator02,
            this.toolStripButtonClose,
            this.toolStripComboBoxConfigName,
            this.toolStripButtonNew,
            this.toolStripButtonDelete,
            this.toolStripSeparator03} );
            this.toolStripMain.Location = new System.Drawing.Point( 0, 0 );
            this.toolStripMain.Name = "toolStripMain";
            this.toolStripMain.Size = new System.Drawing.Size( 534, 25 );
            this.toolStripMain.TabIndex = 2;
            this.toolStripMain.Text = "ToolStrip";
            // 
            // toolStripButtonSave
            // 
            this.toolStripButtonSave.AutoSize = false;
            this.toolStripButtonSave.AutoToolTip = false;
            this.toolStripButtonSave.Image = global::UnfinishedProjects.Tsmot.Core.Properties.Resources.ToolbarSave;
            this.toolStripButtonSave.ImageTransparentColor = System.Drawing.Color.Magenta;
            this.toolStripButtonSave.Name = "toolStripButtonSave";
            this.toolStripButtonSave.Size = new System.Drawing.Size( 73, 22 );
            this.toolStripButtonSave.Text = "speichern";
            this.toolStripButtonSave.TextAlign = System.Drawing.ContentAlignment.MiddleLeft;
            this.toolStripButtonSave.ToolTipText = "alle Änderungen speichern (Ctrl+S)";
            this.toolStripButtonSave.Click += new System.EventHandler( this.toolStripButtonSave_Click );
            // 
            // toolStripSeparator01
            // 
            this.toolStripSeparator01.Name = "toolStripSeparator01";
            this.toolStripSeparator01.Size = new System.Drawing.Size( 6, 25 );
            // 
            // toolStripDropDownButtonUndo
            // 
            this.toolStripDropDownButtonUndo.AutoToolTip = false;
            this.toolStripDropDownButtonUndo.DoubleClickEnabled = true;
            this.toolStripDropDownButtonUndo.DropDownItems.AddRange( new System.Windows.Forms.ToolStripItem[] {
            this.toolStripMenuItemUndoLast,
            this.toolStripMenuItemUndoAll,
            this.toolStripMenuItem1,
            this.toolStripMenuItemUndoReset} );
            this.toolStripDropDownButtonUndo.Image = global::UnfinishedProjects.Tsmot.Core.Properties.Resources.ToolbarUndo;
            this.toolStripDropDownButtonUndo.ImageTransparentColor = System.Drawing.Color.Magenta;
            this.toolStripDropDownButtonUndo.Name = "toolStripDropDownButtonUndo";
            this.toolStripDropDownButtonUndo.Size = new System.Drawing.Size( 88, 22 );
            this.toolStripDropDownButtonUndo.Text = "rückgängig";
            this.toolStripDropDownButtonUndo.TextAlign = System.Drawing.ContentAlignment.MiddleLeft;
            this.toolStripDropDownButtonUndo.ToolTipText = "vorgenommene Änderungen rückgängig machen";
            this.toolStripDropDownButtonUndo.DoubleClick += new System.EventHandler( this.toolStripDropDownButtonUndo_DoubleClick );
            // 
            // toolStripMenuItemUndoLast
            // 
            this.toolStripMenuItemUndoLast.Name = "toolStripMenuItemUndoLast";
            this.toolStripMenuItemUndoLast.ShortcutKeys = ( (System.Windows.Forms.Keys)( ( System.Windows.Forms.Keys.Control | System.Windows.Forms.Keys.Z ) ) );
            this.toolStripMenuItemUndoLast.Size = new System.Drawing.Size( 246, 22 );
            this.toolStripMenuItemUndoLast.Text = "letzte Änderung";
            this.toolStripMenuItemUndoLast.Click += new System.EventHandler( this.toolStripMenuItemUndoLast_Click );
            // 
            // toolStripMenuItemUndoAll
            // 
            this.toolStripMenuItemUndoAll.Name = "toolStripMenuItemUndoAll";
            this.toolStripMenuItemUndoAll.ShortcutKeys = ( (System.Windows.Forms.Keys)( ( ( System.Windows.Forms.Keys.Control | System.Windows.Forms.Keys.Shift )
                        | System.Windows.Forms.Keys.Z ) ) );
            this.toolStripMenuItemUndoAll.Size = new System.Drawing.Size( 246, 22 );
            this.toolStripMenuItemUndoAll.Text = "alle Änderungen";
            this.toolStripMenuItemUndoAll.Click += new System.EventHandler( this.toolStripMenuItemUndoAll_Click );
            // 
            // toolStripMenuItem1
            // 
            this.toolStripMenuItem1.Name = "toolStripMenuItem1";
            this.toolStripMenuItem1.Size = new System.Drawing.Size( 243, 6 );
            // 
            // toolStripMenuItemUndoReset
            // 
            this.toolStripMenuItemUndoReset.Name = "toolStripMenuItemUndoReset";
            this.toolStripMenuItemUndoReset.ShortcutKeys = ( (System.Windows.Forms.Keys)( ( ( ( System.Windows.Forms.Keys.Control | System.Windows.Forms.Keys.Alt )
                        | System.Windows.Forms.Keys.Shift )
                        | System.Windows.Forms.Keys.Z ) ) );
            this.toolStripMenuItemUndoReset.Size = new System.Drawing.Size( 246, 22 );
            this.toolStripMenuItemUndoReset.Text = "Standardwerte";
            this.toolStripMenuItemUndoReset.Click += new System.EventHandler( this.toolStripMenuItemUndoReset_Click );
            // 
            // toolStripSeparator02
            // 
            this.toolStripSeparator02.Margin = new System.Windows.Forms.Padding( 0, 0, 2, 0 );
            this.toolStripSeparator02.Name = "toolStripSeparator02";
            this.toolStripSeparator02.Size = new System.Drawing.Size( 6, 25 );
            // 
            // toolStripButtonClose
            // 
            this.toolStripButtonClose.Alignment = System.Windows.Forms.ToolStripItemAlignment.Right;
            this.toolStripButtonClose.Image = global::UnfinishedProjects.Tsmot.Core.Properties.Resources.ToolbarClose;
            this.toolStripButtonClose.ImageTransparentColor = System.Drawing.Color.Black;
            this.toolStripButtonClose.Name = "toolStripButtonClose";
            this.toolStripButtonClose.Size = new System.Drawing.Size( 71, 22 );
            this.toolStripButtonClose.Text = "schließen";
            this.toolStripButtonClose.TextAlign = System.Drawing.ContentAlignment.MiddleLeft;
            this.toolStripButtonClose.ToolTipText = "Dialog beenden (Alt+F4)";
            this.toolStripButtonClose.Click += new System.EventHandler( this.toolStripButtonClose_Click );
            // 
            // toolStripComboBoxConfigName
            // 
            this.toolStripComboBoxConfigName.AutoToolTip = true;
            this.toolStripComboBoxConfigName.Name = "toolStripComboBoxConfigName";
            this.toolStripComboBoxConfigName.Size = new System.Drawing.Size( 190, 25 );
            this.toolStripComboBoxConfigName.ToolTipText = "Name der Verbindungkonfiguration für diesen Server";
            // 
            // toolStripButtonNew
            // 
            this.toolStripButtonNew.DisplayStyle = System.Windows.Forms.ToolStripItemDisplayStyle.Image;
            this.toolStripButtonNew.Image = global::UnfinishedProjects.Tsmot.Core.Properties.Resources.ToolbarNew;
            this.toolStripButtonNew.ImageTransparentColor = System.Drawing.Color.Magenta;
            this.toolStripButtonNew.Margin = new System.Windows.Forms.Padding( 2, 1, 0, 2 );
            this.toolStripButtonNew.Name = "toolStripButtonNew";
            this.toolStripButtonNew.Size = new System.Drawing.Size( 23, 22 );
            this.toolStripButtonNew.Text = "neu";
            this.toolStripButtonNew.TextAlign = System.Drawing.ContentAlignment.MiddleLeft;
            this.toolStripButtonNew.ToolTipText = "neue Verbindungskonfiguration erzeugen (Ctrl+N)";
            this.toolStripButtonNew.Click += new System.EventHandler( this.toolStripButtonNew_Click );
            // 
            // toolStripButtonDelete
            // 
            this.toolStripButtonDelete.DisplayStyle = System.Windows.Forms.ToolStripItemDisplayStyle.Image;
            this.toolStripButtonDelete.Image = global::UnfinishedProjects.Tsmot.Core.Properties.Resources.ToolbarDelete;
            this.toolStripButtonDelete.ImageTransparentColor = System.Drawing.Color.Magenta;
            this.toolStripButtonDelete.Margin = new System.Windows.Forms.Padding( 2, 1, 0, 2 );
            this.toolStripButtonDelete.Name = "toolStripButtonDelete";
            this.toolStripButtonDelete.Size = new System.Drawing.Size( 23, 22 );
            this.toolStripButtonDelete.Text = "löschen";
            this.toolStripButtonDelete.TextAlign = System.Drawing.ContentAlignment.MiddleLeft;
            this.toolStripButtonDelete.ToolTipText = "Verbindungkonfiguration für diesen Server löschen (Ctrl+D)";
            this.toolStripButtonDelete.Click += new System.EventHandler( this.toolStripButtonDelete_Click );
            // 
            // toolStripSeparator03
            // 
            this.toolStripSeparator03.Margin = new System.Windows.Forms.Padding( 0, 0, 32, 0 );
            this.toolStripSeparator03.Name = "toolStripSeparator03";
            this.toolStripSeparator03.Size = new System.Drawing.Size( 6, 25 );
            // 
            // propertyGridMain
            // 
            this.propertyGridMain.Dock = System.Windows.Forms.DockStyle.Fill;
            this.propertyGridMain.Location = new System.Drawing.Point( 0, 25 );
            this.propertyGridMain.Name = "propertyGridMain";
            this.propertyGridMain.PropertySort = System.Windows.Forms.PropertySort.Categorized;
            this.propertyGridMain.Size = new System.Drawing.Size( 534, 601 );
            this.propertyGridMain.TabIndex = 1;
            this.propertyGridMain.ToolbarVisible = false;
            this.propertyGridMain.ViewBackColor = System.Drawing.Color.WhiteSmoke;
            this.propertyGridMain.SelectedGridItemChanged += new System.Windows.Forms.SelectedGridItemChangedEventHandler( this.propertyGridMain_SelectedGridItemChanged );
            this.propertyGridMain.PropertyValueChanged += new System.Windows.Forms.PropertyValueChangedEventHandler( this.propertyGridMain_PropertyValueChanged );
            // 
            // DsmCommandProcessorConfigForm
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF( 7F, 13F );
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size( 534, 648 );
            this.Controls.Add( this.propertyGridMain );
            this.Controls.Add( this.toolStripMain );
            this.Controls.Add( this.statusStripMain );
            this.Font = new System.Drawing.Font( "Verdana", 8.25F, System.Drawing.FontStyle.Regular, System.Drawing.GraphicsUnit.Point, ( (byte)( 0 ) ) );
            this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.FixedToolWindow;
            this.MaximizeBox = false;
            this.MinimizeBox = false;
            this.Name = "DsmCommandProcessorConfigForm";
            this.ShowIcon = false;
            this.ShowInTaskbar = false;
            this.SizeGripStyle = System.Windows.Forms.SizeGripStyle.Hide;
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Konfiguration Tivoli Storage Manager Verbindungen";
            this.Load += new System.EventHandler( this.DsmCommandProcessorConfigForm_Load );
            this.KeyUp += new System.Windows.Forms.KeyEventHandler( this.DsmCommandProcessorConfigForm_KeyUp );
            this.FormClosing += new System.Windows.Forms.FormClosingEventHandler( this.DsmCommandProcessorConfigForm_FormClosing );
            this.statusStripMain.ResumeLayout( false );
            this.statusStripMain.PerformLayout();
            this.toolStripMain.ResumeLayout( false );
            this.toolStripMain.PerformLayout();
            this.ResumeLayout( false );
            this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.StatusStrip statusStripMain;
        private System.Windows.Forms.ToolStripStatusLabel toolStripStatusLabelMessage;
        private System.Windows.Forms.ToolStrip toolStripMain;
        private System.Windows.Forms.ToolStripButton toolStripButtonSave;
        private System.Windows.Forms.ToolStripSeparator toolStripSeparator01;
        private System.Windows.Forms.ToolStripDropDownButton toolStripDropDownButtonUndo;
        private System.Windows.Forms.ToolStripSeparator toolStripSeparator02;
        private System.Windows.Forms.ToolStripButton toolStripButtonDelete;
        private System.Windows.Forms.ToolStripMenuItem toolStripMenuItemUndoLast;
        private System.Windows.Forms.ToolStripMenuItem toolStripMenuItemUndoAll;
        private System.Windows.Forms.ToolStripSeparator toolStripMenuItem1;
        private System.Windows.Forms.ToolStripMenuItem toolStripMenuItemUndoReset;
        private System.Windows.Forms.ToolStripComboBox toolStripComboBoxConfigName;
        private System.Windows.Forms.PropertyGrid propertyGridMain;
        private System.Windows.Forms.ToolStripSeparator toolStripSeparator03;
        private System.Windows.Forms.ToolStripButton toolStripButtonClose;
        private System.Windows.Forms.ToolStripButton toolStripButtonNew;
    }
}