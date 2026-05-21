public class AccountTriggerHandler {
    
    public static void AccountTriggerBeforeInsertandupdate(list<Account> AccList){
        For(Account AccRecord : AccList){
            if(AccRecord.CopyBillingToShipping__c == True ){
                AccRecord.ShippingCity = AccRecord.BillingCity;
                AccRecord.ShippingCountry = AccRecord.BillingCountry;
                AccRecord.ShippingState = AccRecord.BillingState;
                AccRecord.ShippingPostalCode =AccRecord.BillingPostalCode;
                AccRecord.ShippingStreet = AccRecord.BillingStreet;
            }
        }
    }
    
    public static void AccountTriggerAfterInsert(List<Account> AccList){
        List<Opportunity> OppList = new list<Opportunity>();
        for(Account AccRecord : AccList){
            Opportunity Opp = new Opportunity(Name = AccRecord.Name,
                                              AccountId = AccRecord.Id,
                                              StageName = 'Prospecting',
                                              CloseDate = DATE.today().addMonths(1));
            OppList.add(Opp);
        }
        if(!OppList.isEmpty()){
            insert OppList;
        }
    }
    
    public static void AccountTriggerBeforeInsert(list<Account> AccList){
        for(Account AccRecord : AccList){
            if(AccRecord.AnnualRevenue < 1000){
                AccRecord.addError('Annual Revenue is cant\'t be less than 1000');
            }
        }
    }
    
    public static void AccountTriggerTothrowAnError(List<Account> NewAccList , List<Account> oldAccList){
        for(Account NewAccRecord : NewAccList){
            for(Account oldAccRecord : oldAccList ){
                
                if(NewAccRecord.Name != oldAccRecord.Name){
                    NewAccRecord.addError('cant\'t update Name sorry');
                }
                
            }
            
        }
    }
    
    public Static void AccountTriggerpreventsinsertion(List<Account> AccList){
        for(Account AccRecord : AccList){
            if(string.isblank(Accrecord.Industry)){
                AccRecord.adderror('can\'t save message');
            }            
        }        
    }
    
    public static void AccountTriggerPrevantionDeletion(list<Account>Acclist ){
        //Creating a set for id , set because id is unique...... 
        Set<Id> accountIds = new Set<Id>();
        
        //Accesing all Account id
        for(Account Acc : Acclist){
            accountIDs.Add(acc.Id);
        }
        
        //map<id,Account>
    }
    
    public static void AccountIndustryTypeIsUpdated(List<Account> accountList, Map<Id,Account> accountOldMap) {
        //Another Use Case 
        /*for (Account acc : accountList) {
Account oldAcc = accountOldMap.get(acc.Id);

if (acc.Industry == 'Agriculture' && acc.Type == 'Customer - Channel') {
if (acc.Ownership == 'Private' && oldAcc.Ownership != 'Private') {
acc.addError('Ownership cannot be set to Private for Agriculture + Apparel accounts.');
}
}
}*/
        
        Set<Id> accountIds = new Set<Id>();
        
        // 1. Collect Valid Account IDs
        for (Account acc : accountList) {
            Account oldAcc = accountOldMap.get(acc.Id);
            // Requirement: Industry change check
            if (acc.Industry != oldAcc.Industry) {
                accountIds.add(acc.Id);
            }
        }
        
        // 2. Check if set is not empty (Best Practice)
        if (!accountIds.isEmpty()) {
            List<Contact> contactsToUpdate = new List<Contact>();
            
            // 3. Query Contacts and Update in Memory
            for (Contact conRec : [SELECT Id, Description, Account.Industry FROM Contact WHERE AccountId IN :accountIds]) {
                conRec.Description = 'Account Industry changed to ' + conRec.Account.Industry;
                contactsToUpdate.add(conRec);
            }
            
            // 4. Perform DML outside the loop (CRITICAL)
            if (!contactsToUpdate.isEmpty()) {
                update contactsToUpdate;
            }
        }
    }
    
    public static void accountChildContactWebsiteHandel(List<Account> accountList , Map<Id,Account> accountOldMap){
        //for(Account accountRecords : accountList){
        System.debug('child Contact Website Trigger.');   
        //}
    }
    
    public static void accountChildRecordsUpdate(List<Account> accList , Map<Id,Account> accMap) {
        System.debug('function call');
        List<Id> ids = new List<Id>();
        for(Account acc : accList) {
            Account oldMap = accMap.get(acc.Id);
            if(acc.Rating != oldMap.Rating) {
                ids.add(acc.Id);
            }
        }
        if(ids != null) {
            System.debug('List not null');
            UpdateContactFuture.updateContact(ids);
        }        
    }
}