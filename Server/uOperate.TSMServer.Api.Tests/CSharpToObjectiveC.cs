using Microsoft.VisualStudio.TestTools.UnitTesting;
using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Tests {
    [TestClass]
    public class CSharpToObjectiveC {

        [TestMethod]
        public void GenerateProperties() {
            Type[] typelist = GetTypesInNamespace(Assembly.GetExecutingAssembly(), "uOperate.TSMServer.Api.Models");
            for (int i = 0; i < typelist.Length; i++) {
                Debug.WriteLine(typelist[i].Name);
            }

            var res = GetObjCPropertiesFormType(typeof(ConnectedServer));
           // Debug.WriteLine(res);
        }

        private Type[] GetTypesInNamespace(Assembly assembly, string nameSpace) {
            return assembly.GetTypes().Where(t => String.Equals(t.Namespace, nameSpace, StringComparison.Ordinal)).ToArray();
        }

        private string GetObjCPropertiesFormType(Type type) {
            var result = new StringBuilder();
            PropertyInfo[] propertyInfos;
            propertyInfos = type.GetProperties();
            // sort properties by name
            Array.Sort(propertyInfos,
                    delegate(PropertyInfo propertyInfo1, PropertyInfo propertyInfo2) { 
                        return propertyInfo1.Name.CompareTo(propertyInfo2.Name); 
                    });

            // write property names
            foreach (PropertyInfo propertyInfo in propertyInfos) {
                result.AppendFormat("{0}\n", GetObjCPropertieDeklaration(propertyInfo));

            }
            return result.ToString();
        }

        private string GetObjCPropertieDeklaration(PropertyInfo info) {
            var propertyTemplate = "@property (nonatomic{0}) {1} {2}";
            var pointerHandling = "";
            var objCTyp = CSharpToObjCType(info.PropertyType);

            var propertyName = ConvertToFirstCharLower(info.Name);

            if (info.PropertyType.IsPrimitive) {
                pointerHandling = "";
            } else {
                objCTyp += " *";

                if (info.PropertyType == typeof(String)) {
                    pointerHandling = ", copy";
                } else {
                    pointerHandling = ", strong";
                }
            }

            return string.Format(propertyTemplate, pointerHandling, objCTyp, propertyName);
        }

        private string ConvertToFirstCharLower(string p) {
            var first = p[0];
            return first.ToString().ToLower() + p.Substring(1);
        }

        private string CSharpToObjCType(Type type) {
            if (type == typeof(int)
                || type == typeof(byte)) {
                return "NSInteger";
            }
            if (type == typeof(DateTime)) {
                return "NSDate";
            }

            return "NSString";
        }

        enum Case {
            PascalCase,
            CamelCase
        }
        private string ConvertCaseString(string phrase, Case cases) {
            string[] splittedPhrase = phrase.Split(' ', '-', '.');
            var sb = new StringBuilder();

            if (cases == Case.CamelCase) {
                sb.Append(splittedPhrase[0].ToLower());
                splittedPhrase[0] = string.Empty;
            } else if (cases == Case.PascalCase)
                sb = new StringBuilder();

            foreach (String s in splittedPhrase) {
                char[] splittedPhraseChars = s.ToCharArray();
                if (splittedPhraseChars.Length > 0) {
                    splittedPhraseChars[0] = ((new String(splittedPhraseChars[0], 1)).ToUpper().ToCharArray())[0];
                }
                sb.Append(new String(splittedPhraseChars));
            }
            return sb.ToString();
        }
    }
}
