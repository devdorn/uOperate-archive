// =============================================================================================
//    uOperate Core Library
//    © Copyright 2012. UrwTec IT-Beratung und IT-Dienstleistungen GmbH.
//    All rights reserved.
//
//    This code and information is provided "as is" without warranty of any kind, either 
//    expressed or implied, including but not limited to the implied warranties of 
//    merchantability and or fitness for a particular purpose.
// =============================================================================================
using System.Text;
using System.Diagnostics;

namespace uOperate.TSMServer.Core.Helpers {

    #region Class ExceptionLogger
    // -------------------------------------------------------------------------
    /// <summary>
    /// Protokollierung von Ausnahmen im Ereignisprotokoll des Betriebssystems.
    /// </summary>
    // -------------------------------------------------------------------------
    internal class ExceptionLogger {

        #region Constructors
        /// <summary>
        /// Statischer Konstruktor der Klasse.
        /// </summary>
        static ExceptionLogger() {
            // Initialisieurng der statischen Felder
            try {
                theEventLog = new EventLog( EventLogName );
            } catch {
                // Auftretende Ausnahmen werden ignoriert.
            }
        }
        #endregion


        #region Methods
        /// <summary>
        /// Erzeugen eines Eintrages im Ereignisprotokoll.
        /// </summary>
        /// <param name="eventSource">
        /// Zu verwendende Quelle.
        /// </param>
        /// <param name="ex">
        /// Die zu protokollierende Ausnahme.
        /// </param>
        public static void Write( string eventSource, System.Exception ex ) {
            try {
                theEventLog.Source = eventSource;
                StringBuilder msgText = new StringBuilder( string.Empty );
                System.Exception tmpEx = ex;
                // Zusammenstellung der Daten (
                while ( tmpEx != null ) {
                    if ( ( tmpEx.Source != null ) && 
                        ( tmpEx.Source.Length > 0 ) ) {
                        msgText.Append( string.Format( "Source: {0}\n", 
                            tmpEx.Source ) );
                    }
                    msgText.Append( string.Format( "Exception: {0}\n", 
                        tmpEx.GetType() ) );
                    if ( tmpEx.TargetSite != null ) {
                        msgText.Append( string.Format( "TargetSite: {0}\n", 
                            tmpEx.TargetSite.ToString() ) );
                    }
                    if ( ( tmpEx.HelpLink != null ) && 
                        ( tmpEx.HelpLink.Length > 0 ) ) {
                        msgText.Append( string.Format( "HelpLink: {0}\n", 
                            tmpEx.HelpLink ) );
                    }
                    if ( ( tmpEx.Message != null ) && 
                        ( tmpEx.Message.Length > 0 ) ) {
                        msgText.Append( string.Format( "Message: {0}\n", 
                            tmpEx.Message ) );
                    }
                    if ( ( tmpEx.StackTrace != null ) && 
                        ( tmpEx.StackTrace.Length > 0 ) ) {
                        msgText.Append( string.Format( "Call stack:\n{0}\n\n", 
                            tmpEx.StackTrace ) );
                    }
                    tmpEx = tmpEx.InnerException;
                }
                // Schreiben der Daten
                if ( msgText.Length > 0 ) {
                    theEventLog.WriteEntry( msgText.ToString(), 
                        EventLogEntryType.Error );
                }
            } catch {
                // Auftretende Ausnahmen werden ignoriert.
            }
        }

        /// <summary>
        /// Erzeugen eines Eintrages im Ereignisprotokoll.
        /// </summary>
        /// <param name="eventSource">
        /// Zu verwendende Quelle.
        /// </param>
        /// <param name="msg">
        /// Die zu protokollierende Meldung.
        /// </param>
        public static void Write( string eventSource, string msg ) {
            try {
                theEventLog.Source = eventSource;
                // Schreiben der Daten
                if ( ( msg != null ) && ( msg.Length > 0 ) ) {
                    theEventLog.WriteEntry( msg, EventLogEntryType.Error );
                }
            } catch {
                // Auftretende Ausnahmen werden ignoriert.
            }
        }

        /// <summary>
        /// Erzeugen eines Eintrages im Ereignisprotokoll.
        /// </summary>
        /// <param name="eventSource">
        /// Zu verwendende Quelle.
        /// </param>
        /// <param name="msg">
        /// Die zu protokollierende Meldung.
        /// </param>
        /// <param name="entryType">
        /// Der Typ des zu erzeugenden Eintrages.
        /// </param>
        public static void Write( string eventSource, string msg,
            EventLogEntryType entryType ) {
            try {
                theEventLog.Source = eventSource;
                // Schreiben der Daten
                if ( ( msg != null ) && ( msg.Length > 0 ) ) {
                    theEventLog.WriteEntry( msg, entryType );
                }
            } catch {
                // Auftretende Ausnahmen werden ignoriert.
            }
        }
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        // Name des zu verwendenden Ereignisprotokolls
        private const string EventLogName = "Application";
        // Statische Instanz der Klasse
        private static EventLog theEventLog = null;
        #endregion
    }
    #endregion
}
