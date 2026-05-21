global class UpdateOpportunityStageNameBatch implements Database.Batchable<sObject> , Database.stateful {
    
	global Integer totalUpdatedRecords = 0;
    
    global Database.QueryLocator start(database.BatchableContext bc) {
		return Database.getQueryLocator(
        	'SELECT Id, Amount, StageName FROM Opportunity WHERE Amount > 50000'
        );
    }
    
    global void execute(database.BatchableContext bc , List<Opportunity> scope) {
        List<Opportunity> oppList = new List<Opportunity>();
        try{
            for(Opportunity oppRecords : (List<Opportunity>) scope) {
                if(oppRecords.Amount > 200000) {
                    oppRecords.StageName = 'Closed Won';
                    oppList.add(oppRecords);
                    totalUpdatedRecords++;
                }else if(oppRecords.Amount > 50000) {
                    oppRecords.StageName = 'Negotiation/Review';
                    oppList.add(oppRecords);
                    totalUpdatedRecords++;
                }
            }
            
            if (!oppList.isEmpty()) {
                update oppList;
            }
        }catch(DmlException e) {
            System.debug('Something Went Wrong error:- ' + e.getmessage());
        }
    }
    
    global void finish(database.batchableContext bc) {
        System.debug('Batch finished Total number of updated records is: ' + totalUpdatedRecords);
    }
    
}