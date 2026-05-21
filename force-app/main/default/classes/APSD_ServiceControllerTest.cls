@isTest
public class APSD_ServiceControllerTest {
    @testSetup
    private static void setupData(){
        Service__c service = new Service__c();
        service.Name = 'Test Service';
        service.Duration__c = 30.00;
        service.Description__c = 'Test Description';
        service.Status__c = 'Active';
        INSERT service;
        
        Appointment_Scheduler_Configuration__c appConfiguration = new Appointment_Scheduler_Configuration__c();
        appConfiguration.Service_Configuration__c = 'Single';
        appConfiguration.Available_Services__c = service.Id;
        appConfiguration.Company_Name__c = 'Test Company';
        INSERT appConfiguration;
    }
    
    @isTest
    private static void unitTestContructor(){
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];
        Appointment_Scheduler_Configuration__c appConfiguration = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1 ];
        ApexPages.currentPage().getParameters().put('configurationId',appConfiguration.Id);
        
        Test.startTest();
        APSD_ServiceController obj = new APSD_ServiceController();
        Test.stopTest();
        
        System.assertEquals(service.Id,obj.servicesToShow.get(0),'servicesToShow should have the service Id that we created.');
    }
    
    @isTest
    private static void unitTestInit(){
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];
        Appointment_Scheduler_Configuration__c appConfiguration = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1 ];
        ApexPages.currentPage().getParameters().put('configurationId',appConfiguration.Id);
        APSD_ServiceController obj = new APSD_ServiceController();
        Test.startTest();
        obj.init();
        Test.stopTest();
        System.assertEquals(true,obj.shouldRedirect,'shouldRedirect should be true as we have single service.');
    }
    
    @isTest
    private static void unitTestGoNext(){
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];
        Appointment_Scheduler_Configuration__c appConfiguration = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1 ];
        ApexPages.currentPage().getParameters().put('configurationId',appConfiguration.Id);
        APSD_ServiceController obj = new APSD_ServiceController();
        obj.init();
        obj.selectedServiceId = service.Id;
        Test.startTest();
        Pagereference pg = obj.goNext();
        obj.getFirstServiceId();
        Test.stopTest();
        System.assertEquals(pg.getParameters().get('serviceId'),obj.selectedServiceId,'The serviceId parameter should be equal to obj.selectedServiceId');
    }
    
    @isTest
    private static void unitTestGetService(){
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];
        Appointment_Scheduler_Configuration__c appConfiguration = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1 ];
        ApexPages.currentPage().getParameters().put('configurationId',appConfiguration.Id);
        APSD_ServiceController obj = new APSD_ServiceController();
        obj.init();
        Test.startTest();
        List<APSD_ServiceController.ServiceWrapper> services = obj.getServices();
        Test.stopTest();
        System.assertEquals(services.get(0).serviceId,service.Id,'The wrapper service Id should match our created service.');
    }    
}