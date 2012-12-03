using System;
using System.Diagnostics;
using System.IO;
using System.Net;
using System.Security.Cryptography;
using System.Security.Cryptography.X509Certificates;
using System.Text;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using UOperate.TSMServer.Api.Security;

namespace UOperate.TSMServer.Api.Tests {
    [TestClass]
    public class SecurityTests {

        [TestMethod]
        public void GenerateRSAKeys() {
            var xmlKeys = RSAHelper.GenerateKeys();
            Debug.WriteLine(xmlKeys);
        }

        [TestMethod]
        public void VerifyAuthenticationToken() {
            // username~(long)ticks max 117 bytes!
            const string token = "123456789012345678901234567890~9223372036854775807";
            var encryptedToken = RSAHelper.Encrypt(token);
            var decryptedToken = RSAHelper.Decrypt(encryptedToken);
            Assert.AreEqual(token, decryptedToken);
        }

        [TestMethod]
        public void VerifyCertificationEncryption()
        {
            // NOTE: You have to run VS with Administrative rights to get to the machine CertStore!
            // And of course you need the certificates!
            // Be awar of byte lenght, max
            const string text = "Hellöli ßäö^! 123456789012345678901234567890~9223372036854775807 123456789012345678901234567890~92233720368547758071111111";
            var encrypted = GetEncryptedText(text, "devdorn", new X509Store(StoreName.My, StoreLocation.LocalMachine)); //devdorn
            var decrypted = GetDecryptedText(encrypted, "devdorn", new X509Store(StoreName.My, StoreLocation.LocalMachine)); //Bernhard Dorn
            Assert.AreEqual(text, decrypted);
        }

        [TestMethod]
        public void VeryfyClientCetificate ()
        {
            const string baseAddress = "https://devdorn/";
            var client = WebRequest.Create(baseAddress + "api/servers") as HttpWebRequest;

            var path = Path.GetDirectoryName(System.Reflection.Assembly.GetExecutingAssembly().Location);
            var theDirectory = Path.GetDirectoryName(path) + "\\..";
            var certPath = Path.Combine(theDirectory, "client.p12");

            var cert = new X509Certificate2(File.ReadAllBytes(certPath), "Abcd1234");
            string response = null;

            if (client != null)
            {
                client.ClientCertificates.Add(cert);
                response = new StreamReader(client.GetResponse().GetResponseStream()).ReadToEnd();
            }

            Assert.IsNotNull(response);
        }

        #region Helper
        private static string GetEncryptedText(string plainStringToEncrypt, string certificateName, X509Store store) {
            X509Certificate2 x509_2 = null;
            store.Open(OpenFlags.ReadOnly);
            if (certificateName.Length > 0) {
                foreach (var cert in store.Certificates) {
                    if (cert.SubjectName.Name != null && cert.SubjectName.Name.Contains(certificateName)) {
                        x509_2 = cert;
                        break;
                    }
                }

                if (x509_2 == null)
                    throw new Exception("No Certificate could be found with name " + certificateName);
            } else {
                x509_2 = store.Certificates[0];
            }

            string plainString = plainStringToEncrypt.Trim();
            var cipherbytes = new UnicodeEncoding().GetBytes(plainString);
            var rsa = (RSACryptoServiceProvider)x509_2.PublicKey.Key;
            var cipher = rsa.Encrypt(cipherbytes, false);
            return Convert.ToBase64String(cipher);
        }

        private static string GetDecryptedText(string encryptedStringToDecrypt, string certificateName, X509Store store) {
            X509Certificate2 x509_2 = null;
            store.Open(OpenFlags.ReadOnly);
            if (certificateName.Length > 0) {
                foreach (var cert in store.Certificates) {
                    if (cert.SubjectName.Name != null && cert.SubjectName.Name.Contains(certificateName)) {
                        x509_2 = cert;
                        break;
                    }
                }
                if (x509_2 == null)
                    throw new Exception("No Certificate could be found with name " + certificateName);
            } else {
                x509_2 = store.Certificates[0];
            }

            var cipherbytes = Convert.FromBase64String(encryptedStringToDecrypt);
            if (!x509_2.HasPrivateKey)
            {
                throw new Exception("Certificate has no private key.");
            }
            var rsa = (RSACryptoServiceProvider) x509_2.PrivateKey;
            var plainbytes = rsa.Decrypt(cipherbytes, false);
            return new UnicodeEncoding().GetString(plainbytes);
        }
        #endregion
    }
}
