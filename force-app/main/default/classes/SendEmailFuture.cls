public class SendEmailFuture {
    
    @future
    public static void sendEmail(List<String> emails){
        
        System.debug('=== Future Method Started ===');
        System.debug('Email List Received: ' + emails);

        List<Messaging.SingleEmailMessage> emailList = new List<Messaging.SingleEmailMessage>();
        
        for(String e : emails){
            System.debug('Preparing Email For: ' + e);

            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
            mail.setToAddresses(new String[]{ e });
            mail.setSubject('Contact Email Updated');
            mail.setPlainTextBody('A contact email has been updated.');
            
            emailList.add(mail);
        }

        System.debug('Final Email Message List Size: ' + emailList.size());

        try{
            Messaging.sendEmail(emailList, false);
            System.debug('Email Sent Successfully to: ' + emails);
        }catch(Exception ex){
            System.debug('ERROR While Sending Email: ' + ex.getMessage());
        }
    }
}