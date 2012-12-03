using System;
using System.IO;
using System.Text;
using System.Xml;
using System.Xml.Serialization;
using Newtonsoft.Json;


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

        public static string ObjectToJsonString<T>(T theObject) {
            var result = string.Empty;
            if (theObject != null) {
                var settings = new JsonSerializerSettings();
                settings.Converters.Add(new Newtonsoft.Json.Converters.StringEnumConverter { CamelCaseText = true });
                settings.ContractResolver = new Newtonsoft.Json.Serialization.CamelCasePropertyNamesContractResolver();
                result = JsonConvert.SerializeObject(theObject, settings);
            }
            return result;
        }

        public static T JSonToObject<T>(string jsonString) {
            if (string.IsNullOrWhiteSpace(jsonString)) return default(T);
            var result = JsonConvert.DeserializeObject<T>(jsonString);
            return result;
        }
    }
}
