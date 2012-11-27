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
using System.Text;
using System.Diagnostics;
using Microsoft.Win32;

namespace uOperate.TSMServer.Core.Dsm {

    #region Class DsmCommandProcessor
    // -------------------------------------------------------------------------
    /// <summary>
    /// Klasse, die die Schnittstelle zu dem administrativen Client dsmadmc des 
    /// Tivoli Storage Managers bereitstellt.
    /// </summary>
    // -------------------------------------------------------------------------
    public class DsmCommandProcessor {

        #region Constructors
        /// <summary>
        /// Standardkonstruktor.
        /// </summary>
        public DsmCommandProcessor()
            : this( false ) {
        }

        /// <summary>
        /// Konstruktor.
        /// </summary>
        /// <param name="isConsole">
        /// Legt fest, ob dsmadmc im Konsolenmodus betrieben werden soll (true) 
        /// (siehe dazu: Tivoli Storage Mananager 5.5, Administrator’s 
        /// Reference, Entering Administrative Commands).
        /// </param>
        public DsmCommandProcessor( bool isConsole ) {
            Debug.WriteLine( string.Format( "DsmCommandProcessor Construktor Start - isConsole={0}", isConsole.ToString() ) );
            // Initialisierung der privaten Felder
            this.isConsole = isConsole;
            this.isRunning = false;
            this.userId = string.Empty;
            this.password = string.Empty;
            this.serverAddress = string.Empty;
            this.tcpPort = 0;
            this.tcpServerAddress = string.Empty;
            // Name der ausführbaren Datei ermitteln (steht in Registry)
            this.workingDirectory = string.Empty;
            this.fileName = string.Empty;
            using ( RegistryKey r = Registry.LocalMachine.OpenSubKey(
                Properties.Resources.RegKeyTsmAdminClient ) ) {
                if ( r != null ) {
                    string v = (string)r.GetValue(
                        Properties.Resources.RegValueTsmAdminClientPath );
                    if ( !string.IsNullOrEmpty( v ) ) {
                        this.workingDirectory = v;
                        this.fileName = string.Format(
                            Properties.Resources.FmtTsmAdminClientFileName, v );
                    }
                }
            }
            Debug.WriteLine( string.Format( "DsmCommandProcessor Constructor End - workingDirectory='{0}', fileName='{1}'", this.workingDirectory, this.fileName ) );
        }
        #endregion


        #region Public and protected properties
        /// <summary>
        /// Zeigt an, dsmadmc im Konsolenmode betrieben wird (siehe dazu: 
        /// Tivoli Storage Mananager 5.5, Administrator’s Reference, Entering 
        /// Administrative Commands). 
        /// </summary>
        public bool IsConsole {
            get {
                return ( this.isConsole );
            }
        }

        /// <summary>
        /// Dateiname des zu startenden Prozesses dsmadmc.
        /// </summary>
        public string FileName {
            get {
                return ( this.fileName );
            }
        }

        /// <summary>
        /// Arbeitsverzeichnis des zu startenden Prozesses dsmadmc.
        /// </summary>
        public string WorkingDirectory {
            get {
                return ( this.workingDirectory );
            }
        }

        /// <summary>
        /// Zeigt an, ob der Prozess dsmadmc existiert.
        /// </summary>
        public bool IsRunning {
            get {
                return ( this.isRunning );
            }
        }

        /// <summary>
        /// Kommandoazeilenoption dsmadmc: Administrative Benutzerkennung.
        /// </summary>
        /// <exception cref="System.InvalidOperationException">
        /// Wird ausgelöst, wenn der Prozess bereits ausgeführt wird.
        /// </exception>
        public string UserId {
            get {
                return ( this.userId );
            }
            set {
                if ( this.isRunning == true ) {
                    throw new System.InvalidOperationException( string.Format(
                        Properties.Resources.MsgRunningProcessSetPropertyFailed,
                        "UserId" ) );
                }
                if ( string.IsNullOrEmpty( value ) == true ) {
                    this.userId = string.Empty;
                } else {
                    this.userId = value.Trim();
                }
            }
        }

        /// <summary>
        /// Kommandoazeilenoption dsmadmc: Passwort der administrativen 
        /// Benutzerkennung.
        /// </summary>
        /// <exception cref="System.InvalidOperationException">
        /// Wird ausgelöst, wenn der Prozess bereits ausgeführt wird.
        /// </exception>
        public string Password {
            get {
                return ( this.password );
            }
            set {
                if ( this.isRunning == true ) {
                    throw new System.InvalidOperationException( string.Format(
                        Properties.Resources.MsgRunningProcessSetPropertyFailed,
                        "Password" ) );
                }
                this.password = value;
            }
        }

