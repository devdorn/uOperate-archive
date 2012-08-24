using System.Diagnostics;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using uOperate.TSMServer.Api.Security;

namespace uOperate.TSMServer.Api.Tests {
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
            var token = "123456789012345678901234567890~9223372036854775807";
            var encryptedToken = RSAHelper.Encrypt(token);
            var decryptedToken = RSAHelper.Decrypt(encryptedToken);
            Assert.AreEqual(token, decryptedToken);
        }
    }
}
