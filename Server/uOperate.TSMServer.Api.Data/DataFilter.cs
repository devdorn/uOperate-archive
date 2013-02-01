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
        public Dictionary<string, string> Filter { get; set; }

        public static string PageSizeQueryStringKey = "pagesize";
        public static string PageIndexQueryStringKey = "pageindex";
        public static string OrderByQueryStringKey = "orderby";
        public static string FilterQueryStringKey = "filter";

        public DataFilter(IEnumerable<KeyValuePair<string, string>> queryParams) {
            if (queryParams.Count() > 0) {
                foreach (var keyValue in queryParams) {
                    if (keyValue.Key.Equals(DataFilter.FilterQueryStringKey, StringComparison.InvariantCultureIgnoreCase)) {
                        // filter = a=test1,b=test2....
                        var filter = keyValue.Value.Split(',');

                        if (filter.Count() > 0) {
                            this.Filter = new Dictionary<string, string>();
                            foreach (string val in filter) {
                                var vals = val.Split('=');
                                if (vals.Count() == 2) {
                                    this.Filter.Add(vals[0], vals[1]);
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

        public IQueryable FilterData(IQueryable data) {
            IQueryable result = data;
            if (this.OrderBy != null) {
                result = (this.IsOrderDescending) ? result.OrderBy(this.OrderBy + " desc") : result.OrderBy(this.OrderBy);
            }

            if (this.Filter != null) {
                var filterString = new StringBuilder();

                var counter = 0;
                foreach (var keyValue in this.Filter) {
                    // TODO: handle boolen, number and "unsharp search "!
                    result = result.Where(string.Format("{0} == @{1}", keyValue.Key, counter), keyValue.Value);
                    counter++;
                }
            }
            if (this.PageSize > 0) {
                result = result.Skip(this.PageIndex * this.PageSize).Take(this.PageSize);
            }

            return result;
        }

        public static IQueryable FilterData(IQueryable data, DataFilter filter) {
            return filter.FilterData(data);
        }
    }
}
