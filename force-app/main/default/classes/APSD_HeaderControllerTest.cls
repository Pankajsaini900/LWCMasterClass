@isTest
public class APSD_HeaderControllerTest {

    @testSetup
    static void setupData() {
        // Create a test Appointment Scheduler Configuration
        Appointment_Scheduler_Configuration__c config = new Appointment_Scheduler_Configuration__c(
            Service_Configuration__c = 'Single',
            Available_Services__c = null, // Add actual ID if required
            Company_Logo__c = 'https://example.com/logo.png',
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
    static void testGetConfigurationInfo() {
        // Fetch inserted config
        Appointment_Scheduler_Configuration__c config = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1];

        // Instantiate controller
        APSD_HeaderController controller = new APSD_HeaderController();
        controller.configurationIdApex = config.Id;

        Test.startTest();
        APSD_HeaderController.ConfigurationWrapper result = controller.getConfigurationInfo();
        Test.stopTest();

        // Assert values
        System.assertNotEquals(null, result, 'Wrapper should not be null');
        System.assertEquals('Test Company', result.companyName, 'Company name should match');
        System.assertEquals('We Care for You', result.companyTagline, 'Tagline should match');
        System.assertEquals('https://example.com/logo.png', result.companyLogo, 'Logo URL should match');
    }
}