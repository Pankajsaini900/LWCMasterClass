global class UpdateNullEmailContactsBatch implements Database.Batchable<SObject> {

    global Database.QueryLocator start(Database.BatchableContext bc) {
        // Bring only contacts with null email
        return Database.getQueryLocator(
            'SELECT Id, Email FROM Contact WHERE Email = NULL'
        );
    }

    global void execute(Database.BatchableContext bc, List<Contact> scope) {
        for (Contact con : scope) {
            con.Email = 'unknown@test.com';
        }
        update scope;   // bulk-safe
    }

    global void finish(Database.BatchableContext bc) {
        System.debug('Batch Completed Successfully!');
    }
}