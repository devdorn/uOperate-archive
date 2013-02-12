using System;
using System.Collections.Generic;
using System.Linq;
using System.Linq.Expressions;
using System.Reflection;
using System.Text;
using System.Threading.Tasks;
using uOperate.TSMServer.Api.Models;

namespace uOperate.TSMServer.Api.Data {
    public static class DataExtensions {
        #region lambda
        public static string TsmFieldName<T>(this T obj, Expression<Func<T, string>> value, bool nullIfNotSet) where T : BaseOperationItem {
            var attr = GetCustomAttribute<T>(value);
            if (attr != null && attr.Length > 0) {
                return ((TsmFieldContextAttribute)attr[0]).Name;
            } else {
                if (nullIfNotSet) {
                    return null;
                } else {
                    var memberExpression = value.Body as MemberExpression;
                    return memberExpression.Member.Name;
                }
            }
        }

        public static string TsmFieldName<T>(this T obj, Expression<Func<T, string>> value) where T : BaseOperationItem {
            return obj.TsmFieldName<T>(value, false);
        }


        public static string TsmFieldCommandContextName<T>(this T obj, Expression<Func<T, string>> value) where T : BaseOperationItem {
            var attr = GetCustomAttribute<T>(value);
            if (attr != null && attr.Length > 0) {
                return ((TsmFieldContextAttribute)attr[0]).CommandContextName;
            } else {
                return null;
            }
        }

        public static bool TsmFieldIsKey<T>(this T obj, Expression<Func<T, string>> value) where T : BaseOperationItem {
            var attr = GetCustomAttribute<T>(value);
            if (attr != null && attr.Length > 0) {
                return ((TsmFieldContextAttribute)attr[0]).IsPrimaryKey; ;
            } else {
                return false;
            }
        }

        public static string TsmFieldVersion<T>(this T obj, Expression<Func<T, string>> value) where T : BaseOperationItem {
            var attr = GetCustomAttribute<T>(value);
            if (attr != null && attr.Length > 0) {
                return ((TsmFieldContextAttribute)attr[0]).Version;
            } else {
                return null;
            }
        }

        private static object[] GetCustomAttribute<T>(Expression<Func<T, string>> value) {
            var memberExpression = value.Body as MemberExpression;
            var attr = memberExpression.Member.GetCustomAttributes(typeof(BaseFieldContextAttribute), true);
            return attr;
        }
        #endregion

        #region generic
        public static string TsmFieldName<T>(this PropertyInfo property, bool nullIfNotSet) where T : BaseFieldContextAttribute {
            var attr = property.GetCustomAttributes(typeof(T), false);
            if (attr != null && attr.Length > 0) {
                return (attr[0] as T).Name;
            } else {
                if (nullIfNotSet) {
                    return null;
                } else {
                    return property.Name;
                }
            }
        }

        public static string TsmFieldName<T>(this PropertyInfo property) where T : BaseFieldContextAttribute {
            return property.TsmFieldName<T>(false);
        }

        public static string TsmFieldCommandContextName<T>(this PropertyInfo property) where T : TsmFieldContextAttribute {
            var attr = property.GetCustomAttributes(typeof(T), false);
            if (attr != null && attr.Length > 0) {
                return (attr[0] as T).CommandContextName;
            } else {
                return null;
            }
        }

        public static bool TsmFieldIsKey<T>(this PropertyInfo property) where T : TsmFieldContextAttribute {
            var attr = property.GetCustomAttributes(typeof(T), false);
            if (attr != null && attr.Length > 0) {
                return (attr[0] as T).IsPrimaryKey;
            } else {
                return false;
            }
        }

        public static string TsmFieldVersion<T>(this PropertyInfo property) where T : TsmFieldContextAttribute {
            var attr = property.GetCustomAttributes(typeof(T), false);
            if (attr != null && attr.Length > 0) {
                return (attr[0] as T).Version;
            } else {
                return null;
            }
        }

        #endregion

    }
}
