@isTest
private class APSD_UtilityTest {

    @testSetup
    static void setupData() {
        // Create dummy configuration record
        Appointment_Scheduler_Configuration__c config = new Appointment_Scheduler_Configuration__c(
            Service_Configuration__c = 'Single',
            Available_Services__c = null,
            Company_Logo__c = 'https://example.com/logo.png',
            Company_Name__c = 'Test Company',
            Company_Tagline__c = 'Your tagline here',
            Availability_Window__c = 7,
            Buffer_Period__c = 1,
            Buffer_Period_Unit__c = 'Hours',
            Slot_Display_Format__c = 'hh:mm a'
        );
        insert config;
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
        
        // Create a dummy workshift with values for each weekday
        Workshift__c workshift = new Workshift__c(
            Provider__c = provider.Id,
            Location__c = loc.Id,
            Start_Date__c = Date.today().addDays(-2),
            End_Date__c = Date.today().addDays(2),
            Monday__c = true,
            Monday_Start_Time__c = Time.newInstance(10, 0, 0, 0),
            Monday_End_Time__c = Time.newInstance(13, 0, 0, 0)
        );
        insert workshift;
    }

    @isTest
    static void testGetCustomerFields() {
        Test.startTest();
        List<String> customerFields = APSD_Utility.getCustomerFields();
        Test.stopTest();
        System.assertNotEquals(null, customerFields);
    }
    
    @isTest
    static void testGetAppointmentConfirmationScreenDetails() {
        Test.startTest() ;
        List<String> details = APSD_Utility.getAppointmentConfirmationScreenDetails();
        Test.stopTest();
        System.assertNotEquals(null, details);
    }

    @isTest
    static void testGetAppointmentDetails() {
        system.Test.startTest();
        List<String> details = APSD_Utility.getAppointmentDetails();
        Test.stopTest();
        System.assertNotEquals(null, details);
    }

    @isTest
    static void testGetWeekStartAndEndDate() {
        Date today = Date.today();
        Map<String, Date> result = APSD_Utility.getWeekStartAndEndDate(today);
        System.assertEquals(today.toStartOfWeek(), result.get('startDate'));
        System.assertEquals(today.toStartOfWeek().addDays(6), result.get('endDate'));
    }

    @isTest
    static void testIsWorking() {
        Workshift__c shift = [SELECT Monday__c FROM Workshift__c LIMIT 1];
        Boolean isWorking = APSD_Utility.isWorking('Monday', shift);
        System.assertEquals(true, isWorking);
    }

    @isTest
    static void testGetConfiguration() {
        Appointment_Scheduler_Configuration__c config = [SELECT Id FROM Appointment_Scheduler_Configuration__c LIMIT 1];
        Appointment_Scheduler_Configuration__c fetchedConfig = APSD_Utility.getConfiguration(config.Id);
        System.assertEquals(config.Id, fetchedConfig.Id);
    }

    @isTest
    static void testGetBufferMinutes() {
        Appointment_Scheduler_Configuration__c config = [SELECT Buffer_Period__c, Buffer_Period_Unit__c FROM Appointment_Scheduler_Configuration__c LIMIT 1];
        Integer bufferMinutes = APSD_Utility.getBufferMinutes(config);
        System.assertEquals(60, bufferMinutes); // 1 hour = 60 minutes
    }

    @isTest
    static void testCreateSlot() {
        Workshift__c shift = [
    SELECT 
        Id,
        
        Monday__c, Monday_Start_Time__c, Monday_End_Time__c,
        Tuesday__c, Tuesday_Start_Time__c, Tuesday_End_Time__c,
        Wednesday__c, Wednesday_Start_Time__c, Wednesday_End_Time__c,
        Thursday__c, Thursday_Start_Time__c, Thursday_End_Time__c,
        Friday__c, Friday_Start_Time__c, Friday_End_Time__c,
        Saturday__c, Saturday_Start_Time__c, Saturday_End_Time__c,
        Sunday__c, Sunday_Start_Time__c, Sunday_End_Time__c,
        Start_Date__c, End_Date__c
    FROM Workshift__c 
    LIMIT 1
];

        Date start = Date.today().toStartOfWeek();
        Date enddate = start.addDays(6);
        Decimal duration = 30;
        Datetime bufferStart = Datetime.now().addMinutes(-60);
        String format = 'hh:mm a';

        List<APSD_Slot> slots = APSD_Utility.createSlot(start, enddate, new List<Workshift__c>{shift}, duration, bufferStart, format);
        System.assertEquals(0, slots.size());
    }

    @isTest
    static void testGetCalendarTitle() {
        Datetime startDate = Date.today().toStartOfWeek();
        Datetime endDate = startDate.addDays(6);

        String title = APSD_Utility.getCalendarTitle(startDate, endDate);
        System.assert(title.contains(startDate.format('MMMM')));
    }
}