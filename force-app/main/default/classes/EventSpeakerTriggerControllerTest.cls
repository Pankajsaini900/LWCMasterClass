@IsTest
private class EventSpeakerTriggerControllerTest {

    @IsTest
    static void testHandleDuplicateEventForSpeaker() {
        // Create mock Event__c and Speaker__c records
        EventMXT__c  mockEvent = new EventMXT__c (Name__c = 'Test Event');
        insert mockEvent;

        Speaker__c mockSpeaker = new Speaker__c(Name = 'Test Speaker');
        insert mockSpeaker;

        // Create Event_Speaker__c record to simulate new insert
        Event_Speaker__c newEventSpeaker = new Event_Speaker__c(
            EventMXT__c  = mockEvent.Id,
            Speaker__c = mockSpeaker.Id
        );

        List<Event_Speaker__c> testList = new List<Event_Speaker__c>{ newEventSpeaker };

        // Call the controller method
        Test.startTest();
        EventSpeakerTriggerController.handleDuplicateEventForSpeaker(testList);
        Test.stopTest();

        // Optionally assert results or check debug output
        System.debug('Test completed successfully.');
    }
}