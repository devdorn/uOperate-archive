using System;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using uOperate.TSMServer.Api.Security;

namespace uOperate.TSMServer.Api.Tests {
    [TestClass]
    public class SecurityTests {

        [TestMethod]
        public void GenerateRSAKeys() {
            var xmlKeys = RSAHelper.GenerateKeys();
            Console.WriteLine(xmlKeys);
        }

        [TestMethod]
        public void VerifyToken() {
            var token = "some nice value ne;)";
            var encryptedToken = RSAHelper.Encrypt(token);
            var decryptedToken = RSAHelper.Decrypt(encryptedToken);

            Assert.AreEqual(token, decryptedToken);
        }
    }
}
