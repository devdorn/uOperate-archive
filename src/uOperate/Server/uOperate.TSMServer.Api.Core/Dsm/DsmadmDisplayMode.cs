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

   #region Enum DsmadmDisplayMode
   // -------------------------------------------------------------------------
   /// <summary>
   /// Kommandozeilenoption DISPLaymode
   /// des Tivoli Storage Managers.
   /// </summary>
   // -------------------------------------------------------------------------
   public enum DsmadmDisplayMode {
      /// <summary>
      /// Option nicht gesetzt, Default verwenden.
      /// </summary>
      None = 0,
      /// <summary>
      /// List Format.
      /// </summary>
      List = 1,
      /// <summary>
      /// Tabellenformat.
      /// </summary>
      Table = 2
   }
   #endregion
}
