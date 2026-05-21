public class caseTriggerHandler {
    
    public static void CaseTriggerAfterInsert(List<Case> CaseList){
        List<Account> Acclist = new List<Account>();
        
        for(Case CaseRecord : CaseList){
            Account Acc = new Account();
            acc.Id = CaseRecord.AccountId;
            acc.Latest_Case_Number__c = CaseRecord.CaseNumber;
			Acclist.add(acc);            
        }
        update Acclist;
    }
		
    public static void caseTriggerBeforeInsert(List<Case>caseList){
        
    }
}