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

namespace uOperate.TSMServer.Api.Core.Configuration {

   #region Enum InstanceRoles
   // ------------------------------------------------------------------------------------------
   /// <summary>
   /// Definierte Rollen einer TSM-Instanz.
   /// </summary>
   // ------------------------------------------------------------------------------------------
   [Flags]
   public enum InstanceRoles: byte {
      /// <summary>
      /// Keine definierte Rolle.
      /// </summary>
      None = 0,

      /// <summary>
      /// Instanz ist Library Manager für mehere Instanzen.
      /// </summary>
      LibraryManager = 1,

      /// <summary>
      /// Instanz ist Library Client.
      /// </summary>
      LibraryClient = 2,

      /// <summary>
      /// Instanz ist Configuration Manager für mehrere Instanzen.
      /// </summary>
      ConfigurationManager = 4,

      /// <summary>
      /// Instanz ist Event Server für mehrere Instanzen.
      /// </summary>
      EventServer = 8
   }
   #endregion
}
