public with sharing class CaseController {
    @AuraEnabled(cacheable=true)
    public static List<Case> getCaseRecords(){
        try {
            return [SELECT Id,Subject,Origin,Priority FROM Case Order BY CreatedDate LIMIT 10];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}