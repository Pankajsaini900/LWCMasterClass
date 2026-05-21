/************************************************************
* Name: APSD_ProviderController
* Date: June 14, 2025
* Author: Mukesh sharma
* Description: This apex class will be used by the VF page APSD_Provider
**************************************************************/
public class APSD_ProviderController {
    
    public String companyName { get; set; }
    
    public String configurationId {get;set;}
    public String searchKeyword { get; set; }
    public List<String> providersToShow;
    public String selectedProviderId {get;set;}
    public String locationConfigurationId{get; set;}
    public String serviceConfigurationId{get; set;}
    
    public APSD_ProviderController(){
        
        configurationId = ApexPages.currentPage().getParameters().get('configurationId');
        serviceConfigurationId = ApexPages.currentPage().getParameters().get('serviceId');
        locationConfigurationId = ApexPages.currentPage().getParameters().get('locationId');
        providersToShow = new List<String>();
        
        for (Appointment_Scheduler_Configuration__c appConfiguration : [
            SELECT Id, Provider_Configuration__c, Available_Providers__c,
            Company_Name__c
            FROM Appointment_Scheduler_Configuration__c
            WHERE Id = :configurationId
        ]) {
            companyName = appConfiguration.Company_Name__c;
            
            if (appConfiguration.Provider_Configuration__c == 'Single' || appConfiguration.Provider_Configuration__c == 'Multiple') {
                providersToShow.addAll(appConfiguration.Available_Providers__c.split(';'));
            }
        }
    }
    
    public pagereference init(){
        if(providersToShow.size() == 1){
            return new pagereference('/apex/APSD_Appointment?configurationId='+configurationId+'&serviceId='+serviceConfigurationId+'&locationId='+locationConfigurationId+'&providerId='+providersToShow.get(0));
        }
        return null;
    }
    
    public pagereference goNext(){
        return new pagereference('/apex/APSD_Appointment?configurationId='+configurationId+'&serviceId='+serviceConfigurationId+'&locationId='+locationConfigurationId+'&providerId='+selectedProviderId);
    }
    
    //getter to get the all providers
    public List<ProviderWrapper> getProviders(){
        List<ProviderWrapper> providers = new List<ProviderWrapper>();
        String query = 'SELECT Id, Name, Experience__c, Skills__c FROM Member__c '; 
      
        if(providersToShow.size() > 0){ // All Providers
            query += ' WHERE Id IN :providersToShow AND ';
        }
        if(providersToShow.size() == 0){
            query += ' WHERE ';
        }
        query += ' Id IN (SELECT Provider__c FROM Service_Provider__c WHERE Service__c = :serviceConfigurationId) ';
        query += ' AND Id IN (SELECT Provider__c FROM Workshift__c WHERE Location__c = :locationConfigurationId) ';
        query += ' LIMIT 100';
        for(Member__c providerRecord : Database.query(query)){ 
            providers.add(new ProviderWrapper(providerRecord));
        }
        return providers;
    }
    
    public class ProviderWrapper{
        public string name {get;set;}
        public string Experience {get;set;}
        public string Skills {get;set;}
        public string Status {get;set;}
        public string providerId {get;set;}
        public ProviderWrapper(Member__c provider){
            this.name = provider.Name;
            this.providerId = provider.Id;
            this.skills = provider.Skills__c;
            this.Experience = String.valueof(provider.Experience__c);
        }
    }
}