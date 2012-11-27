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

    #region PropertyGridUIService
    // -------------------------------------------------------------------------
    /// <summary>
    /// Implementierung der Schnittstelle IUIService. Die Implementierung 
    /// erweitert den  allgemeinen Fehlerdialog in der PropertyGrid-Komponente 
    /// um die Möglichkeit der Verwendung einer benutzerdefinierten 
    /// Fehlerbehandlungsroutine.
    /// </summary>
    // -------------------------------------------------------------------------
    public class PropertyGridUIService: IUIService {

        #region Constructors
        /// <summary>
        /// Initialisierung der Instanz.
        /// </summary>
        /// <param name="grid">
        /// Instanz der PropertyGrid-Komponente.</param>
        internal PropertyGridUIService( PropertyGrid grid ) {
            this.grid = grid;
            this.styles = new Hashtable();
            this.OnError = null;
        }
        #endregion


        #region Public and protected properties
        /// <see cref="System.Windows.Forms.Design.IUIService.Styles"/> 
        public IDictionary Styles {
            get {
                return ( this.styles );
            }
        }
        #endregion


        #region Methods
        /// <see cref="System.Windows.Forms.Design.IUIService.CanShowComponentEditor"/> 
        public bool CanShowComponentEditor( object component ) {
            return ( false );
        }

        /// <see cref="System.Windows.Forms.Design.IUIService.GetDialogOwnerWindow"/> 
        public IWin32Window GetDialogOwnerWindow() {
            return ( this.grid );
        }

        /// <see cref="System.Windows.Forms.Design.IUIService.SetUIDirty"/> 
        public void SetUIDirty() {
            throw new NotImplementedException();
        }

        /// <see cref="System.Windows.Forms.Design.IUIService.ShowComponentEditor"/> 
        public bool ShowComponentEditor( object component, 
            IWin32Window parent ) {
            throw new NotImplementedException();
        }

        /// <see cref="System.Windows.Forms.Design.IUIService.ShowDialog"/> 
        public DialogResult ShowDialog( Form form ) {
            if ( this.OnError == null ) {
                return ( form.ShowDialog( this.grid ) );
            }
            string newValue = string.Empty;
            string oldValue = string.Empty;
            string errMsg = string.Empty;
            string description = string.Empty;
            // Aktueller Eingabewert aus PropertyGrid ermitteln. Der aktuelle 
            // Eingabewert ist der Wert, der zu dem anzuzeigenden Fehler geführt 
            // hat.
            try {
                PropertyInfo piPgrd = 
                    this.grid.GetType().GetProperty( "Controls" );
                Control.ControlCollection ccPgrd =
                    (Control.ControlCollection)piPgrd.GetValue( this.grid, null );
                foreach ( Control cPgrd in ccPgrd ) {
                    if ( cPgrd.GetType().Name == "PropertyGridView" ) {
                        PropertyInfo piPgrdV =
                            cPgrd.GetType().GetProperty( "Controls" );
                        Control.ControlCollection ccPrgdV =
                            (Control.ControlCollection)piPgrdV.GetValue( cPgrd, null );
                        foreach ( Control cPrgdV in ccPrgdV ) {
                            string s = cPrgdV.GetType().Name;
                            if ( s == "GridViewEdit" ) {
                                newValue = cPrgdV.Text;
                                break;
                            }
                        }
                    }
                }
            } catch {
                newValue = string.Empty;
            }
            // Vorheriger Eingabewert aus PropertyGrid ermitteln. Der vorherige 
            // Wert ist der Wert, der vom Benutzer überschrieben wurde.
            try {
                oldValue = this.grid.SelectedGridItem.Value.ToString();
            } catch {
                oldValue = string.Empty;
            }
            // Fehlermeldung aus Standarddialog ermitteln (falls vorhanden).
            try {
                if ( ( form != null ) && ( form.GetType().FullName ==
                    "System.Windows.Forms.PropertyGridInternal.GridErrorDlg" ) ) {
                    FieldInfo fi = form.GetType().GetField( "details",
                        BindingFlags.NonPublic | BindingFlags.Instance );
                    errMsg = ( fi.GetValue( form ) as TextBox ).Text;
                }
            } catch {
                errMsg = string.Empty;
            }
            // Informationen zu dem aktuellen Eingabefeld ermitteln
            try {
                PropertyDescriptor pd = 
                    this.grid.SelectedGridItem.PropertyDescriptor;
                description = pd.DisplayName;
            } catch {
                description = string.Empty;
            }
            // Event auslösen
            return ( OnError( description, newValue, oldValue, errMsg ) );
        }

        /// <see cref="System.Windows.Forms.Design.IUIService.ShowError(System.Exception,string)"/> 
        public void ShowError( Exception ex, string message ) {
            throw new NotImplementedException();
        }

        /// <see cref="System.Windows.Forms.Design.IUIService.ShowError(System.Exception)"/> 
        public void ShowError( Exception ex ) {
            throw new NotImplementedException();
        }

        /// <see cref="System.Windows.Forms.Design.IUIService.ShowError(string)"/> 
        public void ShowError( string message ) {
            throw new NotImplementedException();
        }

        /// <see cref="System.Windows.Forms.Design.IUIService.ShowMessage(string,string,System.Windows.Forms.MessageBoxButtons)"/> 
        public DialogResult ShowMessage( string message, string caption,
            MessageBoxButtons buttons ) {
            throw new NotImplementedException();
        }

        /// <see cref="System.Windows.Forms.Design.IUIService.ShowMessage(string,string)"/> 
        public void ShowMessage( string message, string caption ) {
            throw new NotImplementedException();
        }

        /// <see cref="System.Windows.Forms.Design.IUIService.ShowMessage(string)"/> 
        public void ShowMessage( string message ) {
            throw new NotImplementedException();
        }

        /// <see cref="System.Windows.Forms.Design.IUIService.ShowToolWindow"/> 
        public bool ShowToolWindow( Guid toolWindow ) {
            throw new NotImplementedException();
        }
        #endregion


        #region Internal members (methods, properties, events, constructors, fields)
        internal event OnErrorEventHandler OnError = null;
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        private PropertyGrid grid = null;
        private IDictionary styles = null;
        #endregion
    }
    #endregion


    #region Delegate OnErrorEventHandler
    /// <summary>
    /// Event-Handler zur Fehlerbehandlung (Benutzereingaben) in PropertyGrid 
    /// Komponenten.
    /// </summary>
    /// <param name="fldDescription">
    /// Beschreibung des Feldes, in dem der Fehler aufgetreten ist.
    /// </param>
    /// <param name="currentValueStr">
    /// Aktueller Wert, der den Fehler ausgelöst hat.
    /// </param>
    /// <param name="oldValueStr">
    /// Vorheriger (gültiger Wert).
    /// </param>
    /// <param name="errMsg">
    /// Fehlermeldung.
    /// </param>
    /// <returns>
    /// DialogResult des Fehlerbhandlungsdialoges, DialogResult.Cancel, wenn
    /// kein Dialog verwendet wird.
    /// </returns>
    public delegate DialogResult OnErrorEventHandler( string fldDescription,
        string currentValueStr, string oldValueStr, string errMsg );
    #endregion
}
