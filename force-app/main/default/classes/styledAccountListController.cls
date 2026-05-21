public with sharing class styledAccountListController {
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccountData(){
        try {
            return [SELECT Id, Name, Description, NumberOfEmployees,Industry FROM Account WHERE Industry = 'Banking' OR Industry ='technology' OR Industry ='healthcare' LIMIT 10];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}