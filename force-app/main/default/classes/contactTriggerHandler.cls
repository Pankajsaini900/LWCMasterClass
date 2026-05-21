public class contactTriggerHandler {
    
    public static void ContacttriggerAfterUpdate(list<Account> AccList){
        list<Contact> ConList= new list<Contact>();
        
        for(Account AccRecord : AccList){
            
        }
    }
    
    public static void ContactTriggerCheckedDoNotCall(List<Contact> Con){
        for(Contact ConRecord : Con){
            //   if(ConRecord.){}
        }
    }
    
    public static void contactWithoutParentAccount(List<Contact> contactList){
        for(Contact contactRecords : contactList){
            if(contactRecords.AccountId == null){
                contactRecords.addError('Parent Account is mandatory for new contact');
            }
        }
    }
    
    public static void sendEmailToAccountOwner(List<Contact> newList, Map<Id, Contact> oldMap){
        
        System.debug('=== Handler Started: Checking Email Changes ===');
        
        Map<Id, String> accIdToOwnerEmail = new Map<Id, String>();
        
        for(Contact c : newList){
            System.debug('Processing Contact Id: ' + c.Id);
            System.debug('Old Email: ' + oldMap.get(c.Id).Email + 
                         ' | New Email: ' + c.Email);
            
            if(c.Email != oldMap.get(c.Id).Email){
                
                System.debug('Email Changed for Contact: ' + c.Id);
                
                if(c.AccountId != null){
                    System.debug('Fetching Account Owner Email for AccountId: ' + c.AccountId);
                    
                    Account acc = [
                        SELECT Owner.Email 
                        FROM Account 
                        WHERE Id = :c.AccountId
                        LIMIT 1
                    ];
                    
                    System.debug('Owner Email Retrieved: ' + acc.Owner.Email);
                    
                    accIdToOwnerEmail.put(c.Id, acc.Owner.Email);
                } else {
                    System.debug('Contact has NO Account → Skipping');
                }
                
            } else {
                System.debug('Email NOT Changed — Skipping Contact: ' + c.Id);
            }
        }
        
        System.debug('Final Owner Email Map: ' + accIdToOwnerEmail);
        
        if(!accIdToOwnerEmail.isEmpty()){
            System.debug('=== Sending emails via Future Method ===');
            SendEmailFuture.sendEmail(new List<String>(accIdToOwnerEmail.values()));
        } else {
            System.debug('=== No Emails To Send — Exiting Handler ===');
        }
    }
    
    
    public static void createWebLeadTasks(List<Contact> newContacts) {
        
        Map<Id, Task> accountTaskMap = new Map<Id, Task>();
        
        Set<Id> accountIds = new Set<Id>();
        
        for (Contact c : newContacts) {
            if (c.LeadSource == 'Web' && c.AccountId != null) {
                accountIds.add(c.AccountId);
            }
        }
        
        if (accountIds.isEmpty()) return;
        
        Map<Id, Account> accountMap = new Map<Id, Account>(
            [SELECT Id, OwnerId FROM Account WHERE Id IN :accountIds]
        );
        
        for (Contact c : newContacts) {
            if (c.LeadSource != 'Web' || c.AccountId == null) continue;
            if (!accountTaskMap.containsKey(c.AccountId)) {
                
                Account acc = accountMap.get(c.AccountId);
                if (acc == null) continue;
                
                Task t = new Task(
                    Subject = 'Follow up on Web Lead',
                    Priority = 'High',
                    ActivityDate = Date.today().addDays(2),
                    OwnerId = acc.OwnerId,
                    WhatId = acc.Id
                );
                
                accountTaskMap.put(c.AccountId, t);
            }
        }
        
        if (!accountTaskMap.isEmpty()) {
            insert accountTaskMap.values();
        }
    }
    
    public static void updateAccountContactCount(List<Contact> contactList, Map<Id, Contact> oldMap) {
        
        Set<Id> accountIds = new Set<Id>();
        
        for (Contact c : contactList) {
            if (c.AccountId != null) {
                accountIds.add(c.AccountId);
            }
        }
        
        if (oldMap != null) {
            for (Contact oldCon : oldMap.values()) {
                if (oldCon.AccountId != null) {
                    accountIds.add(oldCon.AccountId);
                }
            }
        }
        
        if (accountIds.isEmpty()) return;
        
        Map<Id, Integer> accountContactCount = new Map<Id, Integer>();
        
        for (AggregateResult ar : [
            SELECT AccountId, COUNT(Id) total
            FROM Contact
            WHERE AccountId IN :accountIds
            AND Active__c = 'True'
            GROUP BY AccountId
        ]) {
            accountContactCount.put(
                (Id) ar.get('AccountId'),
                (Integer) ar.get('total')
            );
        }
        
        List<Account> accountsToUpdate = new List<Account>();
        
        for (Id accId : accountIds) {
            Integer countValue = accountContactCount.containsKey(accId)
                ? accountContactCount.get(accId)
                : 0;
            
            accountsToUpdate.add(new Account(
                Id = accId,
                Total_Contacts__c = countValue
            ));
        }
        
        if (!accountsToUpdate.isEmpty()) {
            update accountsToUpdate;
        }
    }
    
    public static void validateDuplicateEmails(List<Contact> conList) {
        Set<String> emailSet = new Set<String>();
        for(Contact con : conList) {
            if(con.Email != null) {
                emailSet.add(con.Email);
            }
        }
        if(emailSet.isEmpty()) return;
        
        Map<String,Contact> existingEmailMap = new Map<String,Contact>();
        for(Contact con : [SELECT Id , Email FROM Contact WHERE Email IN:emailSet]) {
            existingEmailMap.put(con.Email, con);
        }
        
        for (Contact con : conList) {
            if (existingEmailMap.containsKey(con.Email)) {
                if (con.Id == null || con.Id != existingEmailMap.get(con.Email).Id) {
                    con.addError('Bhai, ye email pehle se use ho raha hai!');
                }
            }
        }
    }
    
    public static void totalContactCount(List<Contact> conList) {
        
    }
}