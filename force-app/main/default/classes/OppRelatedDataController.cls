public with sharing class OppRelatedDataController {

    @AuraEnabled(cacheable=true)
    public static List<Account> searchAccountName(String accountName) {
        return [
            SELECT Name
            FROM Account
            WHERE Name LIKE :('%' + accountName + '%')
            LIMIT 10
        ];
    }

    @AuraEnabled(cacheable=true)
    public static RelatedDataWrapper findRelatedData(String accountName) {

        RelatedDataWrapper wrap = new RelatedDataWrapper();

        Account acc = [
            SELECT Id 
            FROM Account 
            WHERE Name = :accountName 
            LIMIT 1
        ];

        if(acc != null){
            wrap.relatedContact = [
                SELECT Id, Name, Email, Phone 
                FROM Contact 
                WHERE AccountId = :acc.Id
            ];

            wrap.relatedCase = [
                SELECT Id, CaseNumber, Status 
                FROM Case 
                WHERE AccountId = :acc.Id
            ];

            wrap.relatedOpportunity = [
                SELECT Id, Name, StageName, Amount 
                FROM Opportunity 
                WHERE AccountId = :acc.Id
            ];
        }
        return wrap;
    }

    public class RelatedDataWrapper {
        @AuraEnabled public List<Contact> relatedContact;
        @AuraEnabled public List<Case> relatedCase;
        @AuraEnabled public List<Opportunity> relatedOpportunity;
    }
}