        /// <summary>
        /// Kommandoazeilenoption dsmadmc: Name der Tivoli Storage Manager 
        /// Instanz.
        /// </summary>
        /// <exception cref="System.InvalidOperationException">
        /// Wird ausgelöst, wenn der Prozess bereits ausgeführt wird.
        /// </exception>
        public string ServerAddress {
            get {
                return ( this.serverAddress );
            }
            set {
                if ( this.isRunning == true ) {
                    throw new System.InvalidOperationException( string.Format(
                        Properties.Resources.MsgRunningProcessSetPropertyFailed,
                        "ServerAddress" ) );
                }
                if ( string.IsNullOrEmpty( value ) == true ) {
                    this.serverAddress = string.Empty;
                } else {
                    this.serverAddress = value.Trim();
                }
            }
        }

        /// <summary>
        /// Kommandoazeilenoption dsmadmc: TCP/IP Port der Tivoli Storage 
        /// Manager Instanz.
        /// </summary>
        /// <exception cref="System.InvalidOperationException">
        /// Wird ausgelöst, wenn der Prozess bereits ausgeführt wird.
        /// </exception>
        public ushort TcpPort {
            get {
                return ( this.tcpPort );
            }
            set {
                if ( this.isRunning == true ) {
                    throw new System.InvalidOperationException( string.Format(
                        Properties.Resources.MsgRunningProcessSetPropertyFailed,
                        "TcpPort" ) );
                }
                this.tcpPort = value;
            }
        }

        /// <summary>
        /// Kommandoazeilenoption dsmadmc: TCP/IP Adresse (oder DNS Name) der 
        /// Tivoli Storage Manager Instanz.
        /// </summary>
        /// <exception cref="System.InvalidOperationException">
        /// Wird ausgelöst, wenn der Prozess bereits ausgeführt wird.
        /// </exception>
        public string TcpServerAddress {
            get {
                return ( this.tcpServerAddress );
            }
            set {
                if ( this.isRunning == true ) {
                    throw new System.InvalidOperationException( string.Format(
                        Properties.Resources.MsgRunningProcessSetPropertyFailed,
                        "TcpServerAddress" ) );
                }
                if ( string.IsNullOrEmpty( value ) == true ) {
                    this.tcpServerAddress = string.Empty;
                } else {
                    this.tcpServerAddress = value.Trim();
                }
            }
        }
        #endregion


        #region Methods
        /// <summary>
        /// Löst das Ereignis OutputAvailable aus.
        /// </summary>
        /// <param name="e">
        /// Daten des Ereignisses.
        /// </param>
        protected virtual void OnOutputAvailable( DsmadmOutputEventArgs e ) {
            EventHandler<DsmadmOutputEventArgs> h = this.OutputAvailable;
            if ( h != null ) {
                h( this, e );
            }
        }

        /// <summary>
        /// Löst das Ereignis ProcessEnded aus.
        /// </summary>
        /// <param name="e">
        /// Daten des Ereignisses.
        /// </param>
        protected virtual void OnProcessEnded( DsmadmProcessEndedEventArgs e ) {
            EventHandler<DsmadmProcessEndedEventArgs> h = this.ProcessEnded;
            if ( h != null ) {
                h( this, e );
            }
        }

        /// <summary>
        /// Startet den dsmadmc Prozess.
        /// </summary>
        /// <exception cref="System.InvalidOperationException">
        /// Wird ausgelöst, wenn der Prozess bereits ausgeführt wird.
        /// </exception>
        public void StartProcess() {
            Debug.WriteLine( "DsmCommandProcessor.StartProcess" );
            if ( this.isRunning == true ) {
                throw new System.InvalidOperationException(
                    Properties.Resources.MsgProcessAlreadyRunning );
            }
            InitializeProcess();
        }

        /// <summary>
        /// Stoppt den dsmadmc Prozess.
        /// Managers.
        /// </summary>
        /// <exception cref="System.InvalidOperationException">
        /// Wird ausgelöst, wenn der Prozess nicht existiert.
        /// </exception>
        public void StopProcess() {
            Debug.WriteLine( "DsmCommandProcessor.StopProcess" );
            if ( this.isRunning == false ) {
                throw new System.InvalidOperationException(
                    Properties.Resources.MsgProcessNotRunning );
            }
            this.p.Kill();
            Debug.WriteLine( string.Format( "DsmCommandProcessor.StopProcess - ExitCode={0}", this.p.ExitCode ) );
            this.isRunning = false;
        }

