public class OpportunityTriggerHandeler {
    
    public static void OpportunityTriggerBeforeInsertAndUpdate(List<Opportunity> Opplist){
        for(opportunity OppRecord : Opplist ){
            if( OppRecord.Amount >= 50000 ){
                OppRecord.Discount__c = 10 ;
                oppRecord.Discounted_Amount__c = OppRecord.Amount * 0.1;
            }
        }
    }
    
    public static void OpportunityTriggerBeforeInsert(list<Opportunity> OppList){
        for(Opportunity OppRecord : OppList){
            if(OppRecord.Amount != NULL && OppRecord.Amount >= 100000 && OppRecord.Amount <= 500000){
                OppRecord.Description = 'Hot Opportunity';
            }
        }
    }
    
    public static void OpportunityTriggerAfterInsert(List<Opportunity> Opplist){
        List<Account> AccList = new List<Account>();
        for(Opportunity OppRecord : Opplist){
            if(OppRecord.Amount != NULL && OppRecord.AccountId != NULL){
                Account acc = new Account(Id = OppRecord.AccountId, 
                                          Latest_Opportunity_Amount__c = OppRecord.Amount);
                AccList.add(acc);
            }
        }
        if(!AccList.isEmpty()){
            update AccList;
        }
    }
    
    public Static void OpportunityTriggerUpdateStageName(list<Opportunity> OppList){
        for(Opportunity OppRecord : OppList){
            if(OppRecord.Amount > 50000){
                OppRecord.StageName = 'Perception Analysis';
            }
        }
    }   
    
    public Static void OpportunityTriggerBeforeDelete(List<Opportunity> OppList){
        For(Opportunity OppRecord : OppList){
            if(OppRecord.StageName == 'Closed Won'){
                System.debug('hiii');
                //OppRecord.AddError('can\'t Delete Opportunity');
            }            
        }
    }
    
    public static void opportunityStageNameChanged(list<Opportunity> newOppList , Map<Id , Opportunity> oldOppMap){
        for(Opportunity newOppRecords : newOppList){
            if(oldOppMap.get(newOppRecords.Id).StageName != newOppRecords.StageName){
                newOppRecords.Amount = newOppRecords.Probability * newOppRecords.ExpectedRevenue; 
            }
        }
    }
    
    public static void investigateWhyOppDelete(List<Opportunity> oppOldRecords){
        List<Task> listOfTask = new List<Task>();
        
        for(Opportunity oppRecord : oppOldRecords){
            Task newTask = new Task();
            newTask.Description = 'Please Investegate why the opportunity deleted';
            newTask.Priority = 'high';
            newTask.OwnerId = oppRecord.Account.OwnerId;
            newTask.Status = 'Not Started';
            newTask.Subject = 'Follow Up';
            newTask.WhatId = oppRecord.Id;
            listOfTask.add(newTask);
        }
        if(!listOfTask.isEmpty()){
            insert listOfTask;
        }
    }
    
    public static void updateRelatedAccountRatting(List<Opportunity> newOppList) {
        
        Set<Id> accountIds = new Set<Id>();
        for(Opportunity opp : newOppList){
            if(
                opp.StageName == 'Prospecting' &&
                opp.Amount != null &&
                opp.Amount > 100000 &&
                opp.AccountId != null
            ){
                accountIds.add(opp.AccountId);
            }
        }
        
        if(accountIds.isEmpty()) return;
        
        List<Account> accList = [SELECT Id, Rating FROM Account WHERE Id IN :accountIds];
        
        List<Account> accountsToUpdate = new List<Account>();
        
        for(Account acc : accList){
            if(acc.Rating != 'Hot') { 
                acc.Rating = 'Hot';
                accountsToUpdate.add(acc);
            }
        }
        if(!accountsToUpdate.isEmpty()) {
            update accountsToUpdate;
        }
    }
    
    public static void createTaskForOpportunity(List<Opportunity> newOppList) {
        List<Task> tasksToInsert = new List<Task>();
        
        for(Opportunity opp : newOppList) {
            Task t = new Task(
                Subject = 'Follow up',
                WhatId = opp.Id,
                Status = 'Not Started'
            );
            tasksToInsert.add(t);
        }
        
        if(!tasksToInsert.isEmpty()) {
            insert tasksToInsert;
        }    
    }
    
    public static void billingSystemCallout(List<Opportunity> newData , Map<Id,Opportunity> oldOppMap) {
        set<Id> ids = new set<id>();
        
        for(Opportunity newRec : newData) {
         	Opportunity oldRecMap = oldOppMap.get(newRec.Id);
            
            if(newRec.StageName != null && newRec.StageName != oldRecMap.StageName && newRec.StageName == 'Closed Won') {
                ids.add(newRec.Id);
            }
        }
        
        if(!ids.isEmpty()) {
            OpportunityTriggerHandelerHelper.calloutBillingSystem(ids);
        }
    }
}