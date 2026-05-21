@isTest
public class APSD_AppointmentDetailTest {
    
    /*static Id configId;
static Id appointmentId;*/
    
    @testSetup
    static void setupData() {
        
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
        
        Appointment__c appointment = new Appointment__c();
        appointment.Service__c = service.Id;
        appointment.Location__c = location.Id;
        appointment.Appointment_Date__c = Date.today();
        appointment.Start_Date_Time__c = Datetime.now();
        appointment.End_Date_Time__c = Datetime.now().addMinutes(30);
        appointment.Status__c = 'Scheduled';
        appointment.Duration__c = 30;
        appointment.Notes__c = 'Test Notes';
        INSERT appointment;
        
   

    }
    
    @isTest
    static void testAppointmentDetailController() {
        
        Appointment__c appointment = [SELECT Id FROM Appointment__c LIMIT 1];
        Appointment_Scheduler_Configuration__c appConfiguration = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1 ];
        ApexPages.currentPage().getParameters().put('configurationId',appConfiguration.Id);
        ApexPages.currentPage().getParameters().put('appointmentId',appointment.Id);
        
        Test.startTest();
        APSD_AppointmentDetailController controller = new APSD_AppointmentDetailController();
        Test.stopTest();
        
        
    
        
        // Now perform assertions
        System.assertNotEquals(null, controller.companyName, 'Company name should be populated');
        System.assertEquals('Appointment__c', controller.objectName, 'Object name should be Appointment__c');
        System.assertNotEquals(null, controller.fields, 'Field list should not be null');
        System.assertNotEquals(null, controller.appointment, 'Appointment should be retrieved');
        
    }
}