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
using System.Collections.Generic;
using System.Collections.Specialized;
using System.Text;
using System.Threading;
using System.Security;
using System.Security.Principal;
using System.Security.Permissions;
using System.Runtime.Serialization;

namespace uOperate.TSMServer.Api.Core.Dsm {

   #region Class DsmadmException
   // -------------------------------------------------------------------------
   /// <summary>
   /// Basisklasse für alle innerhalb der Library ausgelösten Exceptions.
   /// </summary>
   // -------------------------------------------------------------------------
   public class DsmadmException: System.ApplicationException {

      #region Constructors
      /// <summary>
      /// Standard constructor.
      /// </summary>
      public DsmadmException()
         : base() {
         Initialize();
      }

      /// <summary>
      /// Constructor.
      /// </summary>
      public DsmadmException( string message )
         : base( message ) {
         Initialize();
      }

      /// <summary>
      /// Constructor.
      /// </summary>
      public DsmadmException( string message, System.Exception inner )
         : base( message, inner ) {
         Initialize();
      }

      /// <summary>
      /// SConstructor.
      /// </summary>
      protected DsmadmException( SerializationInfo info, StreamingContext context )
         : base( info, context ) {
         // Initialisierung der Instanz
         this.machineName = info.GetString( "machineName" );
         this.appDomainName = info.GetString( "appDomainName" );
         this.windowsIdentityName = info.GetString( "windowsIdentityName" );
         this.threadIdentityName = info.GetString( "threadIdentityName" );
         this.dateTimeCreated = info.GetDateTime( "dateTimeCreated" );
         this.additionalInformation = (NameValueCollection)info.GetValue( "additionalInformation", typeof( NameValueCollection ) );
      }
      // ---------------------------------------------------------------------------------------
      #endregion


      #region Public and protected properties
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// MaschineName
      /// </summary>
      public string MachineName {
         get {
            return ( this.machineName );
         }
      }

      /// <summary>
      /// AppDomainName
      /// </summary>
      public string AppDomainName {
         get {
            return ( this.appDomainName );
         }
      }

      /// <summary>
      /// WindowsIdentityName
      /// </summary>
      public string WindowsIdentityName {
         get {
            return ( this.windowsIdentityName );
         }
      }

      /// <summary>
      /// ThreadIdentityName
      /// </summary>
      public string ThreadIdentityName {
         get {
            return ( this.threadIdentityName );
         }
      }

      /// <summary>
      /// DateTimeCreated
      /// </summary>
      public DateTime DateTimeCreated {
         get {
            return ( this.dateTimeCreated );
         }
      }

      /// <summary>
      /// AdditionalInformation
      /// </summary>
      public NameValueCollection AdditionalInformation {
         get {
            return ( this.additionalInformation );
         }
      }
      // ---------------------------------------------------------------------------------------
      #endregion


      #region Internal and private fields
      // ---------------------------------------------------------------------------------------
      // Informationen zur Laufzeitumgebung.
      private string machineName = string.Empty;
      private string appDomainName = string.Empty;
      private string windowsIdentityName = string.Empty;
      private string threadIdentityName = string.Empty;
      private DateTime dateTimeCreated = DateTime.Now;
      // zusätzliche Informationen (frei verwendbar) 
      private NameValueCollection additionalInformation = new NameValueCollection();

      // ---------------------------------------------------------------------------------------
      #endregion


      #region Internal and private methods
      // ---------------------------------------------------------------------------------------
      private void Initialize() {
         // Informationen zur Laufzeitumgebung ermitteln.
         // MaschineName
         try {
            this.machineName = Environment.MachineName;
         } catch {
            this.machineName = string.Empty;
         }
         // AppDomainName
         try {
            this.appDomainName = AppDomain.CurrentDomain.FriendlyName;
         } catch {
            this.appDomainName = string.Empty;
         }
         // WindowsIdentity
         try {
            this.windowsIdentityName = WindowsIdentity.GetCurrent().Name;
         } catch {
            this.windowsIdentityName = string.Empty;
         }
         // ThreadIdentityName
         try {
            this.threadIdentityName = Thread.CurrentPrincipal.Identity.Name;
         } catch {
            this.threadIdentityName = string.Empty;
         }
      }
      // ---------------------------------------------------------------------------------------
      #endregion
   }
   #endregion
}
