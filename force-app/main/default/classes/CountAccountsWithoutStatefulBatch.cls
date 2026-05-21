global class CountAccountsWithoutStatefulBatch implements Database.Batchable<SObject> {
    
    global Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator(
            'SELECT Id, Name FROM Account WHERE CreatedDate = LAST_N_DAYS:30'
        );
    }
    
    global void execute(Database.BatchableContext bc, List<Account> scope) {
        // Just processing the records (example)
        for (Account acc : scope) {
            acc.Name = acc.Name + ' - Processed';
        }
        update scope;
    }
    
    global void finish(Database.BatchableContext bc) {

        // TRICK → count records using same filter
        Integer totalProcessed = [SELECT COUNT() FROM Account WHERE CreatedDate = LAST_N_DAYS:30];

        System.debug('Total Accounts processed (without Stateful): ' + totalProcessed);
    }
}