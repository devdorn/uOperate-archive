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
using System.Configuration;
using System.ComponentModel;
using uOperate.TSMServer.Api.Core.Helpers;

namespace uOperate.TSMServer.Api.Core.Configuration {

   #region Class InstanceElement
   // -----------------------------------------------------------------------------------------
   /// <summary>
   /// Klasse zur Abbildung des Konfigurationselements instance.
   /// </summary>
   // ------------------------------------------------------------------------------------------
   public sealed class InstanceElement: ConfigurationElement {

      #region Constructors
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Standardkonstruktor.
      /// </summary>
      public InstanceElement()
         : base() {
      }

      /// <summary>
      /// Statischer Konstruktor der Klasse.
      /// </summary>
      static InstanceElement() {
         // Eigenschaften erzeugen
         propInstanceId = new ConfigurationProperty( "id", typeof( Guid ), (object)Guid.Empty, ConfigurationPropertyOptions.IsRequired );
         propInstanceName = new ConfigurationProperty( "name", typeof( string ), (object)string.Empty, ConfigurationPropertyOptions.IsRequired );
         propInstanceRoles = new ConfigurationProperty( "roles", typeof( InstanceRoles ), (object)InstanceRoles.None, ConfigurationPropertyOptions.None );
         propTcpServername = new ConfigurationProperty( "tcpServername", typeof( string ), (object)string.Empty, ConfigurationPropertyOptions.IsRequired );
         propTcpPort = new ConfigurationProperty( "tcpPort", typeof( int ), (object)1500, ConfigurationPropertyOptions.None );
         propUserId = new ConfigurationProperty( "userId", typeof( string ), (object)string.Empty, ConfigurationPropertyOptions.IsRequired );
         propPassword = new ConfigurationProperty( "password", typeof( string ), (object)string.Empty, ConfigurationPropertyOptions.IsRequired );
         // Collection erzeugen und Eigenschaften hinzufügen
         properties = new ConfigurationPropertyCollection();
         properties.Add( propInstanceId );
         properties.Add( propInstanceName );
         properties.Add( propInstanceRoles );
         properties.Add( propTcpServername );
         properties.Add( propTcpPort );
         properties.Add( propUserId );
         properties.Add( propPassword );
         // Ver- und Entschlüsselung
         dp = new DPAPIWrapper( DPAPIWrapper.Store.USE_MACHINE_STORE );
      }
      // ---------------------------------------------------------------------------------------
      #endregion


      #region Public and protected properties
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Id einer TSM-Instanz, welche die Instanz systemweit eindeutig identifiziert.
      /// Die Angabe innerhalb der Konfiguration ist zwingend.
      /// </summary>
      [ConfigurationProperty( "id", IsRequired = true )]
      public Guid InstanceId {
         get {
            return ( (Guid)base[propInstanceId] );
         }
      }

      /// <summary>
      /// Name einer TSM-Instanz, welcher als Anzeigename verwendet wird.
      /// Die Angabe innerhalb der Konfiguration ist zwingend.
      /// </summary>
      [ConfigurationProperty( "name", IsRequired = true )]
      public string InstanceName {
         get {
            return ( (string)base[propInstanceName] );
         }
      }

      /// <summary>
      /// Rollen einer TSM-Instanz.
      /// Die Angabe innerhalb der Konfiguration ist wahlfrei. Der Standardwert ist None.
      /// </summary>
      [ConfigurationProperty( "roles" )]
      public InstanceRoles Roles {
         get {
            return ( (InstanceRoles)base[propInstanceRoles] );
         }
      }

      /// <summary>
      /// Hostname oder IP-Adresse einer TSM-Instanz.
      /// Die Angabe innerhalb der Konfiguration ist zwingend.
      /// </summary>
      [ConfigurationProperty( "tcpServername", IsRequired = true )]
      public string TcpServername {
         get {
            return ( (string)base[propTcpServername] );
         }
      }

      /// <summary>
      /// Zu verwendender TCP-Port für den Verbindungsaufbau zu einer TSM-Instanz.
      /// Die Angabe innerhalb der Konfiguration ist wahlfrei. Der Standardwert ist 1500.
      /// </summary>
      [ConfigurationProperty( "tcpPort" )]
      public int TcpPort {
         get {
            return ( (int)base[propTcpPort] );
         }
      }

      /// <summary>
      /// Zu verwendende Benutzerkennung für den Verbindungsaufbau zu einer TSM-Instanz.
      /// Die Angabe innerhalb der Konfiguration ist zwingend.
      /// </summary>
      [ConfigurationProperty( "userId", IsRequired = true )]
      public string UserId {
         get {
            return ( (string)base[propUserId] );
         }
      }

      /// <summary>
      /// Zu verwendendes Passwort der Benutzerkennung für den Verbindungsaufbau zu einer 
      /// TSM-Instanz. Das Passwort liegt in verschlüsselter From in der Konfigurationsdatei
      /// vor. Die Angabe innerhalb der Konfiguration ist zwingend.
      /// </summary>
      [ConfigurationProperty( "password", IsRequired = true )]
      public string Password {
         get {
            return ( Encoding.ASCII.GetString( dp.Decrypt( Convert.FromBase64String( (string)base[propPassword] ), null ) ) );
         }
      }
      // ---------------------------------------------------------------------------------------
      #endregion


      #region Private members (methods, properties, events, constructors, fields)
      // ---------------------------------------------------------------------------------------
      private static ConfigurationProperty propInstanceId;
      private static ConfigurationProperty propInstanceName;
      private static ConfigurationProperty propInstanceRoles;
      private static ConfigurationProperty propTcpServername;
      private static ConfigurationProperty propTcpPort;
      private static ConfigurationProperty propUserId;
      private static ConfigurationProperty propPassword;
      private static ConfigurationPropertyCollection properties;
      private static DPAPIWrapper dp = null;
      // ---------------------------------------------------------------------------------------
      #endregion
   }
   #endregion
}
