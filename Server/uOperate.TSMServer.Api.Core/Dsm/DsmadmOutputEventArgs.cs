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

   #region Class DsmadmOutputEventArgs
   // -------------------------------------------------------------------------
   /// <summary>
   /// Von EventArgs abgeleitete Klasse für Ereignisbehandlungsroutinen, die in 
   /// der Klasse DsmadmCommandProcessor die Ausgabe des administrativen Clients 
   /// dsmadmc des Tivoli Storage Managers aufnimmt.
   /// </summary>
   // -------------------------------------------------------------------------
   public class DsmadmOutputEventArgs: EventArgs {

      #region Fields
      /// <summary>
      /// Leeres Argument.
      /// </summary>
      new public static readonly DsmadmOutputEventArgs Empty = new DsmadmOutputEventArgs();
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
}
