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
            // First Test
            DataFilter dataFilter = null;
            RepositoryResult<StoragePool> reproResult;
            using (var repo = new Repository(currentServerId)) {
                reproResult = repo.GetListForType<StoragePool>(dataFilter);
            }

            var result = new StringBuilder();
            foreach (var item in reproResult.Data) {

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
            // First Test
            DataFilter dataFilter = null;
            RepositoryResult<Drive> reproResult;
            using (var repo = new Repository(currentServerId)) {
                reproResult = repo.GetDrivesForTsmServer(currentServerId, dataFilter);
                var drv = reproResult.Data.First();
                var newdrv = repo.GetUpdatedItem<Drive>(drv);
            }
        }

        [TestMethod]
        public void MultipleItemsQuery() {
            // First Test
            DataFilter dataFilter = null;
            RepositoryResult<Drive> reproResult;
            using (var repo = new Repository(currentServerId)) {
                reproResult = repo.GetDrivesForTsmServer(currentServerId, dataFilter);
                var drvs = reproResult.Data.GetRange(0, 5);
                var newDrvs = repo.GetUpdatedItems<Drive>(drvs.ToList());
            }
        }
    }
}
