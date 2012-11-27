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
using System.Globalization;

namespace uOperate.TSMServer.Core.Converters {

    #region Class TcpServerNameConverter
    // -------------------------------------------------------------------------
    /// <summary>
    /// Von TypeConverter abgeleitete Klasse zur Verwendung in Komponenten vom 
    /// PropertyGrid zur Konvertierung der Eigenschaft TcpServerName (TCP/IP 
    /// Adresse (oder DNS Name) der Tivoli Storage Manager Server Instanz.). 
    /// </summary>
    /// <see cref="System.ComponentModel.TypeConverter"/>
    // -------------------------------------------------------------------------
    internal class TcpServerNameConverter: TypeConverter {

        #region Methods
        /// <see cref="System.ComponentModel.TypeConverter.CanConvertFrom(ITypeDescriptorContext,Type)"/>
        public override bool CanConvertFrom( ITypeDescriptorContext context,
            Type sourceType ) {
            // zu konvertierender Wert muss vom Typ string sein
            return ( ( sourceType == typeof( string ) ) ||
                base.CanConvertFrom( context, sourceType ) );
        }

        /// <see cref="System.ComponentModel.TypeConverter.ConvertFrom(ITypeDescriptorContext,CultureInfo,object)"/>
        public override object ConvertFrom( ITypeDescriptorContext context,
            CultureInfo culture, object value ) {
            // Konvertierung eines Wertes vom Typ string in den Typ string
            if ( !( value is string ) ) {
                return ( base.ConvertFrom( context, culture, value ) );
            }
            if ( ( (string)value ).ToLower().Trim() ==
                Properties.Resources.ConverterTxtDsmOpt ) {
                return ( string.Empty );
            }
            return ( ( (string)value ).Trim() );
        }

        /// <see cref="System.ComponentModel.TypeConverter.ConvertTo(ITypeDescriptorContext,CultureInfo,object,Type)"/>
        public override object ConvertTo( ITypeDescriptorContext context,
            CultureInfo culture, object value, Type destinationType ) {
            // Konvertierung eines Wertes vom Typ string in den Typ string
            if ( destinationType == null ) {
                throw new ArgumentNullException( "destinationType" );
            }
            if ( destinationType == typeof( string ) ) {
                if ( string.IsNullOrEmpty( (string)value ) == true ) {
                    return ( Properties.Resources.ConverterTxtDsmOpt );
                }
                return ( ( (string)value ).Trim() );
            }
            return ( base.ConvertTo( context, culture, value,
                destinationType ) );
        }
        #endregion
    }
    #endregion
}
