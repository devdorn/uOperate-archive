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
using System.Reflection;
using System.Globalization;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Text;
using System.Windows.Forms;
using System.Windows.Forms.Design;
using System.Windows.Forms.PropertyGridInternal;

namespace uOperate.TSMServer.Core.UI {

    #region Class PropertyGridServiceProvider
    // -------------------------------------------------------------------------
    /// <summary>
    /// Implementierung der Schnittstelle IServiceProvider. Die Implementierung 
    /// erweitert den allgemeinen Fehlerdialog in der PropertyGrid-Komponente 
    /// um die Möglichkeit der Verwendung einer benutzerdefinierten 
    /// Fehlerbehandlungsroutine.
    /// </summary>
    // -------------------------------------------------------------------------
    public class PropertyGridServiceProvider: IServiceProvider {

        #region Constructors
        /// <summary>
        /// Inizialisierung der Instanz.
        /// </summary>
        /// <param name="grid">
        /// Instanz der PropertyGrid-Komponente
        /// </param>
        /// <param name="onError">
        /// Ereignisbehandlungsroutine OnError
        /// </param>
        public PropertyGridServiceProvider( PropertyGrid grid,
            OnErrorEventHandler onError ) {
            this.service = new PropertyGridUIService( grid );
            if ( onError != null ) {
                this.service.OnError += new OnErrorEventHandler( onError );
            }
        }
        #endregion


        #region Methods
        /// <summary>
        /// Initialisierung eines benutzerdefinierten Serviceproviders des 
        /// PropertyGrid-Controls.
        /// </summary>
        /// <param name="grid">
        /// Instanz der PropertyGrid-Komponente.
        /// </param>
        /// <param name="onError">
        /// Ereignisbehandlungsroutine OnError.
        /// </param>
        public static void Initialize( PropertyGrid grid,
            OnErrorEventHandler onError ) {
            if ( grid == null ) {
                return;
            }
            try {
                foreach ( Control c in grid.Controls ) {
                    if ( c.GetType().FullName ==
                        "System.Windows.Forms.PropertyGridInternal.PropertyGridView" ) {
                        // Serviceprovider setzen
                        FieldInfo fi = c.GetType().GetField( "serviceProvider",
                            BindingFlags.Instance | BindingFlags.NonPublic );
                        fi.SetValue( c, new PropertyGridServiceProvider(
                            grid, onError ) );
                        break;
                    }
                }
            } catch {
                // keine Fehlerbehandlung
            }
        }

        /// <summary>
        /// Initialisierung eines benutzerdefinierten Serviceproviders des 
        /// PropertyGrid-Controls.
        /// </summary>
        /// <param name="grid">
        /// Instanz der PropertyGrid-Komponente.
        /// </param>
        public static void Initialize( PropertyGrid grid ) {
            Initialize( grid, null );
        }

        /// <summary>
        /// Liefert die Instanz eines Serviceproviders.
        /// </summary>
        /// <param name="serviceType">
        /// Typ des Serviceproviders.
        /// </param>
        /// <returns>
        /// Instanz des Servicesproviders oder null.
        /// </returns>
        public object GetService( Type serviceType ) {
            if ( serviceType == typeof( IUIService ) ) {
                return ( this.service );
            }
            return ( null );
        }

        /// <summary>
        /// Setzt die Anzahl der Zeilen für Hilfstext im PropertyGrid setzen.
        /// </summary>
        /// <param name="grid">
        /// Instanz der PropertyGrid-Komponente.
        /// </param>
        /// <param name="nNumLines">
        /// Anzahl Zeilen.
        /// </param>
        /// <remarks>
        /// Die Methode verwendet mit Hilfe von Reflection Internas der 
        /// PropertyGrid-Komponente und verletzt dabei die Regel der 
        /// Datenkapselung der objektorientierten Programmierung. Ob die 
        /// Methode auch zukünftig noch funktionieren wird ist nicht 
        /// gewährleistet.
        /// </remarks>
        public static void ResizeDescriptionArea( ref PropertyGrid grid, 
            int nNumLines ) {
            try {
                // alle Controls der Komponente ermitteln
                PropertyInfo pi = grid.GetType().GetProperty( "Controls" );
                Control.ControlCollection cc =
                    (Control.ControlCollection)pi.GetValue( grid, null );
                foreach ( Control c in cc ) {
                    Type ct = c.GetType();
                    // das gesuchte Control der PropertyGrid-Komponente ist 
                    // DocComment
                    if ( ct.Name == "DocComment" ) {
                        // die gesuchte Eigenschaft ist Lines
                        pi = ct.GetProperty( "Lines" );
                        pi.SetValue( c, nNumLines, null );
                        // das private Feld userSized der PropertyGrid-Komponente 
                        // muss auf true gesetzt werden
                        FieldInfo fi = ct.BaseType.GetField( "userSized",
                            BindingFlags.Instance | BindingFlags.NonPublic );
                        fi.SetValue( c, true );
                    }
                }
            } catch {
                // keine Fehlerbehandlung
            }
        }
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        private PropertyGridUIService service = null;
        #endregion
    }
    #endregion
}
