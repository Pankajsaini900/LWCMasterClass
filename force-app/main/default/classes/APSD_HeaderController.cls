public class APSD_HeaderController {
    
    public String configurationIdApex {get;set;}
    public String configurationId {get;set;}
    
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
        public String companyLogo {get;set;}
        public String companyName {get;set;}
        public String companyTagline {get;set;}
        
        public ConfigurationWrapper(){
            
        }
        
        public ConfigurationWrapper(Appointment_Scheduler_Configuration__c appConfiguration){
            this.companyLogo = appConfiguration.Company_Logo__c;
            this.companyName = appConfiguration.Company_Name__c;
            this.companyTagline = appConfiguration.Company_Tagline__c;
            
        }
    }
}