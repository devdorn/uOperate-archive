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
using System.Runtime.InteropServices;

namespace uOperate.TSMServer.Core.Helpers {

    #region Class DPAPIWrapper
    // -------------------------------------------------------------------------
    /// <summary>
    /// Wrapperklasse für das Ver- und Entschlüsseln von Daten mit Hilfe des
    /// DPAPIs (CryptoAPI).
    /// </summary>
    // -------------------------------------------------------------------------
    internal sealed class DPAPIWrapper {

        #region Public enums
        /// <summary>
        /// Speicherort der verwendeten kryptographischen Schlüssel.
        /// </summary>
        public enum Store {
            /// <summary>
            /// Maschinenbezogen.
            /// </summary>
            USE_MACHINE_STORE = 1,
            /// <summary>
            /// Benutzerbezogen. 
            /// </summary>
            USE_USER_STORE
        }
        #endregion


        #region Constructors
        /// <summary>
        /// 
        /// </summary>
        public DPAPIWrapper() {
            this.store = Store.USE_MACHINE_STORE;
        }

        /// <summary>
        /// 
        /// </summary>
        /// <param name="keyStore"></param>
        public DPAPIWrapper( Store keyStore ) {
            this.store = keyStore;
        }
        #endregion


        #region Methods
        /// <summary>
        /// Verschlüsselung von Daten. 
        /// </summary>
        /// <param name="plainText"></param>
        /// <param name="optionalEntropy"></param>
        /// <returns></returns>
        /// <remarks>
        /// ms-help://MS.MSDNQTR.v90.en/seccrypto/security/cryptprotectdata.htm
        /// </remarks>
        public byte[] Encrypt( byte[] plainText, byte[] optionalEntropy ) {
            bool retVal = false;
            DATA_BLOB plainTextBlob = new DATA_BLOB();
            DATA_BLOB cipherTextBlob = new DATA_BLOB();
            DATA_BLOB entropyBlob = new DATA_BLOB();
            CRYPTPROTECT_PROMPTSTRUCT prompt = new CRYPTPROTECT_PROMPTSTRUCT();
            InitPromptstruct( ref prompt );
            int dwFlags = 0;

            try {
                try {
                    int bytesSize = plainText.Length;
                    plainTextBlob.pbData = Marshal.AllocHGlobal( bytesSize );
                    if ( IntPtr.Zero == plainTextBlob.pbData ) {
                        throw new System.Exception(
                            "Unable to allocate plaintext buffer." );
                    }
                    plainTextBlob.cbData = bytesSize;
                    Marshal.Copy( plainText, 0, plainTextBlob.pbData,
                        bytesSize );
                } catch ( System.Exception e ) {
                    throw new System.Exception( "Exception marshalling data. " +
                        e.Message, e );
                }

                if ( Store.USE_MACHINE_STORE == store ) {
                    dwFlags = CRYPTPROTECT_LOCAL_MACHINE |
                        CRYPTPROTECT_UI_FORBIDDEN;
                    if ( null == optionalEntropy ) {
                        optionalEntropy = new byte[0];
                    }
                    try {
                        int bytesSize = optionalEntropy.Length;
                        entropyBlob.pbData = Marshal.AllocHGlobal(
                            optionalEntropy.Length );
                        if ( IntPtr.Zero == entropyBlob.pbData ) {
                            throw new System.Exception(
                                "Unable to allocate entropy data buffer." );
                        }
                        Marshal.Copy( optionalEntropy, 0, entropyBlob.pbData,
                            bytesSize );
                        entropyBlob.cbData = bytesSize;
                    } catch ( System.Exception e ) {
                        throw new System.Exception(
                            "Exception entropy marshalling data. " + 
                            e.Message, e );
                    }
                } else {
                    dwFlags = CRYPTPROTECT_UI_FORBIDDEN;
                }

                retVal = CryptProtectData( ref plainTextBlob, "", 
                    ref entropyBlob, IntPtr.Zero, ref prompt, dwFlags, 
                    ref cipherTextBlob );
                if ( false == retVal ) {
                    throw new System.Exception( "Encryption failed. " +
                        GetErrorMessage( Marshal.GetLastWin32Error() ) );
                }

                if ( IntPtr.Zero != plainTextBlob.pbData ) {
                    Marshal.FreeHGlobal( plainTextBlob.pbData );
                }
                if ( IntPtr.Zero != entropyBlob.pbData ) {
                    Marshal.FreeHGlobal( entropyBlob.pbData );
                }
            } catch ( System.Exception e ) {
                throw new System.Exception( "Exception encrypting. " + 
                    e.Message, e );
            }

            byte[] cipherText = new byte[cipherTextBlob.cbData];
            Marshal.Copy( cipherTextBlob.pbData, cipherText, 0,
                cipherTextBlob.cbData );
            Marshal.FreeHGlobal( cipherTextBlob.pbData );
            return ( cipherText );
        }

