using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

// see: http://www.codeproject.com/Articles/32490/Custom-Configuration-Sections-for-Lazy-Coders
namespace uOperate.TSMServer.Api.Configuration {
    public class UOperateConfigurationSection : ConfigurationSection {
        private static UOperateConfigurationSection instance = null;
        private static string sectionName = "uOperate";
        private static string spath;
        private static readonly UOperateConfigurationSection defaultInstance =
                  new UOperateConfigurationSection();

        private UOperateConfigurationSection() { }

        ///<summary>
        /// Get this configuration set from the application's default config file
        ///</summary>
        public static UOperateConfigurationSection Open() {
            System.Reflection.Assembly assy =
                    System.Reflection.Assembly.GetEntryAssembly();
            return Open(assy.Location);
        }

        ///<summary>
        /// Get this configuration set from a specific config file
        ///</summary>
        public static UOperateConfigurationSection Open(string path) {
            if ((object)instance == null) {
                if (path.EndsWith(".config",
                            StringComparison.InvariantCultureIgnoreCase))
                    spath = path.Remove(path.Length - 7);
                else
                    spath = path;
                var config = ConfigurationManager.OpenExeConfiguration(spath);
                if (config.Sections[sectionName] == null) {
                    instance = new UOperateConfigurationSection();
                    config.Sections.Add(sectionName, instance);
                    config.Save(ConfigurationSaveMode.Modified);
                } else
                    instance =
                        (UOperateConfigurationSection)config.Sections[sectionName];
            }
            return instance;
        }

        ///<summary>
        /// Create a full copy of the current properties
        ///</summary>
        public UOperateConfigurationSection Copy() {
            UOperateConfigurationSection copy = new UOperateConfigurationSection();
            string xml = SerializeSection(this,
                    sectionName + "1", ConfigurationSaveMode.Full);
            System.Xml.XmlReader rdr =
                    new System.Xml.XmlTextReader(new System.IO.StringReader(xml));
            copy.DeserializeSection(rdr);
            return copy;
        }

        ///<summary>
        /// Save the current property values to the config file
        ///</summary>
        public void Save() {
            // The Configuration has to be opened anew each time we want to 
            // update the file contents. Otherwise, the update of other custom 
            // configuration sections will cause an exception to occur when we 
            // try to save our modifications, stating that another app has 
            // modified the file since we opened it.
            var config = ConfigurationManager.OpenExeConfiguration(spath);
            var section =
                    (UOperateConfigurationSection)config.Sections[sectionName];
            //
            // TODO: Add code to copy all properties from "this" to "section"
            //
            section.ServiceConfig = this.ServiceConfig;
            config.Save(ConfigurationSaveMode.Modified);
        }

        public static UOperateConfigurationSection Default {
            get { return defaultInstance; }
        }


        [ConfigurationProperty("service", IsRequired=true )]
        public WindowsServiceConfigurationElement ServiceConfig {
            get { return (WindowsServiceConfigurationElement)this["service"]; }
            set { this["service"] = value; }        }

        [ConfigurationProperty("tsmServer", IsRequired=true)]
        public TsmServerConfigurationElementCollection TsmServerConfig {
            get { return (TsmServerConfigurationElementCollection)this["tsmServer"]; }
            set { this["tsmServer"] = value; }

        }
    }
}