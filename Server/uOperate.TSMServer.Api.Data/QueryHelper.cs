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
            var attr = typeof(T).GetCustomAttribute(typeof(TsmDatabaseTableNameAttribute));
            string result;

            if (attr != null) {
                result = (attr as TsmDatabaseTableNameAttribute).Name;
            } else {
                result = typeof(T).Name;
            }
            return result;
        }

        public static List<T> QueryTsm<T>(Guid context) where T : BaseOperationItem {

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
            //"select * from stgpools"
            var queryText = fieldsString.ToString().TrimEnd(new[] { ' ', ',' });
            var query = string.Format(formatString, queryText, tableName);

            // DUMMY!!!
            var queryResult = DsmadmProcessController.Query(context, query);

            foreach (var row in queryResult) {
                var newObject = (T)Activator.CreateInstance(typeof(T));
                newObject.ItemId = "";

                var fieldCounter = 0;
                foreach (var columnValue in row) {
                    PropertyInfo pi = queriedProperties[fieldCounter];
                    object convertedValue = columnValue.ConvertToType(pi.PropertyType);

                    pi.SetValue(newObject, convertedValue);
                    // check, if we are the primary key > set this.ItemId
                    // if we have more than on primary key (?) put them together.....
                    if (pi.TsmFieldIsKey<TsmDatabaseFieldAttribute>()) {
                        newObject.ItemId += "~" + columnValue;
                    }
                    fieldCounter++;
                }
                result.Add(newObject);
            }
            return result;
        }

        public static object ConvertToType(this string input, Type type) {
            object result = input;

            if (type == typeof(Boolean)) {
                result = Boolean.Parse(input);
            }

            if (type == typeof(Decimal)) {
                result = Decimal.Parse(input);
            }

            if (type == typeof(byte)) {
                result = Byte.Parse(input);
            }

            if (type == typeof(float)
                || type == typeof(double)) {
                result = Double.Parse(input);
            }

            if (type == typeof(int)) {
                result = Int32.Parse(input);
            }

            if (type == typeof(byte)) {
                result = Byte.Parse(input);
            }

            if (type == typeof(DateTime)) {
                result = DateTime.Parse(input);
            }

            if (type == typeof(YesNoType)) {
                if (input.Equals("yes", StringComparison.InvariantCultureIgnoreCase)) {
                    result = YesNoType.Yes;
                } else if (input.Equals("no", StringComparison.InvariantCultureIgnoreCase)) {
                    result = YesNoType.No;
                } else { 
                    result = YesNoType.Uncertain;
                }
            }

            return result;
        }

    }
}
