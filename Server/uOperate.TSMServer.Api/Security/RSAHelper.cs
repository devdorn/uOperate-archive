using System;
using System.Linq;
using System.Security.Cryptography;
using System.Text;

namespace uOperate.TSMServer.Api.Security {
    public class RSAHelper {

        private static string _privateKey = "<RSAKeyValue><Modulus>vU7KRBwmCe3un0xLzyuCenG6YjnK6V1rkxRRCxuvlIo4Vg/gw2OAsIjW0E+gIQ6LMcC6xcaSapThQ8goDr4FUO4nc68b7EmZFJqc4GppFKx523qYzo08f+seCDyBtJD3tNfsuzsrOSX39UWKeIDgN+3YjBkJ6kS/8+DeNFDSLcs=</Modulus><Exponent>AQAB</Exponent><P>8RS+/XZsFb08OJO4FrcvEHKI/bpCBGnw3w43R+Ch1stTxHQrctopM2H7JBMN81vDcEgqs/ii+E7rG87yrrzHiw==</P><Q>yQXXddB8FGolrvi3v7UW6ANqpHse04UlzH0yuMopy2GTWhWsGNrvbWr6l3L8I1V/vrnJptKDGMOpDd2JMSb6wQ==</Q><DP>MtV4DEP7OH5Fg3yKdae8sdAk2LN8lieslawOtgZEueD30dXZD4e25lHDvfCSoXz48eUVtAs6efdSFfQGMhg2Tw==</DP><DQ>F8DY9NLt1nu0eDhrffun+UJuF4F04wmYrdEdbTh2N9IP11U4QLeeEw/RDJRJtuMjdSX+7fdyBjsYfsruqyAwAQ==</DQ><InverseQ>beZMd5xuitjRHFlDzs7t9/WPGtqsom1kMUKwY8tyJ3YCjro3xvDMVqvX11BRRVFnAboeyuIfvf0n1vAQpj/rtA==</InverseQ><D>FejljgZ3/JQ2Fue8qmiNvGAnQzEPI/008xvZ2WBF7PomVQeXauW8QjJEMm3UyZ6mS4bT1woJbh53B+JFiJdDhAwxJPXEzKpa/WSuFWl7S+0XuqCXuV3PbMv3yyp/0Au7Gx5GrLVlBZSECnlN0/2kG51utrdFCm40taw9K+yeG4E=</D></RSAKeyValue>";
        private static string _publicKey = "<RSAKeyValue><Modulus>vU7KRBwmCe3un0xLzyuCenG6YjnK6V1rkxRRCxuvlIo4Vg/gw2OAsIjW0E+gIQ6LMcC6xcaSapThQ8goDr4FUO4nc68b7EmZFJqc4GppFKx523qYzo08f+seCDyBtJD3tNfsuzsrOSX39UWKeIDgN+3YjBkJ6kS/8+DeNFDSLcs=</Modulus><Exponent>AQAB</Exponent></RSAKeyValue>";
        private static UnicodeEncoding _encoder = new UnicodeEncoding();


        public static string Decrypt(string data) {
            var rsa = new RSACryptoServiceProvider();
            var dataArray = data.Split(new char[] { ',' });
            var dataByte = new byte[dataArray.Length];
            for (var i = 0; i < dataArray.Length; i++) {
                dataByte[i] = Convert.ToByte(dataArray[i]);
            }

            rsa.FromXmlString(_privateKey);
            var decryptedByte = rsa.Decrypt(dataByte, false);
            return _encoder.GetString(decryptedByte);
        }

        public static string Encrypt(string data) {
            var rsa = new RSACryptoServiceProvider();
            rsa.FromXmlString(_publicKey);
            var dataToEncrypt = _encoder.GetBytes(data);
            var encryptedByteArray = rsa.Encrypt(dataToEncrypt, false).ToArray();
            var length = encryptedByteArray.Count();
            var item = 0;
            var sb = new StringBuilder();
            foreach (var x in encryptedByteArray) {
                item++;
                sb.Append(x);

                if (item < length)
                    sb.Append(",");
            }
            return sb.ToString();
        }

        public static string GenerateKeys()
        {
            //Generate a public/private key pair.
            var RSA = new RSACryptoServiceProvider();
            //Save the public key information to an RSAParameters structure.
            //RSAParameters RSAKeyInfo = RSA.ExportParameters(true);
            return RSA.ToXmlString(true);
        }
    }
}