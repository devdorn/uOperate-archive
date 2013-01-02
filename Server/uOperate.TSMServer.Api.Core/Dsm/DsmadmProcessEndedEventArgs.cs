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

namespace uOperate.TSMServer.Api.Core.Dsm {

   #region Class DsmadmProcessEndedEventArgs
   // -------------------------------------------------------------------------
   /// <summary>
   /// Von EventArgs abgeleitete Klasse für Ereignisbehandlungsroutinen, die in 
   /// der Klasse DsmadmCommandProcessor bei Beendigung des administrativen 
   /// Clients dsmadmc des Tivoli Storage Managers zur Bereitstellung der
   /// Prozessinformationen verwendet wird
   /// </summary>
   // -------------------------------------------------------------------------
   public class DsmadmProcessEndedEventArgs: EventArgs {

      #region Fields
      /// <summary>
      /// Leeres Argument.
      /// </summary>
      new public static readonly DsmadmProcessEndedEventArgs Empty = new DsmadmProcessEndedEventArgs();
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
