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
using System.Text.RegularExpressions;
using System.Collections.Generic;
using System.Diagnostics;
using System.Security;
using System.Security.AccessControl;
using Microsoft.Win32;

namespace uOperate.TSMServer.Api.Core.Dsm {

   #region Class DsmadmCommandProcessor
   // -------------------------------------------------------------------------
   /// <summary>
   /// Klasse, die die Schnittstelle zu dem administrativen Client dsmadmc des 
   /// Tivoli Storage Managers bereitstellt.
   /// </summary>
   // -------------------------------------------------------------------------
   internal class DsmadmCommandProcessor: IDisposable {

      #region Constructors

      /// <summary>
      /// Konstruktor.
      /// </summary>
      public DsmadmCommandProcessor() {
         // Initialisierung der privaten Felder
         this.p = null;
         this.userId = string.Empty;
         this.password = string.Empty;
         this.serverAddress = string.Empty;
         this.tcpPort = 0;
         this.tcpServerAddress = string.Empty;
         // Name der ausführbaren Datei ermitteln (steht in Registry)
         this.workingDirectory = string.Empty;
         this.fileName = string.Empty;
         //*** MS-BUG: using ( RegistryKey r = Registry.LocalMachine.OpenSubKey( Properties.Resources.RegKeyTsmAdminClient ) ) {
         using ( RegistryKey hklm = RegistryKey.OpenBaseKey( Microsoft.Win32.RegistryHive.LocalMachine, RegistryView.Registry64 ) ) {
            using ( RegistryKey r = hklm.OpenSubKey( Properties.Resources.RegKeyTsmAdminClient ) ) {
               if ( r != null ) {
                  string v = (string)r.GetValue( Properties.Resources.RegValueTsmAdminClientPath );
                  if ( !string.IsNullOrEmpty( v ) ) {
                     this.workingDirectory = v;
                     this.fileName = string.Format( Properties.Resources.FmtTsmAdminClientFileName, v );
                  }
               }
            }
         }
      }
      #endregion


