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
using System.Collections;
using System.ComponentModel;
using System.Reflection;

namespace uOperate.TSMServer.Core.Attributes {

    #region Class DynamicTypeDescriptor
    // -------------------------------------------------------------------------
    /// <summary>
    /// Die Klasse ist Teil der Implementierung von dynamischen Attributen. Die 
    /// Klasse dient der Ermittlung der Eigenschaftsdeskriptoren eines Objektes. 
    /// </summary>
    // -------------------------------------------------------------------------
    internal class DynamicTypeDescriptor {

        #region Constructors
        /// <summary>
        /// Standardkonstruktor.
        /// </summary>
        public DynamicTypeDescriptor() {
        }
        #endregion


        #region Methods
        /// <summary>
        /// Ermittelt die Deskriptoren der Eigenschaften eines Objektes.
        /// </summary>
        /// <param name="component">
        /// Objekt, dessen Eigenschaftensdeskriptoren ermittelt werden sollen.
        /// </param>
        /// <returns>
        /// Die Eigenschaftsdeskriptoren des Objekts.
        /// </returns>
        public static PropertyDescriptorCollection GetProperties(
            object component ) {
            PropertyInfo[] pis = component.GetType().GetProperties(
                BindingFlags.Public | BindingFlags.Instance );
            ArrayList lst = new ArrayList( pis.Length );

            foreach ( PropertyInfo pi in pis ) {
                ArrayList alst = new ArrayList();
                // Untersuchung der Attribute des Objektes. Für dynamische 
                // Attribute wird anhand der Evaluate-Methode entschieden, ob 
                // das Attribut übernommen wird.
                foreach ( Attribute a in pi.GetCustomAttributes( true ) ) {
                    if ( a is DependsOnAttribute )
                        alst.Add( ( (DependsOnAttribute)a ).Evaluate(
                            component ) );
                    else
                        alst.Add( a );
                }
                lst.Add( new PropertyInfoDescriptor( pi,
                    (Attribute[])alst.ToArray( typeof( Attribute ) ) ) );
            }
            return ( new PropertyDescriptorCollection(
                (PropertyDescriptor[])lst.ToArray(
                    typeof( PropertyDescriptor ) ) ) );
        }
        #endregion
    }
    #endregion
}
