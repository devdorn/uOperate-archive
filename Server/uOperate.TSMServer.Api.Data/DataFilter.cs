using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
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
                foreach (var keyval in queryParams) {
                    if (keyval.Key.Equals(DataFilter.FilterQueryStringKey, StringComparison.InvariantCultureIgnoreCase)) {
                        // TODO: split char! Or URL Encoded? Or "eq" for equals?
                        var filter = keyval.Value.Split(',');
                    }

                    if (keyval.Key.Equals(DataFilter.OrderByQueryStringKey, StringComparison.InvariantCultureIgnoreCase)) {
                        // TODO (strip "desc / asc" at the end)
                    }

                    if (keyval.Key.Equals(DataFilter.PageIndexQueryStringKey, StringComparison.InvariantCultureIgnoreCase)) {
                        // TODO: implement   
                    }

                    if (keyval.Key.Equals(DataFilter.PageSizeQueryStringKey, StringComparison.InvariantCultureIgnoreCase)) {
                        // TODO: implement
                    }

                }
            }
        }

        public IQueryable FilterData(IQueryable data) {
            /// 
            /// depends on Dynamic.cs!
            /// 
            IQueryable result = data.AsQueryable();
            result = (this.IsOrderDescending) ? result.OrderBy(this.OrderBy + "desc") : result.OrderBy(this.OrderBy);
            var filterString = new StringBuilder();

            var counter = 0;
            foreach (var keyValue in this.Filter) {
                result = result.Where(string.Format("%1 = @%2", keyValue.Key, counter), keyValue.Value);
                counter++;
            }
            result = result.Skip(this.PageIndex * this.PageSize).Take(this.PageSize);

            return result;
        }

        public static IQueryable FilterData(IQueryable data, DataFilter filter) {
            return filter.FilterData(data);
        }
    }
}
