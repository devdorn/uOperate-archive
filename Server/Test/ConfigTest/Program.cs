using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Configuration;
using uOperate.TSMServer.Api.Core.Configuration;

namespace ConfigTest {

   class Program {
      static void Main( string[] args ) {

         try {
            DsmadmServiceConfigSection c = ConfigurationManager.GetSection( "dsmadmService" ) as DsmadmServiceConfigSection;
            foreach ( InstanceElement i in c.RegisteredServers ) {
               Console.WriteLine( i.InstanceId.ToString() );
               Console.WriteLine( i.InstanceName );
               Console.WriteLine( i.TcpServername );
               Console.WriteLine( i.Roles.ToString() );
               Console.WriteLine( i.TcpPort.ToString() );
               Console.WriteLine( i.UserId );
               Console.WriteLine( i.Password );
            }
         } catch (System.Exception e) {
            Console.Error.WriteLine(e.Message);
         }
      }
   }
}
