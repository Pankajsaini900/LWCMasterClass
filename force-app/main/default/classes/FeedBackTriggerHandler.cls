public class FeedBackTriggerHandler {
    public static void feedbackTriggerAfterInsert(List<Feedback__c> feedbackList) {
        /*List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();

        for (Feedback__c feedbackRecord : feedbackList) {
            if (feedbackRecord.Attendee__r != null && feedbackRecord.Attendee__r.Email__c != null) {
                system.debug('true'+ emails);
                Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();

                email.setToAddresses(new String[] {feedbackRecord.Attendee__r.Email__c});
                String emailSubject = 'Thank You for Your Valuable Feedback!';
                email.setSubject(emailSubject);
                String senderName = 'Event Management Team';
                email.setSenderDisplayName(senderName);
                String content = 'We wanted to express our sincere gratitude for taking the time to provide feedback on your experience at ' + feedbackRecord.Event__r.Name + '.<br><br>' +
                                 'Your feedback will help us tailor future events to better meet your needs and expectations.<br><br>' +
                                 'Thank you again for your participation and support.<br><br>' +
                                 'Sincerely,<br>' +
                                 feedbackRecord.Event__r.Name + ' Team';
                email.setHtmlBody(content);
                emails.add(email);
            }
        }

        // Send the emails
        if (!emails.isEmpty()) {
            Messaging.sendEmail(emails);
            
        }*/
    }
}