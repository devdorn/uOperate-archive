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
using System.Threading;

namespace uOperate.TSMServer.Api.Core.Dsm {

   #region Class DsmadmProcessPool
   // ------------------------------------------------------------------------------------------
   /// <summary>
   /// Verwaltung der verwendeten dsmadmc Prozesse.
   /// </summary>
   // ------------------------------------------------------------------------------------------
   static internal class DsmadmProcessPool {

      #region Constructors
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Standard constructor.
      /// </summary>
      static DsmadmProcessPool() {
         // Poolüberwachung
         ThreadPool.QueueUserWorkItem( new WaitCallback( HealthCheck ) );
      }
      // ---------------------------------------------------------------------------------------
      #endregion



      #region Public and protected methods
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Stellt einen dsmadmc-Prozess zur Verfügung.
      /// </summary>
      /// <param name="sessionGuid">
      /// Dient der Identifikation des zu verwendenden Prozesses.
      /// </param>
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
      /// dsmadmc-Prozess Objekt.
      /// </returns>
      public static DsmadmCommandProcessor OpenSession( Guid sessionGuid, string userId,
         string password, string tcpServerAddress, ushort tcpPort = 0 ) {
         Guid processCandidate = Guid.Empty;
         DsmadmCommandProcessor cmdProcess = null;
         lock ( lck ) {
            // Wenn die Session bereits einen Eintrag in der Liste der aktiven Sessions existiert,
            // wird der Prozess verwendet, welcher diesem Eintrag zugeordnet ist.
            Guid tmpCommandProcessorGuid = Guid.Empty;
            if ( sessionDict.TryGetValue( sessionGuid, out tmpCommandProcessorGuid ) == true ) {
               DsmadmCommandProcessor tmpCommandProcessor = null;
               if ( processDict.TryGetValue( tmpCommandProcessorGuid, out tmpCommandProcessor ) == true ) {
                  return ( tmpCommandProcessor );
               }
            }
            // Prüfung, ob ein Prozess mit den entsprechenden Eigenschaften im Prozess-Pool 
            // existiert, welcher noch keiner Session zugeordnet ist.
            foreach ( KeyValuePair<Guid, DsmadmCommandProcessor> kvp in processDict ) {
               // alle Prozesseigenschaften müssen mit den übergebenen Parametern übereinstimmen.
               if ( ( kvp.Value.TcpServerAddress == tcpServerAddress ) &&
                  ( kvp.Value.TcpPort == tcpPort ) && ( kvp.Value.UserId == userId ) &&
                  ( kvp.Value.Password == password ) ) {
                  processCandidate = kvp.Key;
                  break;
               }
            }
            if ( processCandidate != Guid.Empty ) {
               // neuer Eintrag in Sessionliste erzeugen
               sessionDict.Add( sessionGuid, processCandidate );
               // Prozess zurückliefern
               return ( processDict[processCandidate] );
            }
            // Es existiert noch kein passender Prozess im Prozess-Pool. Dementsprechend muss ein 
            // Prozess erzeugt werden.
            cmdProcess = new DsmadmCommandProcessor();
            cmdProcess.UserId = userId;
            cmdProcess.Password = password;
            cmdProcess.TcpServerAddress = tcpServerAddress;
            cmdProcess.TcpPort = tcpPort;
            List<StringBuilder> l = cmdProcess.StartProcess();
            // Prüfung, ob der Prozess ordnungsgemäß gestartet werden konnte.
            if ( cmdProcess.IsRunning == false ) {
               throw new DsmadmException( string.Format( Properties.Resources.MsgProcessNotStarted,
                  cmdProcess.DsmadmcProcess.ExitCode ) );
            }
            bool established = false;
            foreach ( StringBuilder s in l ) {
               // Alle Fehlermeldungen führen zu einer Exception
               if ( Regex.IsMatch( s.ToString(), @"^AN[RS]([0-9]{4})[DES]",
               RegexOptions.CultureInvariant | RegexOptions.Compiled ) == true ) {
                  throw new DsmadmException( string.Format( Properties.Resources.MsgProcessNotStarted,
                     s.ToString() ) );
               }
               // Suche nach Session-established-Meldung
               if ( established == false ) {
                  established = Regex.IsMatch( s.ToString(), @"^(Session established with server).+",
                     RegexOptions.CultureInvariant | RegexOptions.Compiled );
               }
            }
            // wenn keine Session-established-Meldung in Ausgabe war, wird eine 
            // Exception ausgelöst.
            if ( established == false ) {
               throw new DsmadmException( Properties.Resources.MsgSessionNotEstablished );
            }
            // Prozess in Prozess-Pool aufnehmen
            processCandidate = Guid.NewGuid();
            processDict.Add( processCandidate, cmdProcess );
            // Session-Liste aktualisieren
            sessionDict.Add( sessionGuid, processCandidate );
         }
         // Prozess zurückliefern
         return ( cmdProcess );
      }

      /// <summary>
      /// Gibt einen dsmadmc-Prozess für die Wiederverwendung frei.
      /// </summary>
      /// <param name="sessionGuid">
      /// Dient der Identifikation des wiederzuverwendenden Prozesses.
      /// </param>
      /// <param name="remainInPool">
      /// Der verwendete Prozess verbleibt zur Wiederverwendung im Prozess-Pool (true). Der 
      /// Prozess sollte nur dann aus dem Prozess-Pool entfernt werden (false), wenn das
      /// zugrunde liegende CLI nicht mehr zuverlässig reagiert (ein solches Verhalten kann
      /// innerhalb der Poolverwaltung nicht erkannt werden).
      /// </param>
      public static void CloseSession( Guid sessionGuid, bool remainInPool = true ) {
         Guid processGuid = Guid.Empty;
         lock ( lck ) {
            try {
               // zugeordneter Prozess ermitteln
               if ( sessionDict.TryGetValue( sessionGuid, out processGuid ) == false ) {
                  processGuid = Guid.Empty;
               }
               // Session aus Sessionliste entfernen
               sessionDict.Remove( sessionGuid );
            } catch {
            }
            // Prozess aus Prozess-Pool entfernen
            if ( ( remainInPool == false ) && ( processGuid != Guid.Empty ) ) {
               try {
                  // Prozess stoppen
                  DsmadmCommandProcessor c = null;
                  if ( ( processDict.TryGetValue( processGuid, out c ) == true ) && ( c != null ) ) {
                     c.StopProcess();
                  }
                  // Eintrag aus Dictonary entfernen
                  processDict.Remove( processGuid );
               } catch {
               }
            }
         }
      }
      // ---------------------------------------------------------------------------------------
      #endregion



      #region Internal and private constants
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Intervall für Zustandsüberprüfung der dsmadmc-Processe in Minuten;
      /// </summary>
      internal static readonly int HealthCheckInterval = 15;

      // ---------------------------------------------------------------------------------------
      #endregion



      #region Internal and private fields
      // ---------------------------------------------------------------------------------------
      private static object lck = new object();
      private static Dictionary<Guid, DsmadmCommandProcessor> processDict = new Dictionary<Guid, DsmadmCommandProcessor>();
      private static Dictionary<Guid, Guid> sessionDict = new Dictionary<Guid, Guid>();
      // ---------------------------------------------------------------------------------------
      #endregion



      #region Internal and private methods
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Überprüft den Zustand der dsmadmc-Prozesse im Prozess-Pool und "räumt" den Pool in 
      /// regelmäßigen Abständen auf.
      /// </summary>
      /// <param name="stateInfo"></param>
      private static void HealthCheck( object stateInfo ) {
         while ( true ) {  // Health check läuft immer
            lock ( lck ) {
               try {
                  List<Guid> pl = new List<Guid>();
                  // Prüfung der Prozesse im Prozess-Pool auf Konsistenz 
                  foreach ( KeyValuePair<Guid, DsmadmCommandProcessor> kvp in processDict ) {
                     if ( kvp.Value.IsRunning == false ) {
                        // Prozess in Problemliste aufnehmen
                        pl.Add( kvp.Key );
                     }
                  }
                  // Problemprozesse aus Prozess-Pool entfernen
                  foreach ( Guid g in pl ) {
                     if ( sessionDict.ContainsValue( g ) == true ) {
                        // aktive Session, Prozess kann nicht entfernt werden
                        continue;
                     }
                     try {
                        // Prozess zur Sicherheit stoppen (aufräumen)
                        processDict[g].StopProcess();
                     } catch {
                     }
                     // Prozess aus Liste entfernen
                     processDict.Remove( g );
                  }
               } catch {
               }
            }
            // nächstes Intervall
            Thread.Sleep( HealthCheckInterval * 60 * 1000 );
         }
      }
      // ---------------------------------------------------------------------------------------
      #endregion
   }
   #endregion
}