        /// <summary>
        /// Entschlüsselung von Daten.
        /// </summary>
        /// <param name="cipherText"></param>
        /// <param name="optionalEntropy"></param>
        /// <returns></returns>
        /// <remarks>
        /// ms-help://MS.MSDNQTR.v90.en/seccrypto/security/cryptunprotectdata.htm
        /// </remarks>
        public byte[] Decrypt( byte[] cipherText, byte[] optionalEntropy ) {
            bool retVal = false;
            DATA_BLOB plainTextBlob = new DATA_BLOB();
            DATA_BLOB cipherBlob = new DATA_BLOB();
            CRYPTPROTECT_PROMPTSTRUCT prompt = new CRYPTPROTECT_PROMPTSTRUCT();
            InitPromptstruct( ref prompt );

            try {
                try {
                    int cipherTextSize = cipherText.Length;
                    cipherBlob.pbData = Marshal.AllocHGlobal( cipherTextSize );
                    if ( IntPtr.Zero == cipherBlob.pbData ) {
                        throw new System.Exception(
                            "Unable to allocate cipherText buffer." );
                    }
                    cipherBlob.cbData = cipherTextSize;
                    Marshal.Copy( cipherText, 0, cipherBlob.pbData,
                        cipherBlob.cbData );
                } catch ( System.Exception e ) {
                    throw new System.Exception( "Exception marshalling data. " +
                        e.Message, e );
                }

                DATA_BLOB entropyBlob = new DATA_BLOB();
                int dwFlags;
                if ( Store.USE_MACHINE_STORE == store ) {
                    dwFlags = CRYPTPROTECT_LOCAL_MACHINE |
                        CRYPTPROTECT_UI_FORBIDDEN;
                    if ( null == optionalEntropy ) {
                        optionalEntropy = new byte[0];
                    }
                    try {
                        int bytesSize = optionalEntropy.Length;
                        entropyBlob.pbData = Marshal.AllocHGlobal( bytesSize );
                        if ( IntPtr.Zero == entropyBlob.pbData ) {
                            throw new System.Exception(
                                "Unable to allocate entropy buffer." );
                        }
                        entropyBlob.cbData = bytesSize;
                        Marshal.Copy( optionalEntropy, 0, entropyBlob.pbData,
                            bytesSize );
                    } catch ( System.Exception e ) {
                        throw new System.Exception(
                            "Exception entropy marshalling data. " +
                            e.Message, e );
                    }
                } else {
                    dwFlags = CRYPTPROTECT_UI_FORBIDDEN;
                }
                retVal = CryptUnprotectData( ref cipherBlob, null,
                    ref entropyBlob, IntPtr.Zero, ref prompt, dwFlags,
                    ref plainTextBlob );
                if ( false == retVal ) {
                    throw new System.Exception( "Decryption failed. " +
                        GetErrorMessage( Marshal.GetLastWin32Error() ) );
                }

                if ( IntPtr.Zero != cipherBlob.pbData ) {
                    Marshal.FreeHGlobal( cipherBlob.pbData );
                }
                if ( IntPtr.Zero != entropyBlob.pbData ) {
                    Marshal.FreeHGlobal( entropyBlob.pbData );
                }
            } catch ( System.Exception e ) {
                throw new System.Exception( "Exception decrypting. " +
                    e.Message, e );
            }

            byte[] plainText = new byte[plainTextBlob.cbData];
            Marshal.Copy( plainTextBlob.pbData, plainText, 0,
                plainTextBlob.cbData );
            Marshal.FreeHGlobal( plainTextBlob.pbData );
            return ( plainText );
        }
        #endregion


