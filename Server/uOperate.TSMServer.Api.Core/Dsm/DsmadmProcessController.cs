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
using System.Text;
using System.Text.RegularExpressions;
using System.Collections.Generic;

namespace uOperate.TSMServer.Api.Core.Dsm {

   #region Class DsmadmProcessController
   // ------------------------------------------------------------------------------------------
   /// <summary>
   /// Klasse zur Steuerung eines dsmadmc-Prozesses.
   /// </summary>
   // ------------------------------------------------------------------------------------------
   public class DsmadmProcessController: IDisposable {

      #region Constructors
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Standard constructor.
      /// </summary>
      public DsmadmProcessController( string userId, string password, string tcpServerAddress,
         ushort tcpPort = 0 ) {
         // Session erzeugen
         this.sessionGuid = Guid.NewGuid();
         this.cli = DsmadmProcessPool.OpenSession( this.sessionGuid, userId, password, tcpServerAddress, tcpPort );
      }
      // ---------------------------------------------------------------------------------------
      #endregion



      #region Public and protected methods
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Führt ein Tivoli Storage Manager Kommando in einem dsmadmc-Prozess aus. Die 
      /// Ausgabe des Kommandos wird als Query-Ergebnis bewertet.
      /// </summary>
      /// <param name="str">
      /// Auszuführendes Kommando.
      /// </param>
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn der angegebene Prozess nicht existiert bzw. wenn das angegebene
      /// Kommando fehlerhaft ausgeführt wurde.
      /// </exception>
      /// <returns>
      /// Liste von String-Arrays. Jedes String-Array stellt einen Datensatz dar.
      /// </returns>
      public List<string[]> Query( string str ) {
         // Prüfung, ob Session ok ist
         if ( ( this.sessionGuid == Guid.Empty ) || ( this.cli == null ) ) {
            throw new DsmadmException( Properties.Resources.MsgProcessNotFound );
         }
         int n = 1;
         DsmadmException e = null;
         List<string[]> r = new List<string[]>();
         // Query-Kommando ausführen
         List<StringBuilder> l = this.cli.WriteTo( str );
         foreach ( StringBuilder s in l ) {
            if ( Regex.IsMatch( s.ToString(), @"^AN[RS]([0-9]{4})[IDESW]",
               RegexOptions.CultureInvariant | RegexOptions.Compiled | RegexOptions.IgnorePatternWhitespace ) == true ) {
               // Die Meldungen 
               // ANR2034E, no record (select, query)
               // ANR0944E, no active processes (query process)
               // und Meldungen der Kagegorie W und I werden ignoriert. 
               string t = s.ToString().Substring( 0, 8 );
               if ( ( t == "ANR2034E" ) ||
                  ( t == "ANR0944E" ) ||
                  ( t.Substring( 7, 1 ) == "I" ) || ( t.Substring( 7, 1 ) == "W" ) ) {
                  continue;
               }
               if ( e == null ) {
                  e = new DsmadmException( string.Format( Properties.Resources.MsgDsmadmcCommandFailed, str ) );
               }
               e.AdditionalInformation.Add( string.Format( "Native-{0:00}", n++ ), s.ToString() );
            }
            r.Add( s.ToString().Split( '\t' ) );
         }
         if ( e != null ) {
            throw e;
         }
         return ( r );
      }

