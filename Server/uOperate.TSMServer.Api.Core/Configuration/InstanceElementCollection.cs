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

   #region Class InstanceElementCollection
   // -----------------------------------------------------------------------------------------
   /// <summary>
   /// Klasse zur Abbildung der Collection des Konfigurationselements implementedBy.
   /// </summary>
   /// <seealso cref="System.Configuration.ConfigurationPropertyCollection"/>
   // ------------------------------------------------------------------------------------------
   [ConfigurationCollection( typeof( InstanceElement ), AddItemName = "instance",
      CollectionType = ConfigurationElementCollectionType.BasicMap )]
   public sealed class InstanceElementCollection: ConfigurationElementCollection {

      #region Constructors
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Standardkonstruktor.
      /// </summary>
      public InstanceElementCollection() 
         : base() {
      }

      /// <summary>
      /// Statischer Konstruktor der Klasse.
      /// </summary>
      static InstanceElementCollection() {
         // Kollektion erzeugen
         properties = new ConfigurationPropertyCollection();
      }
      // ---------------------------------------------------------------------------------------
      #endregion


      #region Public and protected properties
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// Properties.
      /// </summary>
      protected override ConfigurationPropertyCollection Properties {
         get {
            return ( properties );
         }
      }
      /// <summary>
      /// CollectionType.
      /// </summary>
      public override ConfigurationElementCollectionType CollectionType {
         get {
            return ( ConfigurationElementCollectionType.BasicMap );
         }
      }
      /// <summary>
      /// ElementName.
      /// </summary>
      protected override string ElementName {
         get {
            return ( "instance" );
         }
      }

      /// <summary>
      /// Indexer für Instance-Collection.
      /// </summary>
      /// <param name="index">
      /// Index.
      /// </param>
      /// <returns>
      /// InstanceElement aus Collection.
      /// </returns>
      public InstanceElement this[int index] {
         get {
            return ( (InstanceElement)base.BaseGet( index ) );
         }
         set {
            if ( base.BaseGet( index ) != null ) {
               base.BaseRemoveAt( index );
            }
            base.BaseAdd( index, value );
         }
      }
      // ---------------------------------------------------------------------------------------
      #endregion


      #region Public and protected methods
      // ---------------------------------------------------------------------------------------
      /// <summary>
      /// CreateNewElement.
      /// </summary>
      protected override ConfigurationElement CreateNewElement() {
         return ( new InstanceElement() );
      }

      /// <summary>
      /// GetElementKey.
      /// </summary>
      protected override object GetElementKey( ConfigurationElement element ) {
         return ( ( element as InstanceElement ).InstanceId );
      }
      // ---------------------------------------------------------------------------------------
      #endregion


      #region Private members (methods, properties, events, constructors, fields)
      // ---------------------------------------------------------------------------------------
      private static ConfigurationPropertyCollection properties;
      // ---------------------------------------------------------------------------------------
      #endregion
   }
   #endregion
}
