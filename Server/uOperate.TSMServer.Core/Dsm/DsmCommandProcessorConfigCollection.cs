// =============================================================================================
//    TSM Operational Tool 1.9.1
//    © Copyright 2009. UrwTec ITBeratung und IT-Dienstleistungen GmbH.
//    All rights reserved.
//
//    This code and information is provided "as is" without warranty of anykind, either 
//    expressed or implied, including but not limited to the implied warranties of 
//    merchantability and or fitness for a particular purpose.
// ---------------------------------------------------------------------------------------------
// $Archive: /TSM Operational Tools 1.9.1.root/TSM Operational Tools 1.9.1/Core/tsmotcore/Dsm/DsmCommandProcessorConfigCollection.cs $
// $Author: HUrwer $
// $Date: 31.12.09 4:44 $
// $Modtime: 31.12.09 4:42 $
// $Revision: 1 $
// =============================================================================================
using System;
using System.Collections;
using System.Collections.Generic;
using System.Xml;
using System.Xml.Serialization;

namespace UnfinishedProjects.Tsmot.Core.Dsm {

    #region DsmCommandProcessorConfigCollection
    // -------------------------------------------------------------------------
    /// <summary>
    /// Verwaltung der Konfigurationseinstellungen des administrativen Clients 
    /// dsmadmc des Tivoli Storage Managers als Kollektion.
    /// </summary>
    // -------------------------------------------------------------------------
    [XmlRoot("dsmadmcConfiguration", 
        Namespace = "http://tsmot.unfinished-projects.de", IsNullable = false)] 
    public class DsmCommandProcessorConfigCollection {

        #region Fields
        #endregion


        #region Constructors
        /// <summary>
        /// Standardkonstruktor.
        /// </summary>
        public DsmCommandProcessorConfigCollection() {
        }
        #endregion


        #region Public and protected properties
        #endregion


        #region Methods
        #endregion


        #region Events
        #endregion


        #region Explicit interface implementations
        #endregion


        #region Internal members (methods, properties, events, constructors, fields)
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        #endregion


        #region Nested types
        #endregion
    }
    #endregion
}


#region History
// =============================================================================================
// 12/31/2009 3:30:47 AM: Initial version based on CLR 2.0.50727.3603.
//
// $History: DsmCommandProcessorConfigCollection.cs $
// 
// *****************  Version 1  *****************
// User: HUrwer       Date: 31.12.09   Time: 4:44
// Created in $/TSM Operational Tools 1.9.1.root/TSM Operational Tools 1.9.1/Core/tsmotcore/Dsm
// Zwischenstand.
// =============================================================================================
#endregion
