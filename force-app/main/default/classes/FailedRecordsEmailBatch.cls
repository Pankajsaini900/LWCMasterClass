global class FailedRecordsEmailBatch implements Database.Batchable<SObject> {

    global Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator(
            'SELECT Id, Name FROM Account WHERE Name LIKE \'Test%\' '
        );
    }

    global void execute(Database.BatchableContext bc, List<Account> scope) {

        try {
            for (Account acc : scope) {
                acc.Name = acc.Name + ' - Updated';
            }
            update scope;

        } catch (DmlException e) {

            for (Account acc : scope) {
                // Logging failed records WITHOUT Stateful
                Batch_Error_Log__c log = new Batch_Error_Log__c(
                    RecordId__c = acc.Id,
                    ErrorMessage__c = e.getMessage(),
                    BatchName__c = 'FailedRecordsEmailBatch'
                );
                insert log;
            }
        }
    }

    global void finish(Database.BatchableContext bc) {

        // Fetch all failed logs for this batch
        List<Batch_Error_Log__c> logs = [
            SELECT RecordId__c, ErrorMessage__c 
            FROM Batch_Error_Log__c 
            WHERE BatchName__c = 'FailedRecordsEmailBatch'
        ];

        // Build email body
        String emailBody = 'Total Failed Records: ' + logs.size() + '\n\n';

        for (Batch_Error_Log__c log : logs) {
            emailBody += 'Record Id: ' + log.RecordId__c + 
                         ' | Error: ' + log.ErrorMessage__c + '\n';
        }

        // Send email
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(new String[] { 'pankaj900saini@gmail.com' });
        mail.setSubject('Batch Failed Records Report');
        mail.setPlainTextBody(emailBody);

        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });

        System.debug('Email Sent Successfully!');
    }
}