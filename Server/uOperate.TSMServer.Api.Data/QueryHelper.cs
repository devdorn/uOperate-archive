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
                var version = propertyInfo.TsmFieldVersion<TsmDatabaseFieldAttribute>();
                // TODO check attribute Version against the current Servers Version!!

                var val = propertyInfo.TsmFieldName<TsmDatabaseFieldAttribute>(true);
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
                var newObject = (T)Activator.CreateInstance(typeof(T));
                var itemIdProp = typeof(T).GetProperty("ItemId");

                var fieldCounter = 0;
                foreach (var columnValue in row) {
                    PropertyInfo pi = queriedProperties[fieldCounter];
                    object convertedValue = columnValue.ConvertToType(pi.PropertyType);

                    pi.SetValue(newObject, convertedValue);
                    // check, if we are the primary key > set this.ItemId
                    // if we have more than on primary key (?) put them together.....
                    if (pi.TsmFieldIsKey<TsmDatabaseFieldAttribute>()) {
                        var val = itemIdProp.GetValue(newObject) as string;
                        if (string.IsNullOrWhiteSpace(val)) {
                            val = columnValue;
                        } else {
                            val += "~" + columnValue;
                        }

                        itemIdProp.SetValue(newObject, val);
                    }
                    fieldCounter++;
                }
                result.Add(newObject);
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
    }
}
