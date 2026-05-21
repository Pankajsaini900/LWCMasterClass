public class APSD_FooterController {
      public String configurationIdApex {get;set;}
    
       public ConfigurationWrapper getConfigurationInfo(){
        ConfigurationWrapper configWrapper = new ConfigurationWrapper();
        for (Appointment_Scheduler_Configuration__c appConfiguration : [SELECT Id, Service_Configuration__c, Available_Services__c,
                                                                        Company_Logo__c, Company_Name__c, Company_Tagline__c,
                                                                        Footer_1_Icon_Image__c, Footer_1_URL__c,
                                                                        Footer_2_Icon_Image__c, Footer_2_URL__c,
                                                                        Footer_3_Icon_Image__c, Footer_3_URL__c,
                                                                        Footer_Terms_Conditions__c
                                                                        FROM Appointment_Scheduler_Configuration__c
                                                                        WHERE Id = :configurationIdApex]) {
                                                                            configWrapper = new ConfigurationWrapper(appConfiguration);
                                                                       }
        return configWrapper;
    }
      public class ConfigurationWrapper{
        
        public String companyName {get;set;}
        public String footer1Url {get; set;}
        public String footer1Icon {get; set;} 
        public String footer2Url {get; set;}
        public String footer2Icon {get; set;} 
        public String footer3Url {get; set;}
        public String footer3Icon {get; set;} 
        public String termsUrl {get; set;}
        public ConfigurationWrapper(){
            
        }
        
        public ConfigurationWrapper(Appointment_Scheduler_Configuration__c appConfiguration){
            this.companyName = appConfiguration.Company_Name__c;
            this.footer1Url  = ''+appConfiguration.Footer_1_URL__c;
            this.footer1Icon = ''+appConfiguration.Footer_1_Icon_Image__c;
            this.footer2Url  = ''+appConfiguration.Footer_2_URL__c;
            this.footer2Icon = ''+appConfiguration.Footer_2_Icon_Image__c;
            this.footer3Url  = ''+appConfiguration.Footer_3_URL__c;
            this.footer3Icon = ''+appConfiguration.Footer_3_Icon_Image__c;
            this.termsUrl = ''+appConfiguration.Footer_Terms_Conditions__c; 
        }
    }
}