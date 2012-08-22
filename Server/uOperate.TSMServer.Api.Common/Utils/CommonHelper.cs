using System;
using System.IO;
using System.Text;
using System.Xml;
using System.Xml.Serialization;

namespace uOperate.TSMServer.Api.Common.Utils {
    public class CommonHelper {

        public static string ObjectToXml<T>(T theObject) where T : class {
            var result = string.Empty;
            if (theObject != null) {
                var ser = new XmlSerializer(theObject.GetType());
                var sb = new StringBuilder();
                // avoid Namespaces to save space ;)
                var ns = new XmlSerializerNamespaces();
                ns.Add("", "");

                var settings = new XmlWriterSettings { Indent = false, OmitXmlDeclaration = true };
                var writer = XmlWriter.Create(sb, settings);
                ser.Serialize(writer, theObject, ns);
                result = sb.ToString();
            }
            return result;
        }

        public static T XmlToObject<T>(string xmlString, Type theType) {
            if (string.IsNullOrWhiteSpace(xmlString)) return default(T);

            var oXmlSerializer = new XmlSerializer(theType);
            var result = oXmlSerializer.Deserialize(new StringReader(xmlString));
            return (T)result;
        }
    }
}
