using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace UOperate.TSMServer.Api.Common.Utils {
    // url: http://weblogs.asp.net/avnerk/archive/2005/09/28/426150.aspx   
    /*
     public void SomeMethod ()
       {
           using (DebugTimer.Start("My Code Block"))
           {
              // Code to time.
           }
        }
     */
    public class DebugTimer : IDisposable {
        private DateTime start;
        private string label;
        private static int level = 0;

        public static DebugTimer Start(string Label) {
            return new DebugTimer(Label);
        }

        private DebugTimer(string Label) {
            level++;
            this.label = Label;
            this.start = DateTime.Now;
            string message = string.Format("{2}{0}: {1}", this.label, "Starting", new string(' ', level));
            System.Diagnostics.Debug.WriteLine(message);
        }

        public void Dispose() {
            TimeSpan time = DateTime.Now.Subtract(this.start);
            string message = string.Format("{2}{0}: {1}", this.label, time.ToString(), new string(' ', level));
            System.Diagnostics.Debug.WriteLine(message);
            level--;
        }
    }
}
