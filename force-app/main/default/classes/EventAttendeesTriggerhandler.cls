public class EventAttendeesTriggerhandler {
    public static void sendEmailToAttendees(List<Event_Attendee__c > newEventAttendee) {
        List<String> toAddresses = new List<String>();
        Id attendee;
        Id event;
        String eventName;
        Date eventDate;
        String eventLocation;
        string attendeName;
        string attendePhone;
        string attendeEmail;
        
        for(Event_Attendee__c EventAttendeeRec : newEventAttendee) {
            attendee = EventAttendeeRec.Attendee__c;
            event = EventAttendeeRec.EventMXT__c;
        }
        
        for(Attendee__c att : [SELECT Name,Phone__c, Email__c FROM Attendee__c WHERE Id =:attendee]){
            toAddresses.add(att.Email__c);
            attendeName = att.Name;
            attendePhone = att.Phone__c;
            attendeEmail = att.Email__c;
        }
        
        for(EventMXT__c eventVar : [SELECT Id, Event_Date__c, Name__c, Location__c, Organizer__c FROM EventMXT__c WHERE Id =:event]) {
            eventName = eventVar.Name__c;
            eventDate = eventVar.Event_Date__c;
            eventLocation = eventVar.Location__c;            
        }
        
        String subject = 'Pass for the ' + eventName;
        String htmlBody = 'Dear ' + attendeName + ', <br> Thank you for registering for '+ eventName +' which will be Organized on '+ eventDate +' & will be held in '+ eventLocation + '. We are excited to have you, see you in the event';
        
		System.debug('subject ' + subject);
		System.debug('htmlBody ' + htmlBody);
        
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(toAddresses);
        mail.setSubject(subject);
        mail.setHtmlBody(htmlBody);
        
        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{ mail });
        
    } 
}