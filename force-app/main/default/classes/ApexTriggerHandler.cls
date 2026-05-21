public class ApexTriggerHandler {
   
    public Static void AccountDescriptionHandle(list<Account> AccList) {
        for(Account AccUpdate : AccList){
            AccUpdate.Description = 'Description Updating';
        }
    }
    
   /* public Static void AccountHandlerBeforeInsert(list<Account> AccList , Map<id,Account> oldMap){
        for(Account AccRecord : AccList ){
            if(AccRecord.Industry == 'Agriculture' && AccRecord.type == 'Prospect'){
                if(oldMap.get(AccRecord.id).Ownership != AccRecord.Ownership && AccRecord.Ownership == 'Private'){
                    AccRecord.addError('Can\'t Save the Record');
                }
            }
        }
        
    }*/
    
    public static void CreateOpp(list<Account> AccList) { 
        list<Opportunity> opplist = new list<Opportunity>();
        
        //for(Account)
    }
   
    public Static void CaseOrigin(list<Case> CaseList){
        for(Case CaseRecord : CaseList ){
            if(CaseRecord.Origin == 'Phone'){
                CaseRecord.Priority = 'High';
            }else{
                CaseRecord.Priority = 'Low';
            }
        }
    }
    
    public static void LeadTriggerHandler(list<Lead> LeadList) {
 
        for(lead leadRecord : LeadList){
            leadRecord.Status = 'Working-Contacted';
            if(leadRecord.Industry == 'HealthCare'){
                leadRecord.LeadSource = 'Purchased List';
                leadRecord.SICCode__c = '1100';
                leadRecord.Primary__c = 'yes';
            }
        }
    }
    
    public static void LeadTriggerHandlerAfterInsert(list<Lead> LeadList){
        
        List<Task> TaskListToInsert = new list<Task>();   
        
        for(lead leadrec : LeadList ){
            Task TaskObj = new Task();
                TaskObj.Priority = 'high';
                TaskObj.OwnerId = leadrec.OwnerId;
                TaskObj.Description = 'Follow up with the new lead';
                TaskObj.Status = 'Not Started';
                TaskObj.Subject = 'Follow Up';
                TaskObj.WhoId = leadrec.Id;
                TaskListToInsert.add(TaskObj);
        }
        
        if(!TaskListToInsert.isEmpty()){
            insert TaskListToInsert;
        }
}
    
    public Static void leadTriggerBeforeDelete(List<Lead> LeadList) {
        For(Lead LeadRecord : LeadList) {
            if(LeadRecord.Status == 'Working-Contacted'){
                LeadRecord.addError('Can\'t Delete Record');
            }            
        }
    }
    
    public Static void OpportunityTriggerBeforeUpdate(List<Opportunity> OppRecord , Map<id,Opportunity> oldMap){
        for(Opportunity opprec : OppRecord){
            if(oldMap.get(opprec.Id).StageName != opprec.StageName){
                System.debug('Stage name checked');
            }            
        }
    }
    
    public Static void OpportunityTrigger(List<Opportunity> OppRecord){
        
        List<Task> TaskListToInsert = new list<Task>();    
        
        For(Opportunity OppObj : OppRecord ){
            if(OppObj.StageName == 'Closed Won'){
                Task TaskObj = new Task();
                TaskObj.Priority = 'high';
                TaskObj.OwnerId = OppObj.OwnerId;
                TaskObj.Description = 'Please Split the Revenue amongst The Team';
                TaskObj.Status = 'Not Started';
                TaskObj.Subject = 'Split the Revenue';
                TaskObj.WhatId = OppObj.Id;
                TaskListToInsert.add(TaskObj);
            }
        }
        if(!TaskListToInsert.isEmpty()){
            insert TaskListToInsert;
        }
    }
    
    public Static void ContactTriggerHandlerBeforeInsert(list<Contact> ContList){
        for(Contact contRecord : ContList){
            if(contRecord.AccountId == NULL){
                contRecord.addError('can\'t save the data' );
            }
        }
    }
    
    
    public Static void Create_N_Number_Contact(List<Account> newList , map<id, Account> oldList){
        list<Contact> conList = new list<Contact>();
        
        for(Account AccRecord : newList){
            account oldacc = oldList.get(AccRecord.id);
               if(AccRecord.Create_N_Contact__c != NULL && AccRecord.Create_N_Contact__c != oldacc.Create_N_Contact__c ){
                    for(integer i = 0 ; i < AccRecord.Create_N_Contact__c ; i++){
                        Contact con = new Contact();
                        con.lastName = AccRecord.Name + i;
                        con.AccountId = AccRecord.Id;
                        conList.add(con);
                        System.debug('AccRecord.Create_N_Contact__c: ' + AccRecord.Create_N_Contact__c +  'oldList.Create_N_Contact__c: ' + oldacc.Create_N_Contact__c);
                    }
               }
        }
        if(conlist != NULL){
            insert conList;
        }
    }
    
    public Static Void ContactDuplictateCheckBeforeinsert(List<Contact> ConList){
        
        list<Contact> oldRecord = [SELECT id , LastName , Email , Phone FROM Contact LIMIT 50000];
       
        For(Contact ConRecord : ConList){
            for(Contact oldRec : oldRecord){
                if(ConRecord.LastName == oldRec.LastName && ConRecord.Email == oldRec.Email && ConRecord.Phone == oldRec.Phone ){
                    ConRecord.addError('Duplicate Found');
                }
            }
        }
    }
    
    
}