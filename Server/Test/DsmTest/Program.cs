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

         // Prozess erzeugen
         Guid p = DsmadmProcessController.CreateProcessInstance( "admin", "admin2012",
            "bck-01.intern.urwtec.de" );

         // Query
         Console.WriteLine( "--------------------------------------------------" );
         Console.WriteLine( "- alle Storagepools                              -" );
         Console.WriteLine( "--------------------------------------------------" );
         List<string[]> l = DsmadmProcessController.Query( p, "select * from stgpools" );
         foreach ( string[] a in l ) {
            Console.WriteLine( "--------------------------------------------------" );
            foreach ( string s in a ) {
               Console.WriteLine( s );
            }
         }

         // Execute
         DsmadmProcessController.Execute( p, string.Format( "upd stgp BACKUPPOOL desc=\"Test {0}\"", DateTime.Now ) );

         Console.WriteLine( "--------------------------------------------------" );
         Console.WriteLine( "- BACKUPPOOL, neue DESCription                   -" );
         Console.WriteLine( "--------------------------------------------------" );
         l = DsmadmProcessController.Query( p, "select * from stgpools where stgpool_name = 'BACKUPPOOL'" );
         foreach ( string[] a in l ) {
            Console.WriteLine( "--------------------------------------------------" );
            foreach ( string s in a ) {
               Console.WriteLine( s );
            }
         }

         Console.ReadKey();
         // Shutdown
         DsmadmProcessController.Shutdown();
      }
   }
}
