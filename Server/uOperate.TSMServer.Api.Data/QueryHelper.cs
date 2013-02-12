using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Reflection;
using uOperate.TSMServer.Api.Models;
using uOperate.TSMServer.Api.Core.Dsm;

namespace uOperate.TSMServer.Api.Data {
    public static class QueryHelper {

        private static string GetTsmTableName<T>() {
            var attr = typeof(T).GetCustomAttribute(typeof(TsmDatabaseTableAttribute));
            string result;

            if (attr != null) {
                result = (attr as TsmDatabaseTableAttribute).Name;
            } else {
                result = typeof(T).Name;
            }
            return result;
        }

        public static List<T> QueryAllFields<T>(DsmadmProcessController tsmController)
            /*where T : BaseOperationItem*/ {

            if (typeof(T).BaseType != typeof(BaseOperationItem)) {
                throw new ArgumentException("<T> must be an BaseOprationItem");
            }

            List<T> result = new List<T>();

            PropertyInfo[] propertyInfos = typeof(T).GetProperties();
            string tableName = GetTsmTableName<T>();

            Array.Sort(propertyInfos,
                    delegate(PropertyInfo propertyInfo1, PropertyInfo propertyInfo2) {
                        return propertyInfo1.Name.CompareTo(propertyInfo2.Name);
                    });

            List<PropertyInfo> queriedProperties = new List<PropertyInfo>();
            var fieldsString = new StringBuilder();
            foreach (PropertyInfo propertyInfo in propertyInfos) {
                // TODO check attribute Version against the current Servers Version!!
                var version = propertyInfo.TsmFieldVersion<TsmFieldContextAttribute>();
                // TODO check attribute Version against the current Servers Version!!

                var val = propertyInfo.TsmFieldName<TsmFieldContextAttribute>(true);
                if (val != null) {
                    fieldsString.AppendFormat("{0}, ", val);
                    queriedProperties.Add(propertyInfo);
                }
            }

            var formatString = "select {0} from {1}";
            //"select [column, column,...] from stgpools"
            var queryText = fieldsString.ToString().TrimEnd(new[] { ' ', ',' });
            var query = string.Format(formatString, queryText, tableName);

            var queryResult = tsmController.Query(query);

            foreach (var row in queryResult) {
                var newObject = Activator.CreateInstance(typeof(T));
                var fieldCounter = 0;
                foreach (var columnValue in row) {
                    PropertyInfo pi = queriedProperties[fieldCounter];
                    object convertedValue = columnValue.ConvertToType(pi.PropertyType);
                    pi.SetValue(newObject, convertedValue);
                    fieldCounter++;
                }
                
                var itemKeysProp = typeof(T).GetProperty("ItemKeys");
                ((BaseOperationItem)newObject).ItemKeys = ((BaseOperationItem) newObject).GetContextKeysForDataBaseQuery();
             
                result.Add((T)newObject);
            }

            return result;
        }

        public static object ConvertToType(this string input, Type type) {

            object result = input;
            bool notNull = !string.IsNullOrWhiteSpace(input);

            if (type == typeof(Boolean)) {
                result = (notNull) ? Boolean.Parse(input) : false;
            }

            if (type == typeof(Decimal)) {
                result = (notNull) ? Decimal.Parse(input) : 0;
            }

            if (type == typeof(byte)) {
                result = (notNull) ? Byte.Parse(input) : 0;
            }

            if (type == typeof(float)
                || type == typeof(double)) {
                result = (notNull) ? Double.Parse(input) : 0.0;
            }

            if (type == typeof(int)) {
                result = (notNull) ? Int32.Parse(input) : 0;
            }

            if (type == typeof(byte)) {
                result = (notNull) ? Byte.Parse(input) : 0;
            }

            if (type == typeof(DateTime)) {
                result = (notNull) ? DateTime.Parse(input) : DateTime.MinValue;
            }

            //
            // TODO: generic way for all enums!
            // convert text to enum type (enum.par
            //

            if (type.IsEnum) {
                result = (string.IsNullOrWhiteSpace(input)) ? Enum.Parse(type, input) : string.Empty;
            }

            return result;
        }


        private static Dictionary<string, string> GetContextKeysForOperationItem(this BaseOperationItem obj, bool forDatabase) {
            // build the list of keys out of the attribute for the DB
            var result = new Dictionary<string, string>();
            PropertyInfo[] propertyInfos = obj.GetType().GetProperties();
            foreach (PropertyInfo pi in propertyInfos) {
                if (pi.TsmFieldIsKey<TsmFieldContextAttribute>()) {
                    string key = null;
                    if (forDatabase) {
                        key = pi.TsmFieldName<TsmFieldContextAttribute>(true);
                    } else { 
                        key = pi.TsmFieldCommandContextName<TsmFieldContextAttribute>();
                    }

                    var value = pi.GetValue(obj) as string;
                    result.Add(key, value);
                }
            }
            return result;
        }

        public static Dictionary<string, string> GetContextKeysForDataBaseQuery(this BaseOperationItem obj) {
            return GetContextKeysForOperationItem(obj, true);
        }

        public static Dictionary<string, string> GetContextKeysForCommandProcessing(this BaseOperationItem obj) {
            return GetContextKeysForOperationItem(obj, false);
        }
    }
}
