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

         using ( DsmadmProcessController pc = new DsmadmProcessController( "admin", "admin2012",
            "bck-01.intern.urwtec.de" ) ) {

            // Query
            //Console.WriteLine( "--------------------------------------------------" );
            //Console.WriteLine( "- alle Storagepools                              -" );
            //Console.WriteLine( "--------------------------------------------------" );
            //List<string[]> l = pc.Query( "select * from stgpools" );
            //foreach ( string[] a in l ) {
            //   Console.WriteLine( "--------------------------------------------------" );
            //   foreach ( string s in a ) {
            //      Console.WriteLine( s );
            //   }
            //}

            Console.WriteLine( "--------------------------------------------------" );
            Console.WriteLine( "- query session                                  -" );
            Console.WriteLine( "--------------------------------------------------" );
            List<string[]> l = pc.Query( "query process" );
            foreach ( string[] a in l ) {
               Console.WriteLine( "--------------------------------------------------" );
               foreach ( string s in a ) {
                  Console.WriteLine( s );
               }
            }


            // Execute
            //List<string> r = pc.Execute( string.Format( "upd stgp BACKUPPOOL desc=\"Test {0}\"", DateTime.Now ) );
            //foreach ( string s in r ) {
            //   Console.WriteLine( s.ToString() );
            //}
            //Console.WriteLine( "--------------------------------------------------" );
            //Console.WriteLine( "- BACKUPPOOL, neue DESCription                   -" );
            //Console.WriteLine( "--------------------------------------------------" );
            //// Query zur Überprüfung
            //pc.Query( "select * from stgpools where stgpool_name = 'BACKUPPOOL'" );
            //foreach ( string[] a in l ) {
            //   Console.WriteLine( "--------------------------------------------------" );
            //   foreach ( string s in a ) {
            //      Console.WriteLine( s );
            //   }
            //}
         }
         Console.ReadKey();
      }
   }
}
