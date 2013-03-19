using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;
using System.Configuration;
using uOperate.TSMServer.Api.Core.Dsm;
using uOperate.TSMServer.Api.Core.Configuration;

namespace DsmTest {

   class Program {
      static void Main( string[] args ) {

         using ( DsmadmProcessController pc = new DsmadmProcessController( "admin", "admin2012",
            "bck-01.intern.urwtec.de" ) ) {

            // Test
            List<string> r = null;
            r = pc.Execute( "define script hu_01 /**/ desc=\"was auch immer\"" );
            foreach ( string s in r ) {
               Console.WriteLine( s.ToString() );
            }
            Console.WriteLine( "EOT" );

            r = pc.Execute( "update script hu_01 \" \"" );
            foreach ( string s in r ) {
               Console.WriteLine( s.ToString() );
            }
            Console.WriteLine( "EOT" );

            r = pc.Execute( "update script hu_01 \"TEST query system\"" );
            foreach ( string s in r ) {
               Console.WriteLine( s.ToString() );
            }
            Console.WriteLine( "EOT" );
            Console.ReadKey();

         //   // SCRIPT
         //   List<string[]> l = pc.Query( "select command, chg_time,chg_admin, line, name from scripts" );
         //   int j = 0;
         //   foreach ( string[] a in l ) {
         //      Console.WriteLine( "*************************** Zeile {0}", ++j );
         //      int i = 0;
         //      foreach ( string s in a ) {
         //         Console.WriteLine( "{0}: >{1}<",++i, s );
         //      }
         //      Console.WriteLine();
         //   }
         //   Console.WriteLine( "EOT" );
         //   Console.ReadKey();

         //   // Query SYSTEM
         //   List<string> r = pc.Execute( "query system" );
         //   foreach ( string s in r ) {
         //      Console.WriteLine( s.ToString() );
         //   }
         //   Console.WriteLine( "EOT" );
         //   Console.ReadKey();

         
         }
      }
   }
}


//Console.WriteLine( "--------------------------------------------------" );
//Console.WriteLine( "- Server Aktivitäten                             -" );
//Console.WriteLine( "--------------------------------------------------" );
//List<string[]> l1 = pc.GetServerActivities();
//foreach ( string[] a1 in l1 ) {
//   Console.WriteLine( "--------------------------------------------------" );
//   foreach ( string s1 in a1 ) {
//      Console.WriteLine( s1 );
//   }
//if ( a1[0] == "S" ) {
//   List<string[]> l2 = pc.FollowTheSession( int.Parse( a1[1] ), a1[2] );
//   foreach ( string[] a2 in l2 ) {
//      foreach ( string s2 in a2 ) {
//         Console.WriteLine( "\t" + s2 );
//      }
//   }
//}
//}


// Execute
//Console.WriteLine( "--------------------------------------------------" );
//Console.WriteLine( "- UPDATE BACKUPPOOL, neue DESCription            -" );
//Console.WriteLine( "--------------------------------------------------" );
//List<string> r = pc.Execute( string.Format( "upd stgp BACKUPPOOL desc=\"Test {0}\"", DateTime.Now ) );
//foreach ( string s in r ) {
//   Console.WriteLine( s.ToString() );
//}
//Console.WriteLine( "--------------------------------------------------" );
//Console.WriteLine( "- QUERY BACKUPPOOL                               -" );
//Console.WriteLine( "--------------------------------------------------" );
//// Query zur Überprüfung
//List<string[]> l = pc.Query( "select * from stgpools where stgpool_name = 'BACKUPPOOL'" );
//foreach ( string[] a in l ) {
//   Console.WriteLine( "--------------------------------------------------" );
//   foreach ( string s in a ) {
//      Console.WriteLine( s );
//   }
//}


// Query SYSTEM
//List<string> r = pc.Execute( "query system", true );
//foreach ( string s in r ) {
//   Console.WriteLine( s.ToString() );
//}
//Console.ReadKey();


//   while ( true ) {
//      #region Command
//      Console.WriteLine( "\nQuery Status" );
//      Console.WriteLine( "============" );
//      List<string[]> l = pc.Query( "query status" );
//      foreach ( string[] a in l ) {
//         foreach ( string s in a ) {
//            Console.WriteLine( s );
//         }
//      }
//      Console.WriteLine( "\n================" );
//      Console.WriteLine( "End Query Status" );
//      #endregion

//      int i = 17;
//      while ( i-- > 0 ) {
//         Console.WriteLine( "{0} minute(s) remaining ...", i );
//         Thread.Sleep( 60000 );
//      }
//      Console.WriteLine( "Press any key to continue ... ENTER to quit ..." );
//      ConsoleKeyInfo cki = Console.ReadKey();
//      if ( cki.Key == ConsoleKey.Enter ) {
//         break;
//      }
//   }
