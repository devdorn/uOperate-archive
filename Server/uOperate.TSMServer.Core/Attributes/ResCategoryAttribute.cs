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

    #region Class ResCategoryAttribute
    // -------------------------------------------------------------------------
    /// <summary>
    /// Klasse, die von CategoryAttribute abgeleitet ist und die Beschreibung 
    /// einer Kategorie aus den String-Resourcen ermittelt.
    /// </summary>
    /// <see cref="System.ComponentModel.CategoryAttribute"/>
    // -------------------------------------------------------------------------
    [AttributeUsage( AttributeTargets.All )]
    internal sealed class ResCategoryAttribute: CategoryAttribute {

        #region Constructors
        /// <summary>
        /// Standardkonstruktor.
        /// </summary>
        /// <see cref="System.ComponentModel.CategoryAttribute"/>
        public ResCategoryAttribute( string category )
            : base( category ) {
        }
        #endregion


        #region Methods
        /// <see cref="System.ComponentModel.CategoryAttribute.GetLocalizedString"/>
        protected override string GetLocalizedString( string value ) {
            return ( Properties.Resources.ResourceManager.GetString( value ) );
        }
        #endregion
    }
    #endregion
}
