@isTest
public class APSD_FooterControllerTest {

    @testSetup
    static void setupTestData() {
        // Insert test Appointment Scheduler Configuration
        Appointment_Scheduler_Configuration__c config = new Appointment_Scheduler_Configuration__c(
            Service_Configuration__c = 'Single',
            Available_Services__c = null,
            Company_Logo__c = 'https://example.com/logo.png',
            Company_Name__c = 'Test Footer Company',
            Company_Tagline__c = 'Serving Excellence',
            Footer_1_Icon_Image__c = 'footer1.png',
            Footer_1_URL__c = 'https://example.com/footer1',
            Footer_2_Icon_Image__c = 'footer2.png',
            Footer_2_URL__c = 'https://example.com/footer2',
            Footer_3_Icon_Image__c = 'footer3.png',
            Footer_3_URL__c = 'https://example.com/footer3',
            Footer_Terms_Conditions__c = 'https://example.com/terms'
        );
        insert config;
    }

    @isTest
    static void testGetConfigurationInfo() {
        // Retrieve inserted test config
        Appointment_Scheduler_Configuration__c config = [
            SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1
        ];

        // Instantiate the controller and set the configurationIdApex
        APSD_FooterController controller = new APSD_FooterController();
        controller.configurationIdApex = config.Id;

        Test.startTest();
        APSD_FooterController.ConfigurationWrapper wrapper = controller.getConfigurationInfo();
        Test.stopTest();

        // Validate the result
        System.assertNotEquals(null, wrapper, 'Wrapper should not be null');
        System.assertEquals('Test Footer Company', wrapper.companyName);
        System.assertEquals('https://example.com/footer1', wrapper.footer1Url);
        System.assertEquals('footer1.png', wrapper.footer1Icon);
        System.assertEquals('https://example.com/footer2', wrapper.footer2Url);
        System.assertEquals('footer2.png', wrapper.footer2Icon);
        System.assertEquals('https://example.com/footer3', wrapper.footer3Url);
        System.assertEquals('footer3.png', wrapper.footer3Icon);
        System.assertEquals('https://example.com/terms', wrapper.termsUrl);
    }
}