// =============================================================================================
//    Name of the project
//    © Copyright 2012. UrwTec IT-Beratung und IT-Dienstleistungen GmbH.
//    All rights reserved.
//
//    This code and information is provided "as is" without warranty of any kind, either 
//    expressed or implied, including but not limited to the implied warranties of 
//    merchantability and or fitness for a particular purpose.
// ---------------------------------------------------------------------------------------------
// $Archive: $
// $Author: $
// $Date: $
// $Modtime: $
// $Revision: $
// =============================================================================================
using System;
using System.Text;
using System.IO;
using System.Diagnostics;
using System.Reflection;
using uOperate.TSMServer.Api.Core.Helpers;
using uOperate.TSMServer.Api.Core.Cli.Properties;

namespace uOperate.TSMServer.Api.Core.Cli {

   #region Class Program
   // -----------------------------------------------------------------------------------------
   /// <summary>
   /// Utility zum Ver- und Entschlüsseln einer über die Kommandozeile übergebene Zeichenkette.
   /// </summary>
   // ------------------------------------------------------------------------------------------
   public sealed class Program {

      #region Main
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Hauptfunktion der Anwendung.
      /// </summary>
      /// <param name="args">
      /// Kommandozeile.
      /// </param>
      /// <returns>
      /// 1 im Fehlerfall, ansonsten 0
      /// </returns>
      [STAThread]
      public static int Main( string[] args ) {
         Program theApp = new Program();
         return ( theApp.Run( args ) );
      }
      // ---------------------------------------------------------------------------------------
      #endregion

      
      #region Constructors
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Standard constructor.
      /// </summary>
      public Program() {
      }
      // ---------------------------------------------------------------------------------------
      #endregion


      #region Internal and private methods
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Zeigt Versionsinformationen zu der Anwendung.
      /// </summary>
      private void ShowVersion() {
         // Modulinformationen ermitteln
         ProcessModule m = Process.GetCurrentProcess().Modules[0];
         Console.Error.WriteLine( string.Format( Resources.FmtShowVersion,
            m.FileVersionInfo.FileDescription, m.FileVersionInfo.FileMajorPart,
            m.FileVersionInfo.FileMinorPart, m.FileVersionInfo.FileBuildPart,
            m.FileVersionInfo.FilePrivatePart, m.FileVersionInfo.LegalCopyright ) );
      }

      /// <summary>
      /// Zeigt einen kurzen Hilfstext.
      /// </summary>
      private void ShowUsage() {
         // Modulinformationen ermitteln
         ProcessModule m = Process.GetCurrentProcess().Modules[0];
         string fn = Path.GetFileNameWithoutExtension( m.FileName );
         Console.Error.WriteLine( string.Format( Resources.FmtShowUsage, fn ) );
      }

      /// <summary>
      /// Ablaufkontrolle der Anwendung.
      /// </summary>
      /// <param name="args">
      /// Kommandozeile.
      /// </param>
      /// <returns>
      /// 1 im Fehlerfall, ansonsten 0
      /// </returns>
      private int Run( string[] args ) {
         ShowVersion();
         try {
            // Kommandozeile prüfen
            if ( ( args.Length == 0 ) || ( ( args.Length == 1 ) && ( args[0] == "-d" || args[0] == "-D" ) ) ) {
               // Ungültige Argumente, Kurzanleitung ausgeben
               ShowUsage();
               return ( 1 );
            }
            // DPAPI-Wrapper für Ver- und Entschlüsselung
            DPAPIWrapper dp = new DPAPIWrapper( DPAPIWrapper.Store.USE_MACHINE_STORE );
            if ( args[0] == "-d" || args[0] == "-D" ) {
               // Entschlüsselung
               bool firstArgFlag = true;
               foreach ( string cipherText in args ) {
                  // firt argument is -d
                  if ( firstArgFlag == true ) {
                     firstArgFlag = false;
                     continue;
                  }
                  // base64
                  byte[] dataCipherText = Convert.FromBase64String( cipherText );
                  Console.WriteLine( Encoding.ASCII.GetString( dp.Decrypt(dataCipherText, null ) ) );
               }
            } else {
               // Verschlüsselung
               foreach ( string plainText in args ) {
                  byte[] dataPlainText = Encoding.ASCII.GetBytes( plainText );
                  Console.WriteLine( Convert.ToBase64String( dp.Encrypt(dataPlainText, null ) ) );
               }
            }
         } catch ( System.Exception e ) {
            // einfache Fehlerbehandlung
            Console.Error.WriteLine( e );
            return ( 1 );
         }
         return ( 0 );
      }
      // ---------------------------------------------------------------------------------------
      #endregion
   }
   #endregion
}