        /// <summary>
        /// Schreibt auf stdin des dsmadmc Prozesses.
        /// </summary>
        /// <param name="command">
        /// Auszuführende Kommandozeile.
        /// </param>
        /// <exception cref="System.InvalidOperationException">
        /// Wird ausgelöst, wenn der Prozess nicht existiert.
        /// </exception>
        public void WriteTo( string command ) {
            Debug.WriteLine( "DsmCommandProcessor.WriteTo - command='{0}'", command );
            if ( this.isRunning == false ) {
                throw new System.InvalidOperationException(
                    Properties.Resources.MsgProcessNotRunning );
            }
            // auf stdin schreiben
            if ( string.IsNullOrEmpty( command ) == false ) {
                this.p.StandardInput.WriteLine( command );
            }
        }
        #endregion


        #region Events
        /// <summary>
        /// Wird ausgelöst, wenn der dsmadmc Prozess auf stdout oder stderr
        /// schreibt.
        /// </summary>
        public event EventHandler<DsmadmOutputEventArgs> OutputAvailable;

        /// <summary>
        /// Wird ausgelöst, wenn der dsmadmc Prozess beendet wird.
        /// </summary>
        public event EventHandler<DsmadmProcessEndedEventArgs> ProcessEnded;
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        private Process p;
        private bool isRunning;
        private bool isConsole;
        private string fileName;
        private string workingDirectory;
        private string userId;
        private string password;
        private string serverAddress;
        private ushort tcpPort;
        private string tcpServerAddress;

        private string BuildCommandLineArguments() {
            StringBuilder s = new StringBuilder( string.Empty );
            // -CONsolemode
            if ( this.isConsole == true ) {
                s.AppendFormat( "{0} ",
                    Properties.Resources.DsmadmcOptionConsoleMode );
            }
            // -ID=userid
            if ( string.IsNullOrEmpty( this.userId ) == false ) {
                s.AppendFormat( "{0} ", string.Format(
                    Properties.Resources.DsmadmcOptionId, this.userId ) );
            }
            // -PAssword=password
            if ( string.IsNullOrEmpty( this.password ) == false ) {
                s.AppendFormat( "{0} ", string.Format(
                    Properties.Resources.DsmadmcOptionPassword,
                    this.password ) );
            }
            // -SErveraddress=stanza
            if ( string.IsNullOrEmpty( this.serverAddress ) == false ) {
                s.AppendFormat( "{0} ", string.Format(
                    Properties.Resources.DsmadmcOptionServerAddress,
                    this.serverAddress ) );
            }
            // -TCPServeraddress=ip
            if ( string.IsNullOrEmpty( this.tcpServerAddress ) == false ) {
                s.AppendFormat( "{0} ", string.Format(
                    Properties.Resources.DsmadmcOptionTcpServerAddress,
                    this.tcpServerAddress ) );
            }
            // -TCPPort=port
            if ( this.tcpPort != 0 ) {
                s.AppendFormat( "{0} ", string.Format(
                    Properties.Resources.DsmadmcOptionTcpPort, this.tcpPort ) );
            }
            return ( s.ToString().Trim() );
        }

        private void InitializeProcess() {
            if ( string.IsNullOrEmpty( this.fileName ) == true ) {
                throw new System.InvalidOperationException(
                    Properties.Resources.MsgMissingTsmClient );
            }
            // Prozess initialisieren
            this.p = new Process();
            this.p.StartInfo.FileName = this.fileName;
            this.p.StartInfo.WorkingDirectory = this.workingDirectory;
            this.p.StartInfo.UseShellExecute = false;
            this.p.StartInfo.RedirectStandardInput = true;
            this.p.StartInfo.RedirectStandardOutput = true;
            this.p.StartInfo.RedirectStandardError = true;
            this.p.StartInfo.Arguments = BuildCommandLineArguments();
            Debug.WriteLine( string.Format( "DsmCommandProcessor.InitializeProcess - Arguments='{0}'", this.p.StartInfo.Arguments ) );
            // Umleitung stdout und stderr
            p.OutputDataReceived += new DataReceivedEventHandler( StdoutHandler );
            p.ErrorDataReceived += new DataReceivedEventHandler( StderrHandler );
            // Behandlungsroutine für Prozessende
            p.Exited += new EventHandler( ProcessExitedHandler );
            try {
                // Starten des Prozesses
                p.Start();
                // Asynchrones Lesen von stdout und stderr
                p.BeginOutputReadLine();
                p.BeginErrorReadLine();
                this.isRunning = true;
                Debug.WriteLine( "DsmCommandProcessor.InitializeProcess - Process started" );
            } catch {
                Debug.WriteLine( "DsmCommandProcessor.InitializeProcess - Process start failed" );
                this.isRunning = false;
                throw;
            }
        }

        private void StdoutHandler( object sender, DataReceivedEventArgs e ) {
            // OutputAvailable Ereignis für stdout auslösen
            if ( string.IsNullOrEmpty( e.Data ) == false ) {
                OnOutputAvailable( new DsmadmOutputEventArgs( e.Data,
                    DsmadmOutputSource.Stdout ) );
            }
        }

