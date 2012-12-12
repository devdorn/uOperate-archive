using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

// see: http://www.codeproject.com/Articles/16466/Unraveling-the-Mysteries-of-NET-2-0-Configuration
namespace uOperate.TSMServer.Api.Configuration {
    [ConfigurationCollection(typeof(TsmServerConfigurationElement), AddItemName="server",
    CollectionType = ConfigurationElementCollectionType.AddRemoveClearMap)]
    public class TsmServerConfigurationElementCollection : ConfigurationElementCollection {
        private static ConfigurationPropertyCollection properties;

        static TsmServerConfigurationElementCollection() {
            properties = new ConfigurationPropertyCollection();
        }

        public TsmServerConfigurationElementCollection() {
        }

        protected override ConfigurationPropertyCollection Properties {
            get { return properties; }
        }

        public override ConfigurationElementCollectionType CollectionType {
            get { return ConfigurationElementCollectionType.AddRemoveClearMap; }
        }

        public TsmServerConfigurationElement this[int index] {
            get { return (TsmServerConfigurationElement)base.BaseGet(index); }
            set {
                if (base.BaseGet(index) != null) {
                    base.BaseRemoveAt(index);
                }
                base.BaseAdd(index, value);
            }
        }

        //public TsmServerConfigurationElement this[string name] {
        //    get { return (TsmServerConfigurationElement)base.BaseGet(name); }
        //}

        protected override ConfigurationElement CreateNewElement() {
            return new TsmServerConfigurationElement();
        }

        protected override object GetElementKey(ConfigurationElement element) {
            return (element as TsmServerConfigurationElement).Name;
        }

        public void Add(TsmServerConfigurationElement thing) {
            base.BaseAdd(thing);
        }

        public void Remove(string name) {
            base.BaseRemove(name);
        }

        public void Remove(TsmServerConfigurationElement thing) {
            base.BaseRemove(GetElementKey(thing));
        }

        public void Clear() {
            base.BaseClear();
        }

        public void RemoveAt(int index) {
            base.BaseRemoveAt(index);
        }

        public string GetKey(int index) {
            return (string)base.BaseGetKey(index);
        }
    }
}