      /// <summary>
      /// Führt ein Tivoli Storage Manager Kommando in einem dsmadmc-Prozess aus.
      /// </summary>
      /// <param name="str">
      /// Auszuführendes Kommando.
      /// </param>
      /// <returns>
      /// Response des Servers als Liste von String-Objekten.
      /// </returns>
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn der angegebene Prozess nicht existiert bzw. wenn das angegebene
      /// Kommando fehlerhaft ausgeführt wurde.
      /// </exception>
      public List<string> Execute( string str ) {
         // Prüfung, ob Session ok ist
         if ( ( this.sessionGuid == Guid.Empty ) || ( this.cli == null ) ) {
            throw new DsmadmException( Properties.Resources.MsgProcessNotFound );
         }
         List<string> r = new List<string>();
         int n = 1;
         DsmadmException e = null;
         // Kommando ausführen
         List<StringBuilder> l = this.cli.WriteTo( str );
         foreach ( StringBuilder s in l ) {
            // Ausführung auf Fehler prüfen
            if ( Regex.IsMatch( s.ToString(), @"^AN[RS]([0-9]{4})[DES]",
            RegexOptions.CultureInvariant | RegexOptions.Compiled | RegexOptions.IgnorePatternWhitespace ) == true ) {
               if ( e == null ) {
                  e = new DsmadmException( string.Format( Properties.Resources.MsgDsmadmcCommandFailed, str ) );
               }
               e.AdditionalInformation.Add( string.Format( "Native-{0:00}", n++ ), s.ToString() );
            }
            // alle Ausgaben übernehmen
            if ( Regex.IsMatch( s.ToString(), @"^AN[RS]([0-9]{4})[IDESW]",
               RegexOptions.CultureInvariant | RegexOptions.Compiled | RegexOptions.IgnorePatternWhitespace ) == true ) {
               r.Add( s.ToString() );
            }
         }
         // wenn das Kommando fehlerhaft ausgeführt wurde, Exception auslösen
         if ( e != null ) {
            throw e;
         }
         // Response des Servers zurückliefern
         return ( r );
      }