        private void StderrHandler( object sender, DataReceivedEventArgs e ) {
            // OutputAvailable Ereignis für stderr auslösen
            if ( string.IsNullOrEmpty( e.Data ) == false ) {
                OnOutputAvailable( new DsmadmOutputEventArgs( e.Data,
                    DsmadmOutputSource.Stderr ) );
            }
        }

        private void ProcessExitedHandler( object sender, EventArgs e ) {
            // Prozess wurde beendet
            this.isRunning = false;
            // ProcessEnded Ereignis auslösen
            OnProcessEnded( new DsmadmProcessEndedEventArgs( this.p.ExitCode ) );
        }
        #endregion
    }
    #endregion



    #region Enum DsmadmOutputSource
    // -------------------------------------------------------------------------
    /// <summary>
    /// Mögliche Quellen von Ausgabestreams des administrativen Clients dsmadmc 
    /// des Tivoli Storage Managers.
    /// </summary>
    // -------------------------------------------------------------------------
    public enum DsmadmOutputSource {
        /// <summary>
        /// Keine. Ausgabestream unbekannt.
        /// </summary>
        None = 0,
        /// <summary>
        /// Standardausgabe.
        /// </summary>
        Stdout = 1,
        /// <summary>
        /// Standardfehlerausgabe.
        /// </summary>
        Stderr = 2
    }
    #endregion



    #region Class DsmadmOutputEventArgs
    // -------------------------------------------------------------------------
    /// <summary>
    /// Von EventArgs abgeleitete Klasse für Ereignisbehandlungsroutinen, die in 
    /// der Klasse DsmCommandProcessor die Ausgabe des administrativen Clients 
    /// dsmadmc des Tivoli Storage Managers aufnimmt.
    /// </summary>
    // -------------------------------------------------------------------------
    public class DsmadmOutputEventArgs: EventArgs {

        #region Fields
        /// <summary>
        /// Leeres Argument.
        /// </summary>
        new public static readonly DsmadmOutputEventArgs Empty =
            new DsmadmOutputEventArgs();
        #endregion


        #region Constructors
        /// <summary>
        /// Standardkonstruktor.
        /// </summary>
        public DsmadmOutputEventArgs()
            : this( string.Empty, DsmadmOutputSource.None ) {
        }

        /// <summary>
        /// Konstruktor.
        /// </summary>
        /// <param name="data">
        /// Ausgabezeile des Kommandozeilenprozessors.
        /// </param>
        /// <param name="source">
        /// Ausgabestream.
        /// </param>
        public DsmadmOutputEventArgs( string data, DsmadmOutputSource source ) {
            this.data = data;
            this.source = source;
        }
        #endregion


        #region Public and protected properties
        /// <summary>
        /// Ausgabezeile des Kommandozeilenprozessors.
        /// </summary>
        public string Data {
            get {
                return ( this.data );
            }
        }

        /// <summary>
        /// Ausgabestream.
        /// </summary>
        public DsmadmOutputSource Source {
            get {
                return ( this.source );
            }
        }
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        private string data;
        private DsmadmOutputSource source;
        #endregion
    }
    #endregion



    #region Class DsmadmProcessEndedEventArgs
    // -------------------------------------------------------------------------
    /// <summary>
    /// Von EventArgs abgeleitete Klasse für Ereignisbehandlungsroutinen, die in 
    /// der Klasse DsmCommandProcessor bei Beendigung des administrativen 
    /// Clients dsmadmc des Tivoli Storage Managers zur Bereitstellung der
    /// Prozessinformationen verwendet wird
    /// </summary>
    // -------------------------------------------------------------------------
    public class DsmadmProcessEndedEventArgs: EventArgs {

        #region Fields
        /// <summary>
        /// Leeres Argument.
        /// </summary>
        new public static readonly DsmadmProcessEndedEventArgs Empty =
            new DsmadmProcessEndedEventArgs();
        #endregion


        #region Constructors
        /// <summary>
        /// Standardkonstruktor.
        /// </summary>
        public DsmadmProcessEndedEventArgs()
            : this( 0 ) {
        }

        /// <summary>
        /// Konstruktor.
        /// </summary>
        /// <param name="exitCode">
        /// Exitcode des dsmadmc Prozesses.
        /// </param>
        public DsmadmProcessEndedEventArgs( int exitCode ) {
            this.exitCode = ExitCode;
        }
        #endregion


        #region Public and protected properties
        /// <summary>
        /// Exitcode des dsmadmc Prozesses.
        /// </summary>
        public int ExitCode {
            get {
                return ( this.exitCode );
            }
        }
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        private int exitCode;
        #endregion
    }
    #endregion
}
