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
            Assembly assembly = Assembly.Load("uOperate.TSMServer.Api.Models");
            Type[] typelist = GetTypesInNamespace(assembly, "uOperate.TSMServer.Api.Models");
            var result = new StringBuilder();

            for (int i = 0; i < typelist.Length; i++) {
                var type = typelist[i]; 
                if (type.IsEnum) {
                    continue;
                }

                if (!type.IsSubclassOf(typeof(BaseOperationItem))) {
                    continue;
                }
                result.AppendFormat("\n{0}\n\n", "#import \"OperationItem.h\"");
                result.AppendFormat("@interface {0} : OperationItem\n\n", type.Name);
                result.AppendFormat("{0}\n", GetObjCPropertiesFormType(type));
                result.Append("@end\n");
            }
            Debug.WriteLine(result);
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

            PropertyInfo[] baseClassProperties = typeof(BaseOperationItem).GetProperties();

            // write property names (not from BaseOperationItem!)
            foreach (PropertyInfo propertyInfo in propertyInfos) {
                if (baseClassProperties.FirstOrDefault(bcpi => bcpi.Name == propertyInfo.Name) != null) {
                    continue;
                }
                result.AppendFormat("{0}\n", GetObjCPropertieDeklaration(propertyInfo));
            }
            return result.ToString();
        }

        private string GetObjCPropertieDeklaration(PropertyInfo info) {
            var propertyTemplate = "@property (nonatomic{0}) {1} {2};";
            var pointerHandling = "";
            var objCTyp = CSharpToObjCType(info.PropertyType);

            var propertyName = ConvertToFirstCharLower(info.Name);

            if (info.PropertyType.IsPrimitive ||
                info.PropertyType.IsEnum) {
                pointerHandling = "";
                if (info.PropertyType == typeof(Boolean)) {
                    pointerHandling = ", getter = " + propertyName;
                    propertyName = "TBD " + propertyName;
                }
            } else {
                if (info.PropertyType == typeof(String)) {
                    pointerHandling = ", copy";
                } else {
                    pointerHandling = ", strong";
                }

                propertyName = "*" + propertyName;
            }

            return string.Format(propertyTemplate, pointerHandling, objCTyp, propertyName);
        }

        private string ConvertToFirstCharLower(string p) {
            var first = p[0];
            return first.ToString().ToLower() + p.Substring(1);
        }

        private string CSharpToObjCType(Type type) {
            if (type.IsEnum) {
                return type.Name;
            }

            if (type == typeof(Decimal)) {
                return "NSDecimal";
            }

            if (type == typeof(float)) {
                return "float";
            }

            if (type == typeof(int)) {
                return "NSInteger";
            }

            if (type == typeof(Single)
                || type == typeof(Byte)) {
                return "UInt8";
            }

            if (type == typeof(Boolean)) {
                return "BOOL";
            }

            if (type == typeof(DateTime)) {
                return "NSDate";
            }

            if (type == typeof(string)) {
                return "NSString";
            }

            if (type.IsGenericType 
                && type.GetGenericTypeDefinition() == typeof(List<>)) {
                    return "NSMutableArray";
            }

            return "TBD: " + type.Name;
        }
    }
}