      /// <summary>
      /// Ermittelt die Aktivitäten der TSM-Server-Instanz (Prozesse, Sessions und ausstehende
      /// Requests).
      /// </summary>
      /// <returns>
      /// Liste von String-Arrays. Jedes String-Array stellt eine Serveraktivität dar.
      ///   ActivityType - Typ der Aktivität (P=Process, S=Session, R=Request) 
      ///   Id - Id (Process-Id, Session-Id, Request-Id)
      ///   StartDateTime - Startdatum/Uhrzeit (für Prozesse und Sessions, leer bei Requests)
      ///   Title - Kurzbeschreibung der Aktivität
      ///   Text - Beschreibung der Aktivität
      /// </returns>
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn die Kommandos zur Ermittlung der Serveraktivitäten fehlerhaft 
      /// ausgeführt wurde oder wenn der dsmadmc-Prozess nicht existiert.
      /// </exception>
      public List<string[]> GetServerActivities() {
         // Prüfung, ob Session ok ist
         if ( ( this.sessionGuid == Guid.Empty ) || ( this.cli == null ) ) {
            throw new DsmadmException( Properties.Resources.MsgProcessNotFound );
         }
         List<string[]> r = new List<string[]>(); // Rückgabe
         List<string[]> qra; // query result als Array
         List<string> qr; // query result als Liste;
         // Prozesse
         qra = Query( Properties.Resources.TsmCmdQueryProcess );
         foreach ( string[] s in qra ) {
            r.Add( new string[] { "P", ( ( string.IsNullOrWhiteSpace( s[0] ) == true ) ? string.Empty : s[0] ),
               ( ( string.IsNullOrWhiteSpace( s[2] ) == true ) ? string.Empty : s[2] ),
               ( ( string.IsNullOrWhiteSpace( s[1] ) == true ) ? string.Empty : s[1] ),    
               string.Format(Properties.Resources.FmtProcessTxt,
                  ( ( string.IsNullOrWhiteSpace( s[0] ) == true ) ? string.Empty : s[0] ),
                  ( ( string.IsNullOrWhiteSpace( s[1] ) == true ) ? string.Empty : s[1] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[2] ) == true ) ? string.Empty : s[2] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[3] ) == true ) ? string.Empty : s[3] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[4] ) == true ) ? string.Empty : s[4] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[5] ) == true ) ? string.Empty : s[5] ))} );
         }
         // Sessions
         qra = Query( Properties.Resources.TsmCmdQuerySession );
         foreach ( string[] s in qra ) {
            r.Add( new string[] { "S", ( ( string.IsNullOrWhiteSpace( s[0] ) == true ) ? string.Empty : s[0] ),
               ( ( string.IsNullOrWhiteSpace( s[1] ) == true ) ? string.Empty : s[1] ),    
               ( ( string.IsNullOrWhiteSpace( s[9] ) == true ) ? string.Empty : s[9] ),    
               string.Format(Properties.Resources.FmtSessionTxt,
                  ( ( string.IsNullOrWhiteSpace( s[0] ) == true ) ? string.Empty : s[0] ),
                  ( ( string.IsNullOrWhiteSpace( s[1] ) == true ) ? string.Empty : s[1] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[2] ) == true ) ? string.Empty : s[2] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[3] ) == true ) ? string.Empty : s[3] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[4] ) == true ) ? string.Empty : s[4] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[5] ) == true ) ? string.Empty : s[5] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[6] ) == true ) ? string.Empty : s[6] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[7] ) == true ) ? string.Empty : s[7] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[8] ) == true ) ? string.Empty : s[8] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[9] ) == true ) ? string.Empty : s[9] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[10] ) == true ) ? string.Empty : s[10] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[11] ) == true ) ? string.Empty : s[11] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[12] ) == true ) ? string.Empty : s[12] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[13] ) == true ) ? string.Empty : s[13] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[14] ) == true ) ? string.Empty : s[14] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[15] ) == true ) ? string.Empty : s[15] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[16] ) == true ) ? string.Empty : s[16] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[17] ) == true ) ? string.Empty : s[17] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[18] ) == true ) ? string.Empty : s[18] ),                  
                  ( ( string.IsNullOrWhiteSpace( s[19] ) == true ) ? string.Empty : s[19] ))} );
         }
         // Requests
         // Das Kommando query request liefert keine Liste sondern nur ANR-Meldungen, die 
         // interpretiert werden müssen. 
         qr = Execute( Properties.Resources.TsmCmdQueryRequest );
         foreach ( string s in qr ) {
            if ( Regex.IsMatch( s, @"^ANR([0-9]{4})I ([0-9]{3}):",
               RegexOptions.CultureInvariant | RegexOptions.Compiled | RegexOptions.IgnorePatternWhitespace ) == true ) {
               r.Add( new string[] { "R", s.Substring( 9, 3 ), string.Empty, Properties.Resources.TxtRequestTxt, s } );
            }
         }
         return ( r );
      }

      /// <summary>
      /// Liefert alle Einträge in der Activitylog einer TSM-Server-Instanz zu einem Prozess. 
      /// </summary>
      /// <param name="processId">
      /// Id des Prozesses zu dem die Activitylog-Einträge ermittelt werden sollen.
      /// </param>
      /// <param name="startDateTime">
      /// Startdatum/Uhrzeit des Prozesses als String (Format: YYYY-MM-DD HH:MM:SS[.000000]).  
      /// </param>
      /// <returns>
      /// Liste von String-Arrays. Jedes String-Array stellt einen Activitylog-Eintrag dar.
      ///   Startdatum/Uhrzeit - Datum und Uhrzeit der Meldung
      ///   Severity - der Schweregrad I, W, E, S oder D
      ///   Message-Id - Bspl: ANR0034I
      ///   Message - der Text
      /// </returns>
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn die Kommandos zur Ermittlung der Activitylog-Einträge fehlerhaft 
      /// ausgeführt wurde oder wenn der dsmadmc-Prozess nicht existiert.
      /// </exception>
      public List<string[]> FollowTheProcess( int processId, string startDateTime ) {
         // Prüfung, ob Session ok ist
         if ( ( this.sessionGuid == Guid.Empty ) || ( this.cli == null ) ) {
            throw new DsmadmException( Properties.Resources.MsgProcessNotFound );
         }
         List<string[]> r = new List<string[]>(); // Rückgabe
         // Activitylog-Einträge
         List<string[]> qra = Query( string.Format( Properties.Resources.TsmCmdFollowTheProcess, startDateTime, processId ) );
         foreach ( string[] s in qra ) {
            r.Add( new string[] { ( ( string.IsNullOrWhiteSpace( s[0] ) == true ) ? string.Empty : s[0] ),
               ( ( string.IsNullOrWhiteSpace( s[1] ) == true ) ? string.Empty : s[1] ),
               ( ( string.IsNullOrWhiteSpace( s[2] ) == true ) ? string.Empty : s[2] ),    
               ( ( string.IsNullOrWhiteSpace( s[2] ) == true ) ? string.Empty : s[3] )} );
         }
         return ( r );
      }

      /// <summary>
      /// Liefert alle Einträge in der Activitylog einer TSM-Server-Instanz zu einer Session. 
      /// </summary>
      /// <param name="sessionId">
      /// Id der Session zu der die Activitylog-Einträge ermittelt werden sollen.
      /// </param>
      /// <param name="startDateTime">
      /// Startdatum/Uhrzeit der Session als String (Format: YYYY-MM-DD HH:MM:SS[.000000]).  
      /// </param>
      /// <returns>
      /// Liste von String-Arrays. Jedes String-Array stellt einen Activitylog-Eintrag dar.
      ///   Startdatum/Uhrzeit - Datum und Uhrzeit der Meldung
      ///   Severity - der Schweregrad I, W, E, S oder D
      ///   Message-Id - Bspl: ANR0034I
      ///   Message - der Text
      /// </returns>
      /// <exception cref="DsmadmException">
      /// Wird ausgelöst, wenn die Kommandos zur Ermittlung der Activitylog-Einträge fehlerhaft 
      /// ausgeführt wurde oder wenn der dsmadmc-Prozess nicht existiert.
      /// </exception>
      public List<string[]> FollowTheSession( int sessionId, string startDateTime ) {
         // Prüfung, ob Session ok ist
         if ( ( this.sessionGuid == Guid.Empty ) || ( this.cli == null ) ) {
            throw new DsmadmException( Properties.Resources.MsgProcessNotFound );
         }
         List<string[]> r = new List<string[]>(); // Rückgabe
         // Activitylog-Einträge
         List<string[]> qra = Query( string.Format( Properties.Resources.TsmCmdFollowTheSession, startDateTime, sessionId ) );
         foreach ( string[] s in qra ) {
            r.Add( new string[] { ( ( string.IsNullOrWhiteSpace( s[0] ) == true ) ? string.Empty : s[0] ),
               ( ( string.IsNullOrWhiteSpace( s[1] ) == true ) ? string.Empty : s[1] ),
               ( ( string.IsNullOrWhiteSpace( s[2] ) == true ) ? string.Empty : s[2] ),    
               ( ( string.IsNullOrWhiteSpace( s[2] ) == true ) ? string.Empty : s[3] )} );
         }
         return ( r );
      }
      // ---------------------------------------------------------------------------------------
      #endregion



      #region Interface implementations
      // ---------------------------------------------------------------------------------------
      #region IDisposable
      /// <summary>
      /// <see cref="System.IDisposable.Dispose"/>
      /// </summary>
      public void Dispose() {
         // vorhandene Session schließen
         CloseSession();
      }
      #endregion
      // ---------------------------------------------------------------------------------------
      #endregion



      #region Internal and private fields
      // ---------------------------------------------------------------------------------------
      private Guid sessionGuid;
      private DsmadmCommandProcessor cli;
      // ---------------------------------------------------------------------------------------
      #endregion



      #region Internal and private methods
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Gibt einen dsmadmc-Prozess für die Wiederverwendung frei.
      /// </summary>
      /// <param name="remainInPool">
      /// Der verwendete Prozess verbleibt zur Wiederverwendung im Prozess-Pool (true). Der 
      /// Prozess sollte nur dann aus dem Prozess-Pool entfernt werden (false), wenn das
      /// zugrunde liegende CLI nicht mehr zuverlässig reagiert (ein solches Verhalten kann
      /// innerhalb der Prozess- und Poolverwaltung nicht erkannt werden).
      /// </param>
      public void CloseSession( bool remainInPool = true ) {
         try {
            if ( this.sessionGuid == Guid.Empty ) {
               // keine geöffnete Session
               return;
            }
            // Session schließen und Session-GUID verwerfen
            DsmadmProcessPool.CloseSession( this.sessionGuid );
            this.sessionGuid = Guid.Empty;
            this.cli = null;
         } finally {
            GC.SuppressFinalize( this );
         }
      }
      // ---------------------------------------------------------------------------------------
      #endregion
   }
   #endregion
}
