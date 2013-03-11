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
                result.AppendFormat("\n{0}\n\n", "#import \"BaseOperationItem.h\"");
                result.AppendFormat("@interface {0} : BaseOperationItem\n\n", type.Name);
                result.AppendFormat("{0}\n", GetObjCPropertiesFormType(type));
                result.Append("@end\n");
            }
            Debug.WriteLine(result);
        }

        [TestMethod]
        public void GenerateOperationTypeEnum() {
            Assembly assembly = Assembly.Load("uOperate.TSMServer.Api.Models");
            Type[] typelist = GetTypesInNamespace(assembly, "uOperate.TSMServer.Api.Models");
            var result = new StringBuilder();

            result.Append("\n****** C# ********\n");
            result.Append("public enum OperationItemType {\n");
            result.Append("\tNotSet = -1,\n");
            result.Append("\tUnknown,\n");
            for (int i = 0; i < typelist.Length; i++) {
                var type = typelist[i];
                if (type.IsEnum) {
                    continue;
                }

                if (!type.IsSubclassOf(typeof(BaseOperationItem))) {
                    continue;
                }
                result.AppendFormat("\t{0},\n", type.Name);
            }
            result.Append("}\n");

            result.Append("\n****** ObjC ********\n");
            result.Append("typedef enum OperationItemType {\n");
            result.Append("\tOperationItemTypeUnknown,\n");
            for (int i = 0; i < typelist.Length; i++) {
                var type = typelist[i];
                if (type.IsEnum) {
                    continue;
                }

                if (!type.IsSubclassOf(typeof(BaseOperationItem))) {
                    continue;
                }
                result.AppendFormat("\tOperationItemType{0},\n", type.Name);
            }
            result.Append("} OperationItemType;\n");

            Debug.WriteLine(result);
        }

        [TestMethod]
        public void GenerateMappings() {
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
                result.AppendFormat("#import \"{0}.h\"\n", type.Name);
            }

            result.Append("\n\n");

            for (int i = 0; i < typelist.Length; i++) {
                var type = typelist[i];
                if (type.IsEnum) {
                    continue;
                }

                if (!type.IsSubclassOf(typeof(BaseOperationItem))) {
                    continue;
                }
                var mappingName = string.Format("{0}Mappings", type.Name);
                result.AppendFormat("\n#pragma mark - {0}\n\n", mappingName);
                result.AppendFormat("@implementation {0}\n\n", mappingName);
                result.Append("+ (RKObjectMapping *)RKObjectMapping {\n");
                result.AppendFormat("\tRKObjectMapping *mapping = [RKObjectMapping mappingForClass:[{0} class]];\n", type.Name);

                result.AppendFormat("\t{0}\n", GetRestKitMappingFormType(type));

                result.Append("\treturn mapping;\n");
                result.Append("}\n");
                result.Append("@end\n");
            }

            result.Append("\n\n\n");

            for (int i = 0; i < typelist.Length; i++) {
                var type = typelist[i];
                if (type.IsEnum) {
                    continue;
                }

                if (!type.IsSubclassOf(typeof(BaseOperationItem))) {
                    continue;
                }
                var mappingName = string.Format("{0}Mappings", type.Name);
                result.AppendFormat("@interface {0} : ObjectMappings @end\n\n", mappingName);
            }

            result.Append("\n\n\n");

            for (int i = 0; i < typelist.Length; i++) {
                var type = typelist[i];
                if (type.IsEnum) {
                    continue;
                }

                if (!type.IsSubclassOf(typeof(BaseOperationItem))) {
                    continue;
                }
                var mappingName = string.Format("{0}Mappings", type.Name);
                //[objectManager.mappingProvider setMapping:DriveMappings.RKObjectMapping forKeyPath:@"data.drives"];
                result.AppendFormat("[objectManager.mappingProvider setMapping:{0}.RKObjectMapping forKeyPath:@\"data.{1}s\"];\n", mappingName, ConvertToFirstCharLower(type.Name));
            }


            Debug.WriteLine(result);
        }

        private string GetRestKitMappingFormType(Type type) {
            ////[mapping mapAttributes:@"itemId", @"serverName", @"hostName", @"roles", @"status", @"version", nil];
            var result = new StringBuilder();
            PropertyInfo[] propertyInfos;
            propertyInfos = type.GetProperties();
            // sort properties by name
            Array.Sort(propertyInfos,
                    delegate(PropertyInfo propertyInfo1, PropertyInfo propertyInfo2) {
                        return propertyInfo1.Name.CompareTo(propertyInfo2.Name);
                    });

            result.Append("[mapping mapAttributes:");
            foreach (PropertyInfo propertyInfo in propertyInfos) {
                result.AppendFormat("@\"{0}\", ", ConvertToFirstCharLower(propertyInfo.Name));
            }

            result.Append("nil];");
            return result.ToString();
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
                result.AppendFormat("{0}\n", GetObjCPropertyDeklaration(propertyInfo));
            }
            return result.ToString();
        }

        private string GetObjCPropertyDeklaration(PropertyInfo info) {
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
                return "NSDecimalNumber";
            }

            if (type == typeof(float)) {
                return "float";
            }

            if (type == typeof(int)) {
                return "NSInteger";
            }

            if (type == typeof(Single)
                || type == typeof(Byte)) {
                return "NSUInteger";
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
