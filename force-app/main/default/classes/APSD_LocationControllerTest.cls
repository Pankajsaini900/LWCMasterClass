@isTest
public class APSD_LocationControllerTest {

    @testSetup
    static void setupData() {
        // Create Location
        Location__c loc = new Location__c(
            Name = 'Test Location'
            
        );
        insert loc;

        // Create Service
        Service__c service = new Service__c(
            Name = 'Test Service',
            Duration__c = 30.00,
            Description__c = 'Test Description',
            Status__c = 'Active'
        );
        insert service;

        // Create Appointment Scheduler Configuration
        Appointment_Scheduler_Configuration__c config = new Appointment_Scheduler_Configuration__c(
            Service_Configuration__c = 'Single',
            Available_Services__c = service.Id,
            Location_Configuration__c = 'Single',
            Available_Location__c = loc.Id,
            Company_Logo__c = 'https://logo.url',
            Company_Name__c = 'Test Company',
            Company_Tagline__c = 'We Care for You',
            Footer_1_Icon_Image__c = 'icon1.png',
            Footer_1_URL__c = 'https://test.com/1',
            Footer_2_Icon_Image__c = 'icon2.png',
            Footer_2_URL__c = 'https://test.com/2',
            Footer_3_Icon_Image__c = 'icon3.png',
            Footer_3_URL__c = 'https://test.com/3',
            Footer_Terms_Conditions__c = 'https://test.com/terms'
        );
        insert config;
    }

    @isTest
    static void testConstructorAndInit() {
        Appointment_Scheduler_Configuration__c config = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1];
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];

        ApexPages.currentPage().getParameters().put('configurationId', config.Id);
        ApexPages.currentPage().getParameters().put('serviceId', service.Id);

        Test.startTest();
        APSD_LocationController controller = new APSD_LocationController();
        PageReference result = controller.init();
        Test.stopTest();

        System.assertEquals('Test Company', controller.companyName, 'Company name should be set from config');
        System.assertEquals(1, controller.locationToShow.size(), 'Should load one available location');
        System.assertNotEquals(null, result, 'Should redirect if one location');
    }

    @isTest
    static void testGoNext() {
        Appointment_Scheduler_Configuration__c config = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1];
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];
        Location__c loc = [SELECT Id FROM Location__c LIMIT 1];

        ApexPages.currentPage().getParameters().put('configurationId', config.Id);
        ApexPages.currentPage().getParameters().put('serviceId', service.Id);

        APSD_LocationController controller = new APSD_LocationController();
        controller.selectedLocationId = loc.Id;

        Test.startTest();
        PageReference nextPage = controller.goNext();
        Test.stopTest();

        System.assertNotEquals(null, nextPage, 'Page reference should not be null');
        System.assert(nextPage.getUrl().contains('locationId=' + loc.Id), 'URL must contain selected location ID');
    }

    @isTest
    static void testGetLocations() {
        Appointment_Scheduler_Configuration__c config = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1];
        Service__c service = [SELECT Id FROM Service__c LIMIT 1];

        ApexPages.currentPage().getParameters().put('configurationId', config.Id);
        ApexPages.currentPage().getParameters().put('serviceId', service.Id);

        APSD_LocationController controller = new APSD_LocationController();

        Test.startTest();
        List<APSD_LocationController.LocationWrapper> locations = controller.getLocations();
        Test.stopTest();

        System.assert(locations.size() > 0, 'At least one location should be returned');
        System.assertNotEquals(null, locations[0].name, 'Location name should not be null');
        System.assertNotEquals('', locations[0].address, 'Address should be available');
    }
}