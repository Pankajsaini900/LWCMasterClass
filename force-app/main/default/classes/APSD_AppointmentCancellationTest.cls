@isTest
public class APSD_AppointmentCancellationTest {

    @testSetup
    static void setupData() {
        // Create Location
        Location__c loc = new Location__c(Name = 'Test Location');
        insert loc;

        // Create Service
        Service__c serv = new Service__c(Name = 'Test Service');
        insert serv;

        // Create Appointment
        Appointment__c app = new Appointment__c(
        
            Service__c = serv.Id,
            Location__c = loc.Id,
            Appointment_Date__c = Date.today(),
            Start_Date_Time__c = DateTime.now(),
            End_Date_Time__c = DateTime.now().addMinutes(30),
            Status__c = 'Scheduled',
            Duration__c = 30,
            Notes__c = 'Initial appointment note'
        );
        insert app;
    }

    @isTest
    static void testControllerConstructorAndMethods() {
        // Get appointment record
        Appointment__c appt = [SELECT Id FROM Appointment__c LIMIT 1];

        // Set parameters
        Test.setCurrentPage(Page.APSD_AppointmentCancellation); // replace with your VF page name
        ApexPages.currentPage().getParameters().put('appointmentId', appt.Id);
        ApexPages.currentPage().getParameters().put('configurationId', 'dummyConfigId');

        Test.startTest();
        APSD_AppointmentCancellationController controller = new APSD_AppointmentCancellationController();

        // Validate constructor populated data
        System.assertNotEquals(null, controller.appointmentList);
        System.assertEquals(false, controller.showThankyouPage);
        System.assertNotEquals(null, controller.appointmentCancellationFields);
        System.assertNotEquals(null, controller.appointmentCancellationModelFields);
        System.assertEquals('Appointment__c', controller.objectName);
        System.assert(controller.serviceName != null);
        System.assert(controller.locationName != null);
        System.assert(controller.appointmentCancellationDetails != null);
        Test.stopTest();
    }

    @isTest
    static void testCancelAppointment() {
        // Get appointment
        Appointment__c appt = [SELECT Id FROM Appointment__c LIMIT 1];

        // Set parameters
        Test.setCurrentPage(Page.APSD_AppointmentCancellation); // replace with your VF page name
        ApexPages.currentPage().getParameters().put('appointmentId', appt.Id);

        Test.startTest();
        APSD_AppointmentCancellationController controller = new APSD_AppointmentCancellationController();

        // Set cancellation reason
        controller.appointmentCancellationModelDetails.Cancellation_Reason__c = 'Customer Cancelled';

        // Cancel appointment
        controller.cancelAppointment();
        Test.stopTest();

        // Verify cancellation
        Appointment__c updated = [SELECT Status__c, Cancellation_Reason__c FROM Appointment__c WHERE Id = :appt.Id];
        System.assertEquals('Cancelled', updated.Status__c);
        System.assertEquals('Customer Cancelled', updated.Cancellation_Reason__c);
    }

    @isTest
    static void testGetLocationAndServiceName() {
        Service__c service = [SELECT Id, Name FROM Service__c LIMIT 1];
        Location__c loc = [SELECT Id, Name FROM Location__c LIMIT 1];

        String serviceName = APSD_AppointmentCancellationController.getServiceName(service.Id);
        String locationName = APSD_AppointmentCancellationController.getLocationName(loc.Id);

        System.assertEquals(service.Name, serviceName);
        System.assertEquals(loc.Name, locationName);
    }

    @isTest
    static void testFieldSetMethods() {
        // This indirectly gets tested via constructor
        ApexPages.currentPage().getParameters().put('appointmentId', [SELECT Id FROM Appointment__c LIMIT 1].Id);
        APSD_AppointmentCancellationController controller = new APSD_AppointmentCancellationController();

        List<String> modelFields = controller.getAppointmentFieldSetDetailForModel();
        List<String> detailFields = controller.getAppointmentFieldSetDetail();

        System.assert(modelFields != null);
        System.assert(detailFields != null);
    }
}