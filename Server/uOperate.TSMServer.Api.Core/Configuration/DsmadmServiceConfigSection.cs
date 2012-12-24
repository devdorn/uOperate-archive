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
using System.Configuration;
using System.ComponentModel;

namespace uOperate.TSMServer.Api.Core.Configuration {

   #region Class DsmadmServiceConfigSection
   // -----------------------------------------------------------------------------------------
   /// <summary>
   /// Klasse zur Abbildung der Konfigurationssektion dsmadmService.
   /// </summary>
   // ------------------------------------------------------------------------------------------
   public sealed class DsmadmServiceConfigSection: ConfigurationSection {

      #region Constructors
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Standardkonstruktor.
      /// </summary>
      public DsmadmServiceConfigSection()
         : base() {
      }

      /// <summary>
      /// Statischer Konstruktor der Klasse.
      /// </summary>
      static DsmadmServiceConfigSection() {
         // Eigenschaften erzeugen
         propRegisteredServers = new ConfigurationProperty( "registeredServers", typeof( InstanceElementCollection ), null, ConfigurationPropertyOptions.IsRequired );
      }
      // ---------------------------------------------------------------------------------------
      #endregion


      #region Public and protected properties
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Alle TSM-Server müssen in der Sektion registeredServers mit Hilfe des Elementes 
      /// instance aufgeführt werden.
      /// </summary>
      [ConfigurationProperty( "registeredServers" )]
      public InstanceElementCollection RegisteredProvider {
         get {
            return ( (InstanceElementCollection)base[propRegisteredServers] );
         }
      }
      // ---------------------------------------------------------------------------------------
      #endregion


      #region Private members (methods, properties, events, constructors, fields)
      // ---------------------------------------------------------------------------------------
      private static ConfigurationProperty propRegisteredServers;
      // ---------------------------------------------------------------------------------------
      #endregion
   }
   #endregion
}
