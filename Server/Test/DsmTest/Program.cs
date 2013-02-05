using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Configuration;
using uOperate.TSMServer.Api.Core.Dsm;
using uOperate.TSMServer.Api.Core.Configuration;

namespace DsmTest {

   class Program {
      static void Main( string[] args ) {
         DsmadmCommandProcessor dsm = new DsmadmCommandProcessor();
         dsm.UserId = "admin";
         dsm.Password = "admin2012";
         dsm.TcpServerAddress = "bck-01.intern.urwtec.de";
         dsm.StartProcess();
         List<StringBuilder> l = dsm.WriteTo( "select * from stgpools" );
         foreach ( StringBuilder s in l ) {
            Console.WriteLine( s.ToString() );
         }
         dsm.StopProcess();
      }
   }
}
