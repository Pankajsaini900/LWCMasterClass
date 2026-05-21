global class DeleteTaskOlderThanOneYearBatch implements Database.Batchable<SObject>, Database.Stateful {

    global Integer totalDeleted = 0;
    
    global Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator(
            'SELECT Id FROM Task WHERE CreatedDate < LAST_N_YEARS:1 AND Status = \'Completed\''
        );
    }
    
    global void execute(Database.BatchableContext bc, List<SObject> scope) {
        try {
            delete scope;
            totalDeleted += scope.size();
        } catch (DmlException e) {
            System.debug('Error deleting tasks: ' + e.getMessage());
        }
    }
    
    global void finish(Database.BatchableContext bc) {
        System.debug('Batch Completed Successfully! Total Tasks Deleted = ' + totalDeleted);
    }
}