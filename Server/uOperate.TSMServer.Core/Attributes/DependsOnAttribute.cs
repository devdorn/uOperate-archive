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
using System.Reflection;

namespace uOperate.TSMServer.Core.Attributes {

    #region Class DependsOnAttribute
    // -------------------------------------------------------------------------
    /// <summary>
    /// Von Attribute abgeleitete, abstrakte Klasse als Basisklasse für die 
    /// Implementierung von dynamischen Attributen zur Verwendung in 
    /// PropertyGrid-Komponenten.
    /// </summary>
    /// <see cref="System.Attribute"/>
    // -------------------------------------------------------------------------
    [AttributeUsage( AttributeTargets.Property )]
    public abstract class DependsOnAttribute: Attribute {

        #region Constructors
        /// <summary>
        /// Konstruktor.
        /// </summary>
        /// <param name="property">
        /// Name der Eigenschaft.
        /// </param>
        protected DependsOnAttribute( string property )
            : base() {
            this.property = property;
            this.index = null;
        }

        /// <summary>
        /// Konstruktor.
        /// </summary>
        /// <param name="property">
        /// Name der Eigenschaft.
        /// </param>
        /// <param name="index">
        /// Index der Eigenschaft.
        /// </param>
        protected DependsOnAttribute( string property, int index )
            : base() {
            this.property = property;
            this.index = new object[] { index };
        }
        #endregion


        #region Public and protected properties
        /// <summary>
        /// Auswertung eines Attributes der angegebenen Eigenschaft.
        /// </summary>
        /// <param name="container">
        /// Objekt (Container), welches das Attribut enthält.
        /// </param>
        /// <returns>
        /// Dynamisch ermitteltes Attribut.
        /// </returns>
        public Attribute Evaluate( object container ) {
            // Auswertung erfolgt über spezifische Implementierung
            return ( OnEvaluateComplete( Eval( container, property, index ) ) );
        }
        #endregion


        #region Methods
        /// <summary>
        /// Spezifische Implementierung zur Auswertung von dynamischen 
        /// Attributen.
        /// </summary>
        /// <param name="value">
        /// Wert zur Bestimmung des Attributes.
        /// </param>
        /// <returns>
        /// Dynamisch ermitteltes Attribut.
        /// </returns>
        protected abstract Attribute OnEvaluateComplete( object value );
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        private string property;
        private object[] index;

        /// <summary>Ermittelt den Wert eines Attributes.</summary>
        /// <param name="container">Objekt (Container), welches das Attribut 
        /// enthält.</param>
        /// <param name="property">Name der Eigenschaft.</param>
        /// <param name="index">Index der Eigenschaft.</param>
        /// <returns>Wert des Attributes.</returns>
        private object Eval( object container, string property, 
            object[] index ) {
            PropertyInfo pInfo = container.GetType().GetProperty( property );
            if ( pInfo != null ) {
                return ( pInfo.GetValue( container, index ) );
            }
            return ( null );
        }
        #endregion
    }
    #endregion
}
