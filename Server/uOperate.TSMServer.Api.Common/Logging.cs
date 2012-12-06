using log4net;
using log4net.Config;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace uOperate.TSMServer.Api.Common {
    public class Logging {
        public static readonly ILog Log = LogManager.GetLogger(typeof(Logging));
        static Logging() {
            XmlConfigurator.Configure();
        }
    }
}
