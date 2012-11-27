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
using System.Text.RegularExpressions;
using System.Xml;
using System.Xml.Serialization;
using uOperate.TSMServer.Core.Attributes;
using uOperate.TSMServer.Core.Converters;

namespace uOperate.TSMServer.Core.Dsm {

    #region Class DsmConfigBase
    // -------------------------------------------------------------------------
    /// <summary>
    /// Basisklasse für alle Klassen, die der Verwaltung der 
    /// Konfigurationseinstellungen des administrativen Clients dsmadmc des 
    /// Tivoli Storage Managers dienen. Die Basisklasse implementiert die 
    /// Schnittstelle ICustomTypeDescriptor, die Teil der Implementierung von
    /// dynamischen Attributen für die Verwendung in PropertyGrid-Komponenten
    /// ist.
    /// </summary>
    // -------------------------------------------------------------------------
    public class DsmConfigBase: IComparable, IComparable<DsmConfigBase>,
        IEquatable<DsmConfigBase>, ICustomTypeDescriptor {

        #region Constructors
        /// <summary>
        /// Konstruktor.
        /// </summary>
        /// <param name="name">
        /// Name der zu verwaltenden Verbindung.
        /// </param>
        /// <exception cref="System.ArgumentNullException">
        /// Wird ausgelöst, wenn name nicht dem Format von C#-Bezeichnern
        /// folgt oder als leere Zeichenkette übergeben wird.
        /// </exception>
        public DsmConfigBase( string name ) {
            if ( string.IsNullOrEmpty( name ) == true ) {
                throw new ArgumentNullException( "Name" );
            }
            this.name = name.Trim();
        }
        #endregion


        #region Public and protected properties
        /// <summary>
        /// Eindeutiger Name der zu verwaltenden Verbindung. 
        /// </summary>
        [Browsable(false),
        XmlAttribute]
        public string Name {
            get {
                return ( this.name );
            }
            set {
                if ( string.IsNullOrEmpty( value ) == true ) {
                    throw new ArgumentNullException( "Name" );
                }
                this.name = value.Trim();
            }
        }
        #endregion


        #region Methods
        /// <see cref="System.Object.ToString"/>
        public override string ToString() {
            if ( string.IsNullOrEmpty( this.name ) ) {
                return ( string.Empty );
            }
            return ( this.name );
        }

        /// <see cref="System.Object.GetHashCode"/>
        public override int GetHashCode() {
            return ( this.name.GetHashCode() );
        }

        /// <see cref="System.Object.Equals(object)"/>
        public override bool Equals( object o ) {
            if ( o == null ) {
                return base.Equals( o );
            }
            if ( o is DsmConfigBase ) {
                return ( this.name == ( (DsmConfigBase)o ).name );
            }
            return ( false );
        }

        /// <summary>
        /// Vergleichsoperator ==. Vergleich zweier Instanzen vom Typ 
        /// DsmCommandProcessorConfig auf Gleichheit. Die zu vergleichenden 
        /// Instanzen sind gleich, wenn der Wert der Eigenschaft Name der 
        /// beiden Instanzen gleich ist.
        /// </summary>
        /// <param name="a">1. zu vergleichende Instanz.</param>
        /// <param name="b">2. zu vergleichende Instanz.</param>
        /// <returns>
        /// true, bei Gleichheit, ansonsten false.
        /// </returns>
        public static bool operator ==( DsmConfigBase a, DsmConfigBase b ) {
            if ( ( (object)a == null ) && ( (object)b == null ) ) {
                return ( true );
            }
            if ( ( (object)a == null ) || ( (object)b == null ) ) {
                return ( false );
            }
            return ( a.name == b.name );
        }

        /// <summary>
        /// Vergleichsoperator !=. Vergleich zweier Instanzen vom Typ 
        /// DsmCommandProcessorConfig auf Ungleichheit. Die zu vergleichenden 
        /// Instanzen sind ungleich, wenn der Wert der Eigenschaft Name der 
        /// beiden Instanzen ungleich ist.
        /// </summary>
        /// <param name="a">1. zu vergleichende Instanz.</param>
        /// <param name="b">2. zu vergleichende Instanz.</param>
        /// <returns>
        /// true, bei Ungleichheit, ansonsten false.
        /// </returns>
        public static bool operator !=( DsmConfigBase a, DsmConfigBase b ) {
            return ( !( a == b ) );
        }
        #endregion


        #region IComparable
        /// <see cref="System.IComparable.CompareTo"/>
        public int CompareTo( object obj ) {
            if ( obj == null ) {
                return ( 1 );
            }
            if ( !( obj is DsmConfigBase ) ) {
                throw new ArgumentException( string.Format(
                    Properties.Resources.ArgumentExceptionInvalidType,
                    "DsmConfigBase" ) );
            }
            return ( CompareTo( (DsmConfigBase)obj ) );
        }
        #endregion


        #region IComparable<DsmConfigBase>
        /// <see cref="System.IComparable&lt;T&gt;.CompareTo"/>
        public int CompareTo( DsmConfigBase other ) {
            return ( this.name.CompareTo( other.name ) );
        }
        #endregion


        #region IEquatable<DsmConfigBase>
        /// <see cref="System.IEquatable&lt;T&gt;.Equals"/>
        public bool Equals( DsmConfigBase other ) {
            return ( this.name == other.name );
        }
        #endregion


        #region ICustomTypeDescriptor
        /// <see cref="System.ComponentModel.ICustomTypeDescriptor.GetConverter"/>
        public TypeConverter GetConverter() {
            return ( TypeDescriptor.GetConverter( this, true ) );
        }

        /// <see cref="System.ComponentModel.ICustomTypeDescriptor.GetEvents(System.Attribute[])"/>
        public EventDescriptorCollection GetEvents( Attribute[] attributes ) {
            return ( TypeDescriptor.GetEvents( this, attributes, true ) );
        }

        /// <see cref="System.ComponentModel.ICustomTypeDescriptor.GetEvents()"/>
        public EventDescriptorCollection GetEvents() {
            return ( TypeDescriptor.GetEvents( this, true ) );
        }

        /// <see cref="System.ComponentModel.ICustomTypeDescriptor.GetComponentName"/>
        public string GetComponentName() {
            return ( TypeDescriptor.GetComponentName( this, true ) );
        }

        /// <see cref="System.ComponentModel.ICustomTypeDescriptor.GetPropertyOwner"/>
        public object GetPropertyOwner( PropertyDescriptor pd ) {
            return ( this );
        }

        /// <see cref="System.ComponentModel.ICustomTypeDescriptor.GetAttributes"/>
        public AttributeCollection GetAttributes() {
            return ( TypeDescriptor.GetAttributes( this, true ) );
        }

        /// <see cref="System.ComponentModel.ICustomTypeDescriptor.GetProperties(System.Attribute[])"/>
        public PropertyDescriptorCollection GetProperties(
            Attribute[] attributes ) {
            return ( this.GetProperties() );
        }

        /// <see cref="System.ComponentModel.ICustomTypeDescriptor.GetProperties()"/>
        public PropertyDescriptorCollection GetProperties() {
            return ( DynamicTypeDescriptor.GetProperties( this ) );
        }

        /// <see cref="System.ComponentModel.ICustomTypeDescriptor.GetEditor"/>
        public object GetEditor( Type editorBaseType ) {
            return ( TypeDescriptor.GetEditor( this, editorBaseType, true ) );
        }

        /// <see cref="System.ComponentModel.ICustomTypeDescriptor.GetDefaultProperty"/>
        public PropertyDescriptor GetDefaultProperty() {
            return ( TypeDescriptor.GetDefaultProperty( this, true ) );
        }

        /// <see cref="System.ComponentModel.ICustomTypeDescriptor.GetDefaultEvent"/>
        public EventDescriptor GetDefaultEvent() {
            return ( TypeDescriptor.GetDefaultEvent( this, true ) );
        }

        /// <see cref="System.ComponentModel.ICustomTypeDescriptor.GetClassName"/>
        public string GetClassName() {
            return ( TypeDescriptor.GetClassName( this, true ) );
        }
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        private string name;
        #endregion
    }
    #endregion
}
