// =============================================================================================
//    uOperate Core Library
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
using System.IO;
using System.Diagnostics;
using System.Reflection;
using uOperate.TSMServer.Api.Core.Cli.Properties;

namespace uOperate.TSMServer.Api.Core.Cli {

   #region Class Program
   // ------------------------------------------------------------------------------------------
   /// <summary>
   /// Utility zum Ermitteln des öffentlichen Schlüssels eines Assemblies.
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
      public static int Main() {
         Program theApp = new Program();
         return ( theApp.Run() );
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
      /// Ablaufkontrolle der Anwendung.
      /// </summary>
      /// <param name="args">
      /// Kommandozeile.
      /// </param>
      /// <returns>
      /// 1 im Fehlerfall, ansonsten 0
      /// </returns>
      private int Run( ) {
         ShowVersion();
         try {
            // GUID generieren und ausgeben
            Console.WriteLine( Guid.NewGuid() );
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