        #region Internal members (methods, properties, events, constructors, fields)
        // DPAPI- und WIN32-API
        //  Namenskonventionen werden beibehalten
        [StructLayout( LayoutKind.Sequential, CharSet = CharSet.Unicode )]
        internal struct DATA_BLOB {
            public int cbData;
            public IntPtr pbData;
        }

        [StructLayout( LayoutKind.Sequential, CharSet = CharSet.Unicode )]
        internal struct CRYPTPROTECT_PROMPTSTRUCT {
            public int cbSize;
            public int dwPromptFlags;
            public IntPtr hwndApp;
            public string szPrompt;
        }
        #endregion


        #region Private members (methods, properties, events, constructors, fields)
        // Konstanten aus Crypto API and WIN32 API
        private const int CRYPTPROTECT_UI_FORBIDDEN = 0x1;
        private const int CRYPTPROTECT_LOCAL_MACHINE = 0x4;
        private const int FORMAT_MESSAGE_ALLOCATE_BUFFER = 0x00000100;
        private const int FORMAT_MESSAGE_IGNORE_INSERTS = 0x00000200;
        private const int FORMAT_MESSAGE_FROM_SYSTEM = 0x00001000;

        // DPAPI- und WIN32-API
        //  Namenskonventionen werden beibehalten
        [DllImport( "crypt32.dll", SetLastError = true, 
            CharSet = CharSet.Auto )]
        private static extern bool CryptProtectData( ref DATA_BLOB pDataIn,
            string szDataDescr, ref DATA_BLOB pOptionalEntropy, 
            IntPtr pvReserved, ref CRYPTPROTECT_PROMPTSTRUCT pPromptStruct, 
            int dwFlags, ref DATA_BLOB pDataOut );

        [DllImport( "crypt32.dll", SetLastError = true, 
            CharSet = CharSet.Auto )]
        private static extern bool CryptUnprotectData( ref DATA_BLOB pDataIn,
            string szDataDescr, ref DATA_BLOB pOptionalEntropy, 
            IntPtr pvReserved, ref CRYPTPROTECT_PROMPTSTRUCT pPromptStruct, 
            int dwFlags, ref DATA_BLOB pDataOut );

        [DllImport( "kernel32.dll", CharSet = CharSet.Auto )]
        private unsafe static extern int FormatMessage( int dwFlags,
            ref IntPtr lpSource, int dwMessageId, int dwLanguageId,
            ref string lpBuffer, int nSize, IntPtr* Arguments );

        static private IntPtr NullPtr = ( (IntPtr)( (int)( 0 ) ) );
        private Store store = Store.USE_MACHINE_STORE;

        private void InitPromptstruct( ref CRYPTPROTECT_PROMPTSTRUCT ps ) {
            // Initialisierung der Struktur CRYPTPROTECT_PROMPTSTRUCT.
            ps.cbSize = Marshal.SizeOf( typeof( CRYPTPROTECT_PROMPTSTRUCT ) );
            ps.dwPromptFlags = 0;
            ps.hwndApp = NullPtr;
            ps.szPrompt = null;
        }

        private unsafe static string GetErrorMessage( int errorCode ) {
            // Puffer für die Meldung
            string lpMsgBuf = string.Empty;
            // Puffergröße
            int messageSize = 256;
            // Flags in Funktionsaufrauf
            int dwFlags = FORMAT_MESSAGE_ALLOCATE_BUFFER |
                FORMAT_MESSAGE_FROM_SYSTEM | FORMAT_MESSAGE_IGNORE_INSERTS;
            // Zeiger in Funktionsaufruf
            IntPtr ptrlpSource = new IntPtr();
            IntPtr prtArguments = new IntPtr();
            if ( FormatMessage( dwFlags, ref ptrlpSource, errorCode, 0,
                ref lpMsgBuf, messageSize, &prtArguments ) == 0 ) {
                // kein Text vorhanden
                return ( string.Empty );
            }
            // Text zurückliefern
            return ( lpMsgBuf );
        }
        #endregion
    }
    #endregion
}
