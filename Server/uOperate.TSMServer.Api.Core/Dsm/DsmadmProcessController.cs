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

namespace uOperate.TSMServer.Api.Core.Dsm {

   #region Class DsmadmProcessController
   // ------------------------------------------------------------------------------------------
   /// <summary>
   /// Short description of the class.
   /// </summary>
   // ------------------------------------------------------------------------------------------
   static public class DsmadmProcessController {

      #region Constructors
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Standard constructor.
      /// </summary>
      static DsmadmProcessController() {
         // Initialisierungen 
      }
      // ---------------------------------------------------------------------------------------
      #endregion


      #region Public and protected methods
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Erzeugt eine Instanz eines dsmadmc-Prozesses.
      /// </summary>
      /// <param name="userId">
      /// Administrative Benutzerkennung  der Tivoli Storage Manager Instanz.
      /// </param>
      /// <param name="password">
      /// Passwort der verwendeten Benutzerkennung.
      /// </param>
      /// <param name="tcpServerAddress">
      /// TCP/IP Adresse (oder DNS Name) der Tivoli Storage Manager Instanz.
      /// </param>
      /// <param name="tcpPort">
      /// TCP-Port der Tivoli Storage Manager Instanz.
      /// </param>
      /// <returns>
      /// GUID, die den Prozess für weitere Operationen idenzifiziert.
      /// </returns>
      public static Guid CreateProcessInstance( string userId, string password, string tcpServerAddress,
         ushort tcpPort = 0 ) {
         Guid k;
         lock ( lck ) {
            // Prozess starten
            DsmadmCommandProcessor c = new DsmadmCommandProcessor();
            c.UserId = userId;
            c.Password = password;
            c.TcpServerAddress = tcpServerAddress;
            c.TcpPort = tcpPort;
            List<StringBuilder> l = c.StartProcess();
            if ( c.IsRunning == false ) {
               throw new DsmadmException( string.Format( Properties.Resources.MsgProcessNotStarted,
                  c.DsmadmcProcess.ExitCode ) );
            }
            // eventuelle Fehlermeldungen prüfen
            foreach ( StringBuilder s in l ) {
               if ( Regex.IsMatch( s.ToString(), @"^ANS([0-9]{4})[DES]",
               RegexOptions.CultureInvariant | RegexOptions.Compiled |
               RegexOptions.IgnorePatternWhitespace ) == true ) {
                  throw new DsmadmException( string.Format( Properties.Resources.MsgProcessNotStarted,
                     s.ToString() ) );
               }
            }
            // Prozess in Dictionary übernehmen
            k = Guid.NewGuid();
            dict.Add( k, c );
         }
         return ( k );
      }

      /// <summary>
      /// Stoppt alle laufenden dsmadmc-Prozesse.
      /// </summary>
      public static void Shutdown() {
         lock ( lck ) {
            try {
               // alle laufenden Prozesse stoppen
               foreach ( KeyValuePair<Guid, DsmadmCommandProcessor> e in dict ) {
                  try {
                     if ( e.Value.IsRunning == true ) {
                        e.Value.StopProcess();
                        //dict[e.Key] = null;
                     }
                  } catch {
                  }
               }
            } finally {
               // Dictonary-Einträge löschen
               dict.Clear();
            }
         }
      }


      /// <summary>
      /// Führt ein Tivoli Storage Manager Kommando in einem dsmadmc-Prozess aus.
      /// </summary>
      /// <param name="k">
      /// GUID des zu verwendenden dsmadmc-Prozesses.
      /// </param>
      /// <param name="command">
      /// Auszuführendes Kommando.
      /// </param>
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn der angegebene Prozess nicht existiert bzw. wenn das angegebene
      /// Kommando fehlerhaft ausgeführt wurde.
      /// </exception>
      public static void Execute( Guid k, string command ) {
         lock ( lck ) {
            DsmadmCommandProcessor c;
            try {
               c = dict[k];
            } catch ( System.Exception e ) {
               throw new DsmadmException( Properties.Resources.MsgProcessNotFound, e );
            }
            List<StringBuilder> l = c.WriteTo( command );
            int n = 1;
            DsmadmException x = null;
            foreach ( StringBuilder s in l ) {
               if ( Regex.IsMatch( s.ToString(), @"^AN[RS]([0-9]{4})[DES]",
               RegexOptions.CultureInvariant | RegexOptions.Compiled |
               RegexOptions.IgnorePatternWhitespace ) == true ) {
                  if ( x == null ) {
                     x = new DsmadmException( string.Format(
                        Properties.Resources.MsgDsmadmcCommandFailed, command ) );
                  }
                  x.AdditionalInformation.Add( string.Format( "Native-{0}", n ), s.ToString() );
               }
            }
            if ( x != null ) {
               throw x;
            }
         }
      }

      /// <summary>
      /// Führt ein Tivoli Storage Manager Kommando in einem dsmadmc-Prozess aus. Die 
      /// Ausgabe des Kommandos wird als Query-Ergebnis bewertet.
      /// </summary>
      /// <param name="k">
      /// GUID des zu verwendenden dsmadmc-Prozesses.
      /// </param>
      /// <param name="command">
      /// Auszuführendes Kommando.
      /// </param>
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn der angegebene Prozess nicht existiert bzw. wenn das angegebene
      /// Kommando fehlerhaft ausgeführt wurde.
      /// </exception>
      public static List<string[]> Query( Guid k, string command ) {
         List<string[]> r = new List<string[]>();
         lock ( lck ) {
            DsmadmCommandProcessor c;
            try {
               c = dict[k];
            } catch ( System.Exception e ) {
               throw new DsmadmException( Properties.Resources.MsgProcessNotFound, e );
            }
            List<StringBuilder> l = c.WriteTo( command );
            int n = 1;
            DsmadmException x = null;
            foreach ( StringBuilder s in l ) {
               if ( Regex.IsMatch( s.ToString(), @"^AN[RS]([0-9]{4})[IDESW]",
                  RegexOptions.CultureInvariant | RegexOptions.Compiled |
                  RegexOptions.IgnorePatternWhitespace ) == true ) {
                  // Die Meldung (ANR2034E, no record) und Meldungen der Kagegorie W und I werden 
                  // ignoriert. 
                  string t = s.ToString().Substring( 0, 8 );
                  if ( ( t == "ANR2034E" ) || ( t.Substring( 7, 1 ) == "I" ) ||
                     ( t.Substring( 7, 1 ) == "W" ) ) {
                     continue;
                  }
                  if ( x == null ) {
                     x = new DsmadmException( string.Format(
                        Properties.Resources.MsgDsmadmcCommandFailed, command ) );
                  }
                  x.AdditionalInformation.Add( string.Format( "Native-{0}", n ), s.ToString() );
               }
               r.Add( s.ToString().Split( '\t' ) );
            }
            if ( x != null ) {
               throw x;
            }
         }
         return ( r );
      }

      // ---------------------------------------------------------------------------------------
      #endregion


      #region Internal and private fields
      // ---------------------------------------------------------------------------------------
      private static object lck = new object();
      private static Dictionary<Guid, DsmadmCommandProcessor> dict = new Dictionary<Guid, DsmadmCommandProcessor>();
      // ---------------------------------------------------------------------------------------
      #endregion
   }
   #endregion
}
