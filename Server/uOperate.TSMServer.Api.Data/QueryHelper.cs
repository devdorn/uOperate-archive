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

        public static T QueryItem<T>(DsmadmProcessController tsmController, BaseOperationItem item, string serverVersion) {
            if (!typeof(BaseOperationItem).IsAssignableFrom(typeof(T))) {
                throw new ArgumentException("<T> must be an BaseOperationItem");
            }

            List<PropertyInfo> queriedProperties = GetAllQueryableProperties<T>(serverVersion);
            var queryFields = GetQueryFieldsString(queriedProperties);
            var whereClause = new StringBuilder();
            var contextKeys = item.GetContextKeysForOperationItem(true);

            whereClause.Append(GetWhereClauseForContextKeys(contextKeys));

            var formatString = "select {0} from {1} where {2}";
            var query = string.Format(formatString, queryFields, GetTsmTableName<T>(), whereClause);

            var queryResult = tsmController.Query(query);
            List<T> result = GetObjectsForQueryResult<T>(queryResult, queriedProperties);

            return result.Single();
        }

        public static List<T> QueryItems<T>(DsmadmProcessController tsmController, IEnumerable<T> items, string serverVersion) {
            if (!typeof(BaseOperationItem).IsAssignableFrom(typeof(T))) {
                throw new ArgumentException("<T> must be an BaseOperationItem");
            }

            List<PropertyInfo> queriedProperties = GetAllQueryableProperties<T>(serverVersion);
            var queryFields = GetQueryFieldsString(queriedProperties);
            var whereClause = new StringBuilder();

            var count = items.Count();
            var counter = 0;
            foreach (var item in items) {
                counter++;

                var contextKeys = (item as BaseOperationItem).GetContextKeysForOperationItem(true);

                if (contextKeys.Count > 0) {
                    whereClause.Append("(");
                    whereClause.Append(GetWhereClauseForContextKeys(contextKeys));
                    whereClause.Append(")");
                }

                if (counter < count) {
                    if (whereClause.Length > 0) {
                        whereClause.Append(" or ");
                    }
                }
            }

            var formatString = "select {0} from {1}{2}";
            var query = string.Format(formatString, queryFields, GetTsmTableName<T>(), (whereClause.Length > 0) ? " where " + whereClause : "");

            var queryResult = tsmController.Query(query);
            List<T> result = GetObjectsForQueryResult<T>(queryResult, queriedProperties);

            return result;
        }

        public static List<T> QueryAllItems<T>(DsmadmProcessController tsmController, string serverVersion, string whereClause = null) {
            if (!typeof(BaseOperationItem).IsAssignableFrom(typeof(T))) {
                throw new ArgumentException("<T> must be an BaseOperationItem");
            }

            List<PropertyInfo> queriedProperties = GetAllQueryableProperties<T>(serverVersion);
            var queryFields = GetQueryFieldsString(queriedProperties);
            var formatString = "select {0} from {1}{2}";
            var query = string.Format(formatString, queryFields, GetTsmTableName<T>(),
                                        ((!string.IsNullOrWhiteSpace(whereClause)) ? " where " + whereClause : ""));
            var queryResult = tsmController.Query(query);
            List<T> result = GetObjectsForQueryResult<T>(queryResult, queriedProperties);

            return result;
        }

        public static Dictionary<string, string> GetContextKeysForDataBaseQuery(this BaseOperationItem obj) {
            return GetContextKeysForOperationItem(obj, true).ToKeysDictionary();
        }

        public static Dictionary<string, string> GetContextKeysForCommandProcessing(this BaseOperationItem obj) {
            return GetContextKeysForOperationItem(obj, false).ToKeysDictionary();
        }

        private static string GetWhereClauseForContextKeys(List<ContextKey> contextKeys) {
            StringBuilder whereClause = new StringBuilder();

            var count = contextKeys.Count();
            var counter = 0;
            foreach (var ck in contextKeys) {
                counter++;
                var noString = ck.PropertyType != typeof(string);
                whereClause.AppendFormat("{0}={1}", ck.Key, (noString)
                    ? ck.Value : string.Format("'{0}'", ck.Value));
                if (counter < count) {
                    whereClause.Append(" and ");
                }
            }
            return whereClause.ToString();
        }

        private static Dictionary<string, string> ToKeysDictionary(this List<ContextKey> contextKeys) {
            Dictionary<string, string> result = new Dictionary<string, string>();
            foreach (var ck in contextKeys) {
                result.Add(ck.Key, ck.Value);
            }
            return result;
        }

        private static string GetQueryFieldsString(List<PropertyInfo> queriedProperties) {
            var fieldsString = new StringBuilder();
            foreach (PropertyInfo propertyInfo in queriedProperties) {
                var fieldName = propertyInfo.TsmFieldName<TsmFieldContextAttribute>(true);
                fieldsString.AppendFormat("{0}, ", fieldName);
            }
            return fieldsString.ToString().TrimEnd(new[] { ' ', ',' });
        }

        private static List<PropertyInfo> GetAllQueryableProperties<T>(string serverVersion) {
            PropertyInfo[] propertyInfos = typeof(T).GetProperties();
            Array.Sort(propertyInfos,
                    delegate(PropertyInfo propertyInfo1, PropertyInfo propertyInfo2) {
                        return propertyInfo1.Name.CompareTo(propertyInfo2.Name);
                    });

            List<PropertyInfo> result = new List<PropertyInfo>();
            foreach (PropertyInfo propertyInfo in propertyInfos) {
                // don't query fields, the server version didn't offer...
                var version = propertyInfo.TsmFieldVersion<TsmFieldContextAttribute>();
                if (!string.IsNullOrWhiteSpace(version)) {
                    if (Convert.ToDouble(serverVersion) < Convert.ToDouble(version)) {
                        continue;
                    }
                }

                var val = propertyInfo.TsmFieldName<TsmFieldContextAttribute>(true);
                if (val != null) {
                    result.Add(propertyInfo);
                }
            }
            return result;
        }

        private static List<T> GetObjectsForQueryResult<T>(List<string[]> queryResult, List<PropertyInfo> queriedProperties) {
            List<T> result = new List<T>();
            foreach (var row in queryResult) {
                if (row.Count() != queriedProperties.Count()) {
                    //// DUMMY!!!
                    //continue;
                    throw new ApplicationException(string.Format("The count of result columns differ to queried properties count. Can't build Type '{0}'", typeof(T).Name));
                }
                var newObject = Activator.CreateInstance(typeof(T));
                var fieldCounter = 0;
                foreach (var columnValue in row) {
                    PropertyInfo pi = queriedProperties[fieldCounter];
                    object convertedValue = columnValue.ConvertToType(pi.PropertyType);
                    pi.SetValue(newObject, convertedValue);
                    fieldCounter++;
                }

                var itemKeysProp = typeof(T).GetProperty("ItemKeys");
                ((BaseOperationItem)newObject).ItemKeys = ((BaseOperationItem)newObject).GetContextKeysForDataBaseQuery();

                result.Add((T)newObject);
            }
            return result;
        }

        private static object ConvertToType(this string input, Type type) {
            object result = null;
            bool notNull = !string.IsNullOrWhiteSpace(input);

            if (notNull) {
                result = input;
            }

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

            if (type == typeof(DeviceClassAccessStrategie)) {
                result = Enum.Parse(typeof(DeviceClassAccessStrategie), input);
            }

            return result;
        }

        private static List<ContextKey> GetContextKeysForOperationItem(this BaseOperationItem obj, bool forDatabase) {
            // build the list of keys out of the attribute for the DB
            var result = new List<ContextKey>();
            PropertyInfo[] propertyInfos = obj.GetType().GetProperties();
            foreach (PropertyInfo pi in propertyInfos) {
                if (pi.TsmFieldIsKey<TsmFieldContextAttribute>()) {
                    ContextKey contextKey = new ContextKey();
                    if (forDatabase) {
                        contextKey.Key = pi.TsmFieldName<TsmFieldContextAttribute>(true);
                    } else {
                        contextKey.Key = pi.TsmFieldCommandContextName<TsmFieldContextAttribute>();
                    }

                    contextKey.Value = Convert.ToString(pi.GetValue(obj));
                    if (string.IsNullOrWhiteSpace(contextKey.Value)) {
                        // fallback, if we are comming from "GetUpdatedItems", where w only have BaseOperationItem
                        if (obj.ItemKeys.ContainsKey(contextKey.Key)) {
                            contextKey.Value = obj.ItemKeys[contextKey.Key];
                        }
                    }
                    contextKey.PropertyType = pi.PropertyType;
                    result.Add(contextKey);
                }
            }
            return result;
        }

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
    }

    public class ContextKey {
        public Type PropertyType { get; set; }
        public string Key { get; set; }
        public string Value { get; set; }
    }
}
