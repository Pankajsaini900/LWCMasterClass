public class EventSpeakerTriggerController {
    
    public static void handleDuplicateEventForSpeaker(List<Event_Speaker__c> newEventSpeakers) {
        System.debug('New Event Speaker Records: ' + newEventSpeakers);
        Set<Id> eventIds = new Set<Id>();
        Set<Id> speakerIds = new Set<Id>();

        for (Event_Speaker__c es : newEventSpeakers) {
            if (es.EventMXT__c != null && es.Speaker__c != null) {
                eventIds.add(es.EventMXT__c);
                speakerIds.add(es.Speaker__c);
            }
        }
        for(Id ids : eventIds) {
            System.debug('ids: ' + ids);
        }
        
        for(Id ids : speakerIds) {
            System.debug('ids: ' + ids);
        }
    }
}