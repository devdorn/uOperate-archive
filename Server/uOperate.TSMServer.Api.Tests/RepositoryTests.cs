using Microsoft.VisualStudio.TestTools.UnitTesting;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Diagnostics;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;
using System.Reflection;

namespace uOperate.TSMServer.Api.Tests {
    [TestClass]
    public class RepositoryTests {

        static string currentServerId = "Server_0";

        [TestMethod]
        public void GetDataFromService() {
            DataFilter dataFilter = null;
            RepositoryResult<StoragePool> repoResult;
            using (var repo = new Repository(currentServerId)) {
                repoResult = repo.GetListForType<StoragePool>(dataFilter);
            }

            var result = new StringBuilder();
            foreach (var item in repoResult.Data) {

                PropertyInfo[] propertyInfos = typeof(StoragePool).GetProperties();
                // sort properties by name
                Array.Sort(propertyInfos,
                        delegate(PropertyInfo propertyInfo1, PropertyInfo propertyInfo2) {
                            return propertyInfo1.Name.CompareTo(propertyInfo2.Name);
                        });

                foreach (PropertyInfo propertyInfo in propertyInfos) {
                    result.AppendFormat("{0} = {1}\n", propertyInfo.Name, propertyInfo.GetValue(item));
                }

                Debug.WriteLine(result.ToString());
            }
        }


        [TestMethod]
        public void SingleItemQuery() {
            DataFilter dataFilter = null;
            RepositoryResult<StoragePool> repoResult;
            using (var repo = new Repository(currentServerId)) {
                repoResult = repo.GetListForType<StoragePool>(dataFilter);
                var item = repoResult.Data.First();
                var newItem = repo.GetUpdatedItem<StoragePool>(item);
            }
        }

        [TestMethod]
        public void MultipleItemsQuery() {
            DataFilter dataFilter = null;
            RepositoryResult<StoragePool> repoResult;
            using (var repo = new Repository(currentServerId)) {
                repoResult = repo.GetListForType<StoragePool>(dataFilter);
                var items = repoResult.Data.GetRange(0, Math.Min(repoResult.Data.Count, 5));
                var newItems = repo.GetUpdatedItems<StoragePool>(items.ToList());
            }
        }
    }
}
