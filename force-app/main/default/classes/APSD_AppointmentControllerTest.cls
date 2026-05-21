@isTest
public class APSD_AppointmentControllerTest {
    
    @testSetup
    private static void setupData(){
        
        Service__c service = new Service__c();
        service.Name = 'Test Service';
        service.Duration__c = 30.00;
        service.Description__c = 'Test Description';
        service.Status__c = 'Active';
        INSERT service;
        
        Location__c location = new Location__c();
        location.Name = 'Test Location';
        location.Active__c = true;
        location.Address__CountryCode__s = 'IN';
        location.Address__Street__s = 'Test Street';
        location.Address__City__s = 'Test City';
        location.Address__PostalCode__s = '302012';
        INSERT location;
        
        Member__c provider = new Member__c();
        provider.First_Name__c = 'test';
        provider.Last_Name__c = 'Location';
        INSERT provider;
        
        Workshift__c shift = new Workshift__c();
        shift.Provider__c = provider.Id;
        shift.Location__c = location.Id;
        shift.Start_Date__c = Date.today();
        shift.End_Date__c = Date.today().addDays(30);
        shift.Monday__c = true;
        shift.Monday_start_time__c = Time.newInstance(9, 0, 0, 0);
        shift.Monday_end_time__c = Time.newInstance(17, 0, 0, 0);     
        insert shift;
        
        Appointment_Scheduler_Configuration__c appConfiguration = new Appointment_Scheduler_Configuration__c();
        appConfiguration.Service_Configuration__c = 'Single';
        appConfiguration.Available_Services__c = service.Id;
        appConfiguration.Available_Providers__c = provider.Id;
        appConfiguration.Available_Location__c = location.Id;
        appConfiguration.Company_Name__c = 'Test Company';
        appConfiguration.Availability_Window__c = 30;
        INSERT appConfiguration;
    }
    
    @istest
    private static void unitTestContructor(){
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];
        Location__c location = [SELECT Id FROM Location__c LIMIT 1];
        Member__c provider = [SELECT Id FROM Member__c LIMIT 1];
        Appointment_Scheduler_Configuration__c appConfiguration = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1 ];
        ApexPages.currentPage().getParameters().put('configurationId',appConfiguration.Id);
        ApexPages.currentPage().getParameters().put('serviceId',service.id);
        ApexPages.currentPage().getParameters().put('locationId',location.Id);
        ApexPages.currentPage().getParameters().put('providerId',provider.Id);    
        
        Test.startTest();
        APSD_AppointmentController obj = new APSD_AppointmentController();
        Test.stopTest();
        //System.assertEquals(service.Id,obj.servicesToShow.get(0),'servicesToShow should have the service Id that we created.');
        //System.assertEquals();
    }
    @isTest
    private static void unitTestpreviousWeek() {
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];
        Location__c location = [SELECT Id FROM Location__c LIMIT 1];
        Member__c provider = [SELECT Id FROM Member__c LIMIT 1];
        Appointment_Scheduler_Configuration__c appConfiguration = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1 ];
        ApexPages.currentPage().getParameters().put('configurationId',appConfiguration.Id);
        ApexPages.currentPage().getParameters().put('serviceId',service.id);
        ApexPages.currentPage().getParameters().put('locationId',location.Id);
        ApexPages.currentPage().getParameters().put('providerId',provider.Id);    
        APSD_AppointmentController obj = new APSD_AppointmentController();

        Test.startTest();
        obj.previousWeek();
        Test.stopTest();
        
    }
    
    @isTest
    private static void unitTestnextWeek() {
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];
        Location__c location = [SELECT Id FROM Location__c LIMIT 1];
        Member__c provider = [SELECT Id FROM Member__c LIMIT 1];
        Appointment_Scheduler_Configuration__c appConfiguration = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1 ];
        ApexPages.currentPage().getParameters().put('configurationId',appConfiguration.Id);
        ApexPages.currentPage().getParameters().put('serviceId',service.id);
        ApexPages.currentPage().getParameters().put('locationId',location.Id);
        ApexPages.currentPage().getParameters().put('providerId',provider.Id);
        APSD_AppointmentController obj = new APSD_AppointmentController();
        Test.startTest();
        obj.nextWeek();
        Test.stopTest();
    }
    
    @isTest
    private static void unitTestSaveApoointment() {
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];
        Location__c location = [SELECT Id FROM Location__c LIMIT 1];
        Member__c provider = [SELECT Id FROM Member__c LIMIT 1];
        Appointment_Scheduler_Configuration__c appConfiguration = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1 ];
        ApexPages.currentPage().getParameters().put('configurationId',appConfiguration.Id);
        ApexPages.currentPage().getParameters().put('serviceId',service.id);
        ApexPages.currentPage().getParameters().put('locationId',location.Id);
        ApexPages.currentPage().getParameters().put('providerId',provider.Id);
        APSD_AppointmentController obj = new APSD_AppointmentController();
        obj.startDatetimeText = '2025-07-21 15:40:00';
        obj.endDatetimeText = '2025-07-21 16:00:00';
        Test.startTest();
        obj.saveAppointment();
        Test.stopTest();
    }
}