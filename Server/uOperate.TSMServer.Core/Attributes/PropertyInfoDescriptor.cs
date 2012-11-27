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
using System.Reflection;

namespace uOperate.TSMServer.Core.Attributes {

    #region Class PropertyInfoDescriptor
    // -------------------------------------------------------------------------
    /// <summary>
    /// Die Klasse ist eine von PropertyDescriptor abgeleitete Klasse und ist 
    /// Teil der Implementierung von dynamischen Attributen.
    /// </summary>
    /// <see cref="System.ComponentModel.PropertyDescriptor"/>
    // -------------------------------------------------------------------------
    internal class PropertyInfoDescriptor: PropertyDescriptor {

        #region Constructors
        /// <summary>
        /// Konstruktor.
        /// </summary>
        /// <see cref="System.ComponentModel.PropertyDescriptor"/>
        public PropertyInfoDescriptor( PropertyInfo prop, Attribute[] attribs )
            : base( prop.Name, attribs ) {
            pi = prop;
        }
        #endregion


        #region Public and protected properties
        /// <see cref="System.ComponentModel.PropertyDescriptor.IsReadOnly"/>
        public override bool IsReadOnly {
            get {
                return ( this.Attributes.Contains(
                    new ReadOnlyAttribute( true ) ) );
            }
        }

        /// <see cref="System.ComponentModel.PropertyDescriptor.ComponentType"/>
        public override Type ComponentType {
            get {
                return ( pi.DeclaringType );
            }
        }

        /// <see cref="System.ComponentModel.PropertyDescriptor.PropertyType"/>
        public override Type PropertyType {
            get {
                return ( pi.PropertyType );
            }
        }
        #endregion


        #region Methods
        /// <see cref="System.ComponentModel.PropertyDescriptor.GetValue"/>
        public override object GetValue( object component ) {
            return ( pi.GetValue( component, null ) );
        }

        /// <see cref="System.ComponentModel.PropertyDescriptor.CanResetValue"/>
        public override bool CanResetValue( object component ) {
            return ( ( this.IsReadOnly == false ) &&
                ( ( this.DefaultValue != null ) &&
                ( this.DefaultValue.Equals( this.GetValue(
                    component ) ) == false ) ) );
        }

        /// <see cref="System.ComponentModel.PropertyDescriptor.ResetValue"/>
        public override void ResetValue( object component ) {
            this.SetValue( component, this.DefaultValue );
        }

        /// <see cref="System.ComponentModel.PropertyDescriptor.SetValue"/>
        public override void SetValue( object component, object value ) {
            pi.SetValue( component, value, null );
        }

        /// <see cref="System.ComponentModel.PropertyDescriptor.ShouldSerializeValue"/>
        public override bool ShouldSerializeValue( object component ) {
            return ( ( this.IsReadOnly == false ) &&
                ( ( this.DefaultValue != null ) &&
                ( this.DefaultValue.Equals( this.GetValue(
                    component ) ) == false ) ) );
        }
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        private PropertyInfo pi;

        /// <summary>Liefert den Standardwert der Eigenschaft.</summary>
        private object DefaultValue {
            get {
                if ( ( pi.IsDefined( 
                    typeof( DefaultValueAttribute ), false ) ) == true ) {
                    return ( ( (DefaultValueAttribute)pi.GetCustomAttributes(
                        typeof( DefaultValueAttribute ), false )[0] ).Value );
                }
                return ( null );
            }
        }
        #endregion
    }
    #endregion
}