      #region Public and protected properties
      /// <summary>
      /// Prozess-Objekt des zu startenden Prozesses dsmadmc.
      /// </summary>
      public Process DsmadmcProcess {
         get {
            return ( this.p );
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
      /// Kommandoazeilenoption dsmadmc: Administrative Benutzerkennung.
      /// </summary>
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn der Prozess bereits ausgeführt wird.
      /// </exception>
      public string UserId {
         get {
            return ( this.userId );
         }
         set {
            if ( ( this.p != null ) && ( this.p.HasExited == false ) ) {
               throw new DsmadmException( string.Format( Properties.Resources.MsgRunningProcessSetPropertyFailed, "UserId" ) );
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
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn der Prozess bereits ausgeführt wird.
      /// </exception>
      public string Password {
         get {
            return ( this.password );
         }
         set {
            if ( ( this.p != null ) && ( this.p.HasExited == false ) ) {
               throw new DsmadmException( string.Format( Properties.Resources.MsgRunningProcessSetPropertyFailed, "Password" ) );
            }
            this.password = value;
         }
      }

      /// <summary>
      /// Kommandoazeilenoption dsmadmc: Name der Tivoli Storage Manager 
      /// Instanz.
      /// </summary>
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn der Prozess bereits ausgeführt wird.
      /// </exception>
      public string ServerAddress {
         get {
            return ( this.serverAddress );
         }
         set {
            if ( ( this.p != null ) && ( this.p.HasExited == false ) ) {
               throw new DsmadmException( string.Format( Properties.Resources.MsgRunningProcessSetPropertyFailed, "ServerAddress" ) );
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
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn der Prozess bereits ausgeführt wird.
      /// </exception>
      public ushort TcpPort {
         get {
            return ( this.tcpPort );
         }
         set {
            if ( ( this.p != null ) && ( this.p.HasExited == false ) ) {
               throw new DsmadmException( string.Format( Properties.Resources.MsgRunningProcessSetPropertyFailed, "TcpPort" ) );
            }
            this.tcpPort = value;
         }
      }

      /// <summary>
      /// Kommandoazeilenoption dsmadmc: TCP/IP Adresse (oder DNS Name) der 
      /// Tivoli Storage Manager Instanz.
      /// </summary>
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn der Prozess bereits ausgeführt wird.
      /// </exception>
      public string TcpServerAddress {
         get {
            return ( this.tcpServerAddress );
         }
         set {
            if ( ( this.p != null ) && ( this.p.HasExited == false ) ) {
               throw new DsmadmException( string.Format( Properties.Resources.MsgRunningProcessSetPropertyFailed, "TcpServerAddress" ) );
            }
            if ( string.IsNullOrEmpty( value ) == true ) {
               this.tcpServerAddress = string.Empty;
            } else {
               this.tcpServerAddress = value.Trim();
            }
         }
      }

      /// <summary>
      /// Zeigt an, ob ein gestarteter dsmadmc-Prozess noch aktiv ist.
      /// </summary>
      public bool IsRunning {
         get {
            return ( ( this.p != null ) && ( this.p.HasExited == false ) );
         }
      }
      #endregion


      #region Interface implementations
      #region IDisplosable
      /// <summary>
      /// <see cref="System.IDisposable.Dispose"/>
      /// </summary>
      public void Dispose() {
         this.StopProcess();
      }
      #endregion
      #endregion


      #region Methods
      /// <summary>
      /// Startet den dsmadmc Prozess.
      /// </summary>
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn der Prozess bereits ausgeführt wird.
      /// </exception>
      /// <returns>
      /// Zeilenweise Ausgabe des Prozesses (Banner nach Start).
      /// </returns>
      public List<StringBuilder> StartProcess() {
         if ( ( this.p != null ) && ( this.p.HasExited == false ) ) {
            throw new DsmadmException( Properties.Resources.MsgProcessAlreadyRunning );
         }
         if ( string.IsNullOrEmpty( this.fileName ) == true ) {
            throw new DsmadmException( Properties.Resources.MsgMissingTsmClient );
         }
         // Prozess initialisieren
         this.p = new Process();
         this.p.StartInfo.FileName = this.fileName;
         this.p.StartInfo.WorkingDirectory = this.workingDirectory;
         this.p.StartInfo.UseShellExecute = false;
         this.p.StartInfo.CreateNoWindow = true;
         this.p.StartInfo.RedirectStandardInput = true;
         this.p.StartInfo.RedirectStandardOutput = true;
         //this.p.StartInfo.RedirectStandardError = true;
         this.p.StartInfo.Arguments = BuildCommandLineArguments();
         // Starten des Prozesses
         p.Start();
         // alles bis zum ersten Prompt als Ausgabe zurückgeben
         List<StringBuilder> l = new List<StringBuilder>();
         string s = string.Empty;
         while ( ( s = this.p.StandardOutput.ReadLine() ) != null ) {
            if ( Regex.IsMatch( s, @"^tsm:(\s+)([A-Z0-9\-_]{1,64})\>",
               RegexOptions.CultureInvariant | RegexOptions.Compiled ) == true ) {
               break;
            }
            if ( s.Trim() != string.Empty ) {
               l.Add( new StringBuilder( s ) );
            }
         }
         return ( l );
      }

      /// <summary>
      /// Stoppt den dsmadmc Prozess. 
      /// </summary>
      public void StopProcess() {
         try {
            if ( ( this.p != null ) && ( this.p.HasExited == false ) ) {
               // QUIT 
               this.WriteTo( Properties.Resources.DsmadmcCommandQuit );
               this.p.WaitForExit( 3000 );
               if ( p.HasExited == false ) {
                  // Prozess reagiert nach 3 Sekunden nicht
                  this.p.Kill();
               }
            }
            this.p = null;
         } catch {
         }
         GC.SuppressFinalize( this );
      }

      /// <summary>
      /// Schreibt auf stdin des dsmadmc Prozesses.
      /// </summary>
      /// <param name="command">
      /// Auszuführende Kommandozeile.
      /// </param>
      /// <param name="suppressBlankLines">
      /// Unterdrückt die Rückgabe von Leerzeilen (Standardwert: false).
      /// </param>
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn der Prozess nicht existiert.
      /// </exception>
      /// <returns>
      /// Zeilenweise Ausgabe des Prozesses.
      /// </returns>
      public List<StringBuilder> WriteTo( string command, bool suppressBlankLines = false ) {
         if ( ( this.p != null ) && ( this.p.HasExited == true ) ) {
            throw new DsmadmException( Properties.Resources.MsgProcessNotRunning );
         }
         List<StringBuilder> l = new List<StringBuilder>();
         // auf stdin schreiben
         if ( string.IsNullOrEmpty( command ) == false ) {
            this.p.StandardInput.WriteLine( command );
            // Ausgabe direkt lesen
            // Durch die Option -NEWLINEAFTERPrompt wird jede Ausgabe mit einer
            // Leerzeile abgeschlossen. Im Zusammenspiel mit -ALWAYSPrompt kann
            // der Start einer neuen Ausgabe mit Hilfe des Commandline-Promptes
            // (tsm: servername>) bestimmt werden.
            string s = string.Empty;
            bool checkForReconnect = true;
            int lineCount = 0;
            while ( ( s = this.p.StandardOutput.ReadLine() ) != null ) {
               ++lineCount;
               // Nach einem Timeout (15 Minuten Inaktivität) werden die Zeilen
               //    Session established with server ...
               //     Server Versíon ...
               //     Server date/time: ...
               //     Leerzeile
               // vor der eigentlichen Ausgabe auf stdout geschrieben.
               if ( ( checkForReconnect == true ) && ( lineCount < 5 ) ) {
                  // 1. Zeile
                  if ( ( lineCount == 1 ) && ( Regex.IsMatch( s, @"^(Session established with server).+",
                     RegexOptions.CultureInvariant | RegexOptions.Compiled ) == true ) ) {
                     continue;
                  }
                  // 2. Zeile
                  if ( ( lineCount == 2 ) && ( Regex.IsMatch( s, @"^(\s+)(Server Version).+",
                  RegexOptions.CultureInvariant | RegexOptions.Compiled ) == true ) ) {
                     continue;
                  }
                  // 3. Zeile
                  if ( ( lineCount == 3 ) && ( Regex.IsMatch( s, @"^(\s+)(Server date/time:).+",
                  RegexOptions.CultureInvariant | RegexOptions.Compiled ) == true ) ) {
                     continue;
                  }
                  // 4. Zeile (Leerzeile)
                  if ( ( lineCount == 4 ) && ( s.Trim() == string.Empty ) ) {
                     continue;
                  }
                  checkForReconnect = false;
               }

               // Verarbeitung bis Prompt-Zeile
               if ( Regex.IsMatch( s, @"^tsm:(\s+)([A-Z0-9\-_]{1,64})\>",
                  RegexOptions.CultureInvariant | RegexOptions.Compiled ) == true ) {
                  break;
               }
               // Ausgaben übernehmen
               if ( ( suppressBlankLines == true ) && ( s.Trim() == string.Empty ) ) {
                  // Leerzeilen nicht übernehmen
                  continue; 
               }
               l.Add( new StringBuilder( s.Trim() ) );
            }
         }
         return ( l );
      }
      #endregion


      #region Private members (methods, properties, events, constructors, fields)
      private Process p;
      private string fileName;
      private string workingDirectory;
      private string userId;
      private string password;
      private string serverAddress;
      private ushort tcpPort;
      private string tcpServerAddress;

      private string BuildCommandLineArguments() {
         StringBuilder s = new StringBuilder( string.Empty );
         // Das Parsing basiert auf der Annahme, dass die folgenden Optionen zur
         // Ausgabeformatierung gesetzt sind. Alle anderen Optionen vor dem Starten 
         // des Prozesses über die entsprechenden Eigenschaft gesetzt werden.
         // -NOConfirm -NEWLINEAFTERPrompt -TABdelimited -DISPLaymode=TABle -ALWAYPrompt
         s.AppendFormat( "{0} {1} {2} {3} {4} ", Properties.Resources.DsmadmcOptionNoConfirm,
            Properties.Resources.DsmadmcOptionNewlineAfterPrompt, Properties.Resources.DsmadmcOptionTabDelmited,
            Properties.Resources.DsmdamcOptionDisplaymode, Properties.Resources.DsmadmcOptionAlwaysPrompt );

         // -ID=userid
         if ( string.IsNullOrEmpty( this.userId ) == false ) {
            s.AppendFormat( "{0} ", string.Format( Properties.Resources.DsmadmcOptionId, this.userId ) );
         }
         // -PAssword=password
         if ( string.IsNullOrEmpty( this.password ) == false ) {
            s.AppendFormat( "{0} ", string.Format( Properties.Resources.DsmadmcOptionPassword, this.password ) );
         }
         // -SErveraddress=stanza
         if ( string.IsNullOrEmpty( this.serverAddress ) == false ) {
            s.AppendFormat( "{0} ", string.Format( Properties.Resources.DsmadmcOptionServerAddress, this.serverAddress ) );
         }
         // -TCPServeraddress=ip
         if ( string.IsNullOrEmpty( this.tcpServerAddress ) == false ) {
            s.AppendFormat( "{0} ", string.Format( Properties.Resources.DsmadmcOptionTcpServerAddress, this.tcpServerAddress ) );
         }
         // -TCPPort=port
         if ( this.tcpPort != 0 ) {
            s.AppendFormat( "{0} ", string.Format( Properties.Resources.DsmadmcOptionTcpPort, this.tcpPort ) );
         }
         return ( s.ToString().Trim() );
      }
      #endregion
   }
   #endregion
}
