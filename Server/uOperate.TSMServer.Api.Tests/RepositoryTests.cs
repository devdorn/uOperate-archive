using Microsoft.VisualStudio.TestTools.UnitTesting;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Diagnostics;
using uOperate.TSMServer.Api.Data;
using uOperate.TSMServer.Api.Models;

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
                reproResult = repo.GetStoragePoolsForCurrentTsmServer(dataFilter);
            }
            foreach (var item in reproResult.Data) {
                 Debug.WriteLine(item.StoragePoolName);
                 Debug.WriteLine(item.LastUpdate);
            }
        }

        [TestMethod]
        public void GetDataWithInheritedClassFromService() {
            // First Test
            DataFilter dataFilter = null;
            RepositoryResult<AdminSchedule> reproResult;
            using (var repo = new Repository(currentServerId)) {
                reproResult = repo.GetAdminSchedulesForCurrentTsmServer(dataFilter);
            }
            foreach (var item in reproResult.Data) {
                 Debug.WriteLine(item.ScheduleName);
                 Debug.WriteLine(item.ItemId);
            }
        }
    }
}
