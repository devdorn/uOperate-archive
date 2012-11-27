// =============================================================================================
//    uOperate Core Library
//    © Copyright 2012. UrwTec IT-Beratung und IT-Dienstleistungen GmbH.
//    All rights reserved.
//
//    This code and information is provided "as is" without warranty of any kind, either 
//    expressed or implied, including but not limited to the implied warranties of 
//    merchantability and or fitness for a particular purpose.
// =============================================================================================
using System;
using System.ComponentModel;
using System.Configuration;
using System.Drawing;
using uOperate.TSMServer.Core.Helpers;

namespace uOperate.TSMServer.Core.Dsm {

    #region Class DsmCommandProcessorConfig
    // -------------------------------------------------------------------------
    /// <summary>
    /// Verwaltung der Konfigurationseinstellungen des administrativen Clients 
    /// dsmadmc des Tivoli Storage Managers.
    /// </summary>
    // -------------------------------------------------------------------------
    public sealed partial class DsmCommandProcessorConfig: DsmConfigBase {

        #region Fields
        #endregion


        #region Constructors
        /// <summary>
        /// Konstruktor.
        /// </summary>
        public DsmCommandProcessorConfig() :
            this( Properties.Resources.DsmadmcConfigDefaultName ) {
        }

        /// <summary>
        /// Konstruktor.
        /// </summary>
        /// <param name="name">
        /// Name der zu verwaltenden Verbindung.
        /// </param>
        /// <see cref="uOperate.TSMServer.Core.Dsm.DsmConfigBase"/>
        public DsmCommandProcessorConfig( string name )
            : base( name ) {
            // Initialisierungen
            this.dp = new DPAPIWrapper( DPAPIWrapper.Store.USE_MACHINE_STORE );
            GetValues();
        }
        #endregion


        #region Public and protected properties
        #endregion


        #region Methods
        /// <summary>
        /// Speichert die Werte der Eigenschaften permanent in der Konfiguration
        /// des Benutzers.
        /// </summary>
        /// <returns>
        /// true, wenn Eigenschaftwerte gespeichert wurden.
        /// </returns>
        public bool Save() {
            // NIY: DsmCommandProcessorConfig.Save
            return ( true );
        }

        /// <summary>
        /// Stellt die Standardwerte der Eigenschaften aus der Konfiguration
        /// des Benutzers wieder her.
        /// </summary>
        /// <returns>
        /// true, wenn Eigenschaftwerte wiederhergestellt wurden.
        /// </returns>
        public bool Reset() {
            // NIY: DsmCommandProcessorConfig.Reset
            return ( true );
        }
        #endregion


        #region Events
        #endregion


        #region Explicit interface implementations
        #endregion


        #region Internal members (methods, properties, events, constructors, fields)
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        // Ver- und Entschlüsselung
        private DPAPIWrapper dp;
        // Verbindungsinformationen
        private string serverAddress;
        private string tcpServerName;
        private ushort tcpPort;
        private string userId;
        private string password;
        // Darstellung
        // Fonts
        private Font fontError;
        private Font fontWarning;
        private Font fontInformation;
        private Font fontInput;
        private Font fontOutput;
        // Hintergrundfarben
        private Color bgError;
        private Color bgWarning;
        private Color bgInformation;
        private Color bgInput;
        private Color bgOutput;
        // Vordergrundfarben
        private Color fgError;
        private Color fgWarning;
        private Color fgInformation;
        private Color fgInput;
        private Color fgOutput;

        // Ermittlung der Werte der Eigenschaften aus der Benutzerkonfiguration.
        private void GetValues() {
            // NIY: DsmCommandProcessorConfig.GetValues
            // Vergindungsinformationen
            this.serverAddress = string.Empty;
            this.tcpServerName = string.Empty;
            this.tcpPort = 0;
            this.userId = "admin";
            this.password = string.Empty;
            // Darstellung
            // Fonts
            // Der FontEditor der PropertyGrid Komponente liefert für GdiCharSet 
            // 0 zurück, Für den DefaultValue-Vergleich muss der Wert 1 sein, 
            // da das DefaultValue-Attribut für GdiCharset 1 annimmt. Die 
            // folgende Umgehungslösung wird für alle Eigenschaften vom Typ Font 
            // angewendet.
            this.fontError = new Font( "Verdana", 8.25f, FontStyle.Regular,
                GraphicsUnit.Point, (byte)1, false );
            this.fontWarning = new Font( "Verdana", 8.25f, FontStyle.Regular,
                GraphicsUnit.Point, (byte)1, false );
            this.fontInformation = new Font( "Verdana", 8.25f,
                FontStyle.Regular, GraphicsUnit.Point, (byte)1, false );
            this.fontInput = new Font( "Verdana", 8.25f, FontStyle.Regular,
                GraphicsUnit.Point, (byte)1, false );
            this.fontOutput = new Font( "Verdana", 8.25f, FontStyle.Regular,
                GraphicsUnit.Point, (byte)1, false );
            // Hintergrundfarben
            this.bgError = SystemColors.Window;
            this.bgWarning = SystemColors.Window;
            this.bgInformation = SystemColors.Window;
            this.bgInput = SystemColors.Window;
            this.bgOutput = SystemColors.Window;
            // Vordergrundfarben
            this.fgError = Color.Red;
            this.fgWarning = Color.Blue;
            this.fgInformation = Color.Green;
            this.fgInput = Color.Gray;
            this.fgOutput = SystemColors.WindowText;
        }

        // Schreibt die Werte der Eingenschaften in die Benutzerkonfiguration.
        private void SetValues() {
            // NIY: DsmCommandProcessorConfig.SetValues
            // Verbindungsinformationen
            // Darstellung
            // Font
        }
        #endregion
    }
    #endregion
}
