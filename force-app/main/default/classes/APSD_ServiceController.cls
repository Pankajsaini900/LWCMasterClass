/************************************************************
* 
* Name: APSD_ServiceController
* Date: June 16, 2025
* Author: VijayLaxmi Sharma
* Description: This apex class will be used by the VF page APSD_Service
* 
*************************************************************/
public class APSD_ServiceController {
    
    // Header
    public String companyName { get; set; }
    
    
    public String configurationId { get; set; }
    public List<String> servicesToShow;
    public String selectedServiceId { get; set; }
    public Boolean shouldRedirect { get; set; }
    
    public APSD_ServiceController() {
        configurationId = ApexPages.currentPage().getParameters().get('configurationId');
        servicesToShow = new List<String>();
        
        for (Appointment_Scheduler_Configuration__c appConfiguration : [
            SELECT Id, Service_Configuration__c, Available_Services__c,
            Company_Logo__c, Company_Name__c, Company_Tagline__c
            FROM Appointment_Scheduler_Configuration__c
            WHERE Id = :configurationId
        ]) {
            companyName = appConfiguration.Company_Name__c;
            if (appConfiguration.Service_Configuration__c == 'Single' || appConfiguration.Service_Configuration__c == 'Multiple') {
                servicesToShow.addAll(appConfiguration.Available_Services__c.split(';'));
            }
        }
    }
    
    public PageReference init() {
        shouldRedirect = (servicesToShow.size() == 1);
        return null;
    }
    
    public PageReference goNext() {
        return new PageReference('/apex/APSD_Location?configurationId=' + configurationId + '&serviceId=' + selectedServiceId);
    }
    public String getFirstServiceId() {
        return (servicesToShow != null && servicesToShow.size() > 0) ? servicesToShow[0] : '';
    }
    
    public List<ServiceWrapper> getServices() {
        List<ServiceWrapper> services = new List<ServiceWrapper>();
        String query = 'SELECT Id, Name, Duration__c, Description__c FROM Service__c';
        if (servicesToShow.size() > 0) {
            query += ' WHERE Id IN :servicesToShow';
        }
        query += ' LIMIT 100';
        for (Service__c s : Database.query(query)) {
            services.add(new ServiceWrapper(s));
        }
        return services;
    }
    
    public class ServiceWrapper {
        public String name { get; set; }
        public String description { get; set; }
        public String duration { get; set; }
        public String serviceId { get; set; }
        
        public ServiceWrapper(Service__c service) {
            name = service.Name;
            serviceId = service.Id;
            description = service.Description__c;
            duration = String.valueOf(service.Duration__c) + ' Minutes';
        }
    }
}