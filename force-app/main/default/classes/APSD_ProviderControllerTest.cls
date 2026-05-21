@isTest
public class APSD_ProviderControllerTest {
    
    @testSetup
    static void setupData() {
        // Create a Service
        Service__c service = new Service__c(
            Name = 'Test Service',
            Duration__c = 30.00,
            Description__c = 'Test Description',
            Status__c = 'Active'
        );
        insert service;
        
        // Create a Location
        Location__c loc = new Location__c(Name = 'Test Location');
        insert loc;
        
        // Create a Member (Provider)
        Member__c provider = new Member__c(
            Name = 'Dr. John Doe',
            Last_Name__c = 'Doe',
            Experience__c = 5,
            Skills__c = 'Surgery;Pediatrics'
        );
        insert provider;
        
        // Create a Service_Provider relationship
        Service_Provider__c sp = new Service_Provider__c(
            Provider__c = provider.Id,
            Service__c = service.Id
        );
        insert sp;
        
        // Create a Workshift to associate provider and location
        // Create a Workshift to associate provider and location
        Workshift__c shift = new Workshift__c(
            Provider__c = provider.Id,
            Location__c = loc.Id,
            Friday__c = true,
            Friday_Start_Time__c = Time.newInstance(12, 0, 0, 0), // 12:00 PM
            Friday_End_Time__c = Time.newInstance(13, 0, 0, 0)     // 1:00 PM
        );
        insert shift;
        
        
        // Create the Appointment Scheduler Configuration
        Appointment_Scheduler_Configuration__c config = new Appointment_Scheduler_Configuration__c(
            Provider_Configuration__c = 'Single',
            Available_Providers__c = provider.Id,
            Company_Name__c = 'Test Company'
        );
        insert config;
    }
    
    @isTest
    static void testConstructorAndInit() {
        Appointment_Scheduler_Configuration__c config = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1];
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];
        Location__c loc = [SELECT Id FROM Location__c LIMIT 1];
        Member__c provider = [SELECT Id FROM Member__c LIMIT 1];
        
        // Set parameters
        ApexPages.currentPage().getParameters().put('configurationId', config.Id);
        ApexPages.currentPage().getParameters().put('serviceId', service.Id);
        ApexPages.currentPage().getParameters().put('locationId', loc.Id);
        
        Test.startTest();
        APSD_ProviderController controller = new APSD_ProviderController();
        PageReference redirect = controller.init();
        Test.stopTest();
        
        System.assertEquals('Test Company', controller.companyName);
        System.assertEquals(1, controller.providersToShow.size());
        System.assertNotEquals(null, redirect, 'Should redirect when only one provider is available.');
    }
    
    @isTest
    static void testGoNext() {
        Appointment_Scheduler_Configuration__c config = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1];
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];
        Location__c loc = [SELECT Id FROM Location__c LIMIT 1];
        Member__c provider = [SELECT Id FROM Member__c LIMIT 1];
        
        ApexPages.currentPage().getParameters().put('configurationId', config.Id);
        ApexPages.currentPage().getParameters().put('serviceId', service.Id);
        ApexPages.currentPage().getParameters().put('locationId', loc.Id);
        
        APSD_ProviderController controller = new APSD_ProviderController();
        controller.selectedProviderId = provider.Id;
        
        Test.startTest();
        PageReference nextPage = controller.goNext();
        Test.stopTest();
        
        System.assertNotEquals(null, nextPage);
        System.assert(nextPage.getUrl().contains('providerId=' + provider.Id), 'URL should contain the selected provider Id');
    }
    
    @isTest
    static void testGetProviders() {
        Appointment_Scheduler_Configuration__c config = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1];
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];
        Location__c loc = [SELECT Id FROM Location__c LIMIT 1];
        
        ApexPages.currentPage().getParameters().put('configurationId', config.Id);
        ApexPages.currentPage().getParameters().put('serviceId', service.Id);
        ApexPages.currentPage().getParameters().put('locationId', loc.Id);
        
        APSD_ProviderController controller = new APSD_ProviderController();
        
        Test.startTest();
        List<APSD_ProviderController.ProviderWrapper> providers = controller.getProviders();
        Test.stopTest();
        
        System.assert(providers.size() > 0, 'At least one provider should be returned');
        System.assertNotEquals(null, providers[0].name, 'Provider name should not be null');
    }
}