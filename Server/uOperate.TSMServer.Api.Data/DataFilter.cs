using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Linq.Dynamic;

namespace uOperate.TSMServer.Api.Data {
    public class DataFilter {
        public int PageSize { get; set; }
        public int PageIndex { get; set; }
        public string OrderBy { get; set; }
        public bool IsOrderDescending { get; set; }
        public Dictionary<string, string[]> Filter { get; set; }

        public static string PageSizeQueryStringKey = "pagesize";
        public static string PageIndexQueryStringKey = "pageindex";
        public static string OrderByQueryStringKey = "orderby";
        public static string FilterQueryStringKey = "filter";

        public DataFilter(IEnumerable<KeyValuePair<string, string>> queryParams) {
            if (queryParams.Count() > 0) {
                foreach (var keyValue in queryParams) {
                    if (keyValue.Key.Equals(DataFilter.FilterQueryStringKey, StringComparison.InvariantCultureIgnoreCase)) {
                        // filter = a=test1,b=test2....
                        // for OR > owner=Server_2|Server_5|Server_7,
                        var filter = keyValue.Value.Split(',');

                        if (filter.Count() > 0) {
                            this.Filter = new Dictionary<string, string[]>();
                            foreach (string p in filter) {
                                var kv = p.Split('=');
                                if (kv.Count() == 2) {
                                    var key = kv[0];
                                    var vals = kv[1].Split('|');
                                    this.Filter.Add(key, vals);
                                }
                            }
                        }
                    }

                    if (keyValue.Key.Equals(DataFilter.OrderByQueryStringKey, StringComparison.InvariantCultureIgnoreCase)) {
                        var val = keyValue.Value;
                        var idxDesc = val.IndexOf(" desc");
                        this.IsOrderDescending = idxDesc > 0;
                        if (this.IsOrderDescending) {
                            this.OrderBy = val.Substring(0, idxDesc);
                        } else {
                            this.OrderBy = val;
                        }
                    }

                    if (keyValue.Key.Equals(DataFilter.PageIndexQueryStringKey, StringComparison.InvariantCultureIgnoreCase)) {
                        int result;
                        if (int.TryParse(keyValue.Value, out result)) {
                            this.PageIndex = result;
                        }
                    }

                    if (keyValue.Key.Equals(DataFilter.PageSizeQueryStringKey, StringComparison.InvariantCultureIgnoreCase)) {
                        int result;
                        if (int.TryParse(keyValue.Value, out result)) {
                            this.PageSize = result;
                        }
                    }
                }
            }
        }


        public IQueryable<T> FilterData<T>(IEnumerable<T> data) {
            IQueryable<T> result = data.AsQueryable();
            if (this.OrderBy != null) {
                result = (this.IsOrderDescending) 
                    ? result.OrderBy(this.OrderBy + " desc") 
                    : result.OrderBy(this.OrderBy);
            }

            if (this.Filter != null) {
                var filterString = new StringBuilder();
                foreach (var keyValue in this.Filter) {
                    //keep it since we know, that we don't need it for queries!
                    //bool isString = keyValue.Value.Select(s => Char.IsLetter(s)).Count() > 0;
                    //http://weblogs.asp.net/scottgu/archive/2008/01/07/dynamic-linq-part-1-using-the-linq-dynamic-query-library.aspx
                    // seems, that we don't need to use "" on string values?

                    var predicate = new StringBuilder();
                    for (int i = 0; i < keyValue.Value.Length; i++) {
                        predicate.AppendFormat("{0} == @{1}", keyValue.Key, i);
                        if (i +1 < keyValue.Value.Length) {
                            predicate.Append(" or ");
                        }
                    }
                    result = result.Where(predicate.ToString(), keyValue.Value);
                }
            }
            
            return result;
        }

        public List<T> PageData<T>(List<T> data) {
            IEnumerable<T> result = data;
            if (this.PageSize > 0) {
                result = data.Skip(this.PageIndex * this.PageSize).Take(this.PageSize);
            }
            return result.ToList();
        }

        public static List<T> PageData<T>(List<T> data, DataFilter filter) {
            if (filter == null) {
                return data;
            }
            return filter.PageData(data);
        }

        public static IQueryable<T> FilterData<T>(IEnumerable<T> data, DataFilter filter) {
            return filter.FilterData(data);
        }
    }
}
