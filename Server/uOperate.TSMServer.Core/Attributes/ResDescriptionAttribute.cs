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

    #region Class ResDescriptionAttribute
    // -------------------------------------------------------------------------
    /// <summary>
    /// Klasse, die von DescriptionAttribute abgeleitet ist und den Text der 
    /// Eigenschaft Description aus den String-Resourcen ermittelt.
    /// </summary>
    /// <see cref="System.ComponentModel.DescriptionAttribute"/>
    // -------------------------------------------------------------------------
    [AttributeUsage( AttributeTargets.All )]
    internal sealed class ResDescriptionAttribute: DescriptionAttribute {

        #region Constructors
        /// <summary>
        /// Standardkonstruktor.
        /// </summary>
        /// <see cref="System.ComponentModel.DescriptionAttribute"/>
        public ResDescriptionAttribute( string description )
            : base( description ) {
        }
        #endregion


        #region Public and protected properties
        /// <see cref="System.ComponentModel.DescriptionAttribute.Description"/>
        public override string Description {
            get {
                if ( !this.replaced ) {
                    this.replaced = true;
                    base.DescriptionValue =
                        Properties.Resources.ResourceManager.GetString(
                        base.Description );
                }
                return ( base.Description );
            }
        }
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        private bool replaced;
        #endregion
    }
    #endregion
}
