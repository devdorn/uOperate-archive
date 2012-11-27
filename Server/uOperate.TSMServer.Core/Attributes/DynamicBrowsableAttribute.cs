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
using System.ComponentModel;

namespace uOperate.TSMServer.Core.Attributes {

    #region Class DynamicBrowsableAttribute
    // -------------------------------------------------------------------------
    /// <summary>
    /// Von DependsOnAttribute abgeleitete Klasse, die eine dynamische 
    /// Implementierung der Klasse BrowsableAttribute darstellt.
    /// </summary>
    /// <see cref="uOperate.TSMServer.Core.Attributes.DependsOnAttribute"/>
    /// <see cref="System.ComponentModel.BrowsableAttribute"/>
    // -------------------------------------------------------------------------
    public class DynamicBrowsableAttribute: DependsOnAttribute {

        #region Constructors
        /// <summary>
        /// Konstruktor.
        /// </summary>
        /// <param name="property">
        /// Name der Eigenschaft.
        /// </param>
        public DynamicBrowsableAttribute( string property )
            : base( property ) {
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
        public DynamicBrowsableAttribute( string property, int index )
            : base( property, index ) {
        }
        #endregion


        #region Methods
        /// <summary>
        /// Dynamische Erzeugung einer Instanz vom Typ BrowsableAttribute.
        /// </summary>
        /// <param name="value">
        /// Objekt zur Bestimmung des Wertes des Attributes.
        /// </param>
        /// <returns>
        /// Dynamisch erzeugte Instanz vom Typ BrowsableAttribute.
        /// </returns>
        protected override Attribute OnEvaluateComplete( object value ) {
            Attribute attr = null;
            Type t = value.GetType();
            bool br = true;
            try {
                if ( value == null ) {
                    return ( new BrowsableAttribute( false ) );
                }
                // Wert von value bestimmt Browsable-Eigenschaft von 
                // BrowsableAttribute in Abhängigkeit vom Typ der Eigenschaft.
                // Es werden nur die build-in-Datentypen unterstützt.
                if ( t == typeof( string ) ) {
                    br = !( string.IsNullOrEmpty( (string)value ) );
                } else if ( t == typeof( bool ) ) {
                    br = (bool)value;
                } else if ( t == typeof( byte ) ) {
                    br = !( ( ( (byte)value == 0 ) ||
                        ( (byte)value == byte.MinValue ) ) );
                } else if ( t == typeof( sbyte ) ) {
                    br = !( ( ( (sbyte)value == 0 ) ||
                        ( (sbyte)value == sbyte.MinValue ) ) );
                } else if ( t == typeof( char ) ) {
                    br = !( ( ( char.IsWhiteSpace( (char)value ) == true ) ||
                        ( (char)value == char.MinValue ) ) );
                } else if ( t == typeof( decimal ) ) {
                    br = !( ( ( (decimal)value == 0m ) ||
                        ( (decimal)value == decimal.MinValue ) ) );
                } else if ( t == typeof( double ) ) {
                    br = !( ( ( (double)value == 0d ) ||
                        ( (double)value == double.MinValue ) ) );
                } else if ( t == typeof( float ) ) {
                    br = !( ( ( (float)value == 0f ) ||
                        ( (float)value == float.MinValue ) ) );
                } else if ( t == typeof( int ) ) {
                    br = !( ( ( (int)value == 0 ) ||
                        ( (int)value == int.MinValue ) ) );
                } else if ( t == typeof( uint ) ) {
                    br = !( ( ( (uint)value == 0u ) ||
                        ( (uint)value == uint.MinValue ) ) );
                } else if ( t == typeof( long ) ) {
                    br = !( ( ( (long)value == 0L ) ||
                        ( (long)value == long.MinValue ) ) );
                } else if ( t == typeof( ulong ) ) {
                    br = !( ( ( (ulong)value == 0uL ) ||
                        ( (ulong)value == ulong.MinValue ) ) );
                } else if ( t == typeof( short ) ) {
                    br = !( ( ( (short)value == 0 ) ||
                        ( (short)value == short.MinValue ) ) );
                } else if ( t == typeof( ushort ) ) {
                    br = !( ( ( (ushort)value == 0u ) ||
                        ( (ushort)value == ushort.MinValue ) ) );
                } else {
                    br = true;
                }
                attr = new BrowsableAttribute( br );
            } catch {
                attr = new BrowsableAttribute( true );
            }
            return ( attr );
        }
        #endregion
    }
    #endregion
}
