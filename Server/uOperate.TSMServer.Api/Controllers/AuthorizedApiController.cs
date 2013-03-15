using System.Web;
using System.Web.Http;
using System.Net.Http;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;
using uOperate.TSMServer.Api.Security;
using System.Collections.Generic;
using System.Linq;
using System;

namespace uOperate.TSMServer.Api.Controllers {
    //  [BasicAuthentication]
    public class AuthorizedApiController : ApiController {
        public DataFilter DataFilter { get { return (new DataFilter(Request.GetQueryNameValuePairs())); } }
        public User AuthorizedUser { get { return ((UOperateIdentity)HttpContext.Current.User.Identity).User; } }

        protected RepositoryResult<T> GetList<T>(string serverId) {
            RepositoryResult<T> reproResult;
            using (var repo = new Repository(serverId)) {
                reproResult = repo.GetListForType<T>(this.DataFilter);
            }
            return reproResult;
        }

        protected RepositoryResult<T> GetList<T>(string serverId, IEnumerable<BaseOperationItem> operationItems, OperationItemType type) 
            where T : BaseOperationItem {

            RepositoryResult<T> reproResult;
            var inputData = GetTypedBaseoperationItems<T>(operationItems);
            using (var repo = new Repository(serverId)) {
                reproResult = repo.GetUpdatedItems<T>(inputData);
            }
            return reproResult;
        }

        protected List<T> GetTypedBaseoperationItems<T>(IEnumerable<BaseOperationItem> operationItems) {
            var inputData = new List<T>();
            foreach (var item in operationItems) {
                var newItem = Activator.CreateInstance(typeof(T));
                ((BaseOperationItem)newItem).Name = item.Name;
                ((BaseOperationItem)newItem).ItemKeys = item.ItemKeys;
                ((BaseOperationItem)newItem).OperationItemType = item.OperationItemType;
                inputData.Add((T)newItem);
            }

            return inputData;
        }
    }
}
