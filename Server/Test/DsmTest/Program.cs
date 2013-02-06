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
         List<StringBuilder> lines = null;
         dsm.UserId = "admin";
         dsm.Password = "admin2012";
         dsm.TcpServerAddress = "bck-01.intern.urwtec.de";
         lines = dsm.StartProcess();
         if ( dsm.IsRunning == true ) {
            Console.WriteLine( "*** Prozess gestartet." );
         } else {
            Console.WriteLine( "*** Prozess konnte nicht gestartet werden." );
         }
         foreach ( StringBuilder s in lines ) {
            Console.WriteLine( s.ToString() );
         }

         if ( dsm.IsRunning == true ) {
            lines = dsm.WriteTo( "select * from stgpools" );
            Console.WriteLine( "*** Ausgabe von 'select * from stgpools':" );
            foreach ( StringBuilder s in lines ) {
               if ( string.IsNullOrEmpty( s.ToString() ) == false ) {
                  Console.WriteLine( s.ToString() );
               }
            }
            dsm.StopProcess();
         }

         Console.ReadKey();
      }
   }
}
