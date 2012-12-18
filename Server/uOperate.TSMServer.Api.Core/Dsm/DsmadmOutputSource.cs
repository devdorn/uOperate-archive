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
}
