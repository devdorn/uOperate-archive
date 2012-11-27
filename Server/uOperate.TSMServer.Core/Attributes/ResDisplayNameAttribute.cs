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

    #region Class ResDisplayNameAttribute
    // -------------------------------------------------------------------------
    /// <summary>
    /// Klasse, die von DisplayNameAttribute abgeleitet ist und den Text der 
    /// Eigenschaft DisplayName aus den String-Resourcen ermittelt.
    /// </summary>
    /// <see cref="System.ComponentModel.DisplayNameAttribute"/>
    // -------------------------------------------------------------------------
    [AttributeUsage( AttributeTargets.All )]
    internal sealed class ResDisplayNameAttribute: DisplayNameAttribute {

        #region Constructors
        /// <summary>
        /// Standardkonstruktor.
        /// </summary>
        /// <see cref="System.ComponentModel.DisplayNameAttribute"/>
        public ResDisplayNameAttribute( string displayName )
            : base( displayName ) {
        }
        #endregion


        #region Public and protected properties
        /// <see cref="System.ComponentModel.DisplayNameAttribute.DisplayName"/>
        public override string DisplayName {
            get {
                if ( !this.replaced ) {
                    this.replaced = true;
                    base.DisplayNameValue =
                        Properties.Resources.ResourceManager.GetString(
                        base.DisplayName );
                }
                return ( base.DisplayName );
            }
        }
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        private bool replaced;
        #endregion
    }
    #endregion
}
