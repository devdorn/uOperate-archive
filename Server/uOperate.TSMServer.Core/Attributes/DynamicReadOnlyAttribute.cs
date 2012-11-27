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

    #region Class DynamicReadOnlyAttribute
    // -------------------------------------------------------------------------
    /// <summary>
    /// Von DependsOnAttribute abgeleitete Klasse, die eine dynamische 
    /// Implementierung der Klasse ReadOnlyAttribute darstellt.
    /// </summary>
    /// <see cref="uOperate.TSMServer.Core.Attributes.DependsOnAttribute"/>
    /// <see cref="System.ComponentModel.ReadOnlyAttribute"/>
    // -------------------------------------------------------------------------
    public class DynamicReadOnlyAttribute: DependsOnAttribute {

        #region Constructors
        /// <summary>
        /// Konstruktor.
        /// </summary>
        /// <param name="property">
        /// Name der Eigenschaft.
        /// </param>
        public DynamicReadOnlyAttribute( string property )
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
        public DynamicReadOnlyAttribute( string property, int index )
            : base( property, index ) {
        }
        #endregion


        #region Methods
        /// <summary>
        /// Dynamische Erzeugung einer Instanz vom Typ ReadOnlyAttribute.
        /// </summary>
        /// <param name="value">
        /// Objekt zur Bestimmung des Wertes des Attributes.
        /// </param>
        /// <returns>
        /// Dynamisch erzeugte Instanz vom Typ ReadOnlyAttribute.
        /// </returns>
        protected override Attribute OnEvaluateComplete( object value ) {
            Attribute attr = null;
            Type t = value.GetType();
            bool ro = false;
            try {
                if ( value == null ) {
                    return ( new ReadOnlyAttribute( true ) );
                }
                // Wert von value bestimmt IsReadOnly-Eigenschaft von 
                // ReadOnlyAttribute in Abhängigkeit vom Typ der Eigenschaft.
                // Es werden nur die build-in-Datentypen unterstützt.
                if ( t == typeof( string ) ) {
                    ro = string.IsNullOrEmpty( (string)value );
                } else if ( t == typeof( bool ) ) {
                    ro = !( (bool)value );
                } else if ( t == typeof( byte ) ) {
                    ro = ( ( (byte)value == 0 ) ||
                        ( (byte)value == byte.MinValue ) );
                } else if ( t == typeof( sbyte ) ) {
                    ro = ( ( (sbyte)value == 0 ) ||
                        ( (sbyte)value == sbyte.MinValue ) );
                } else if ( t == typeof( char ) ) {
                    ro = ( ( char.IsWhiteSpace( (char)value ) == true ) ||
                        ( (char)value == char.MinValue ) );
                } else if ( t == typeof( decimal ) ) {
                    ro = ( ( (decimal)value == 0m ) ||
                        ( (decimal)value == decimal.MinValue ) );
                } else if ( t == typeof( double ) ) {
                    ro = ( ( (double)value == 0d ) ||
                        ( (double)value == double.MinValue ) );
                } else if ( t == typeof( float ) ) {
                    ro = ( ( (float)value == 0f ) ||
                        ( (float)value == float.MinValue ) );
                } else if ( t == typeof( int ) ) {
                    ro = ( ( (int)value == 0 ) ||
                        ( (int)value == int.MinValue ) );
                } else if ( t == typeof( uint ) ) {
                    ro = ( ( (uint)value == 0u ) ||
                        ( (uint)value == uint.MinValue ) );
                } else if ( t == typeof( long ) ) {
                    ro = ( ( (long)value == 0L ) ||
                        ( (long)value == long.MinValue ) );
                } else if ( t == typeof( ulong ) ) {
                    ro = ( ( (ulong)value == 0uL ) ||
                        ( (ulong)value == ulong.MinValue ) );
                } else if ( t == typeof( short ) ) {
                    ro = ( ( (short)value == 0 ) ||
                        ( (short)value == short.MinValue ) );
                } else if ( t == typeof( ushort ) ) {
                    ro = ( ( (ushort)value == 0u ) ||
                        ( (ushort)value == ushort.MinValue ) );
                } else {
                    ro = false;
                }
                attr = new ReadOnlyAttribute( ro );
            } catch {
                attr = new ReadOnlyAttribute( false );
            }
            return ( attr );
        }
        #endregion
    }
    #endregion
}
