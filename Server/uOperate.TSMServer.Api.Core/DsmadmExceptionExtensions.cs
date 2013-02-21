// =============================================================================================
//    uOperate Core Library
//    © Copyright 2013. UrwTec IT-Beratung und IT-Dienstleistungen GmbH.
//    All rights reserved.
//
//    This code and information is provided "as is" without warranty of any kind, either 
//    expressed or implied, including but not limited to the implied warranties of 
//    merchantability and or fitness for a particular purpose.
// =============================================================================================
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using uOperate.TSMServer.Api.Core.Dsm;

namespace uOperate.TSMServer.Api.Core {
    // -------------------------------------------------------------------------
    /// <summary>
    /// Erweiterung der DsmadmException Klasse um neue Funktionalität.
    /// </summary>
    // -------------------------------------------------------------------------
    public static class DsmadmExceptionExtensions {
        /// <summary>
        /// Formatierte Rückgabe der Exception mit den für einen Administrator wichtigen Inhalten.
        /// </summary>
        public static string FormatedString(this DsmadmException exception) {
            var result = new StringBuilder();
            //result.AppendFormat("Error on server:{0}\n{1}\n", exception.MachineName, exception.Message);
            result.AppendFormat("Error on server: {0}\n", exception.MachineName);
            //result.Append("Additional Information:\n");
            foreach (var key in exception.AdditionalInformation.AllKeys) {
                //result.AppendFormat("{0}= ", key);
                var values = exception.AdditionalInformation.GetValues(key);
                foreach (var value in values) {
                    result.AppendFormat("{0} ", value);
                }
                result.Append("\n");
            } 
            return result.ToString();
        }
    }
}