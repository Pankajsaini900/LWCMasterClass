public with sharing class AccountController {
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccountList() {
        return [SELECT Id, Name, Type, Phone, AnnualRevenue, Website, Industry, AccountNumber, NumberOfEmployees,Rating FROM Account ORDER BY AnnualRevenue DESC];
    }


    @AuraEnabled(cacheable=true)
    public static List<Account> getAccountForProgressBar() {
        return [SELECT Id,Name,Website,Industry,Win_Ratio__c,AccountNumber , BillingStreet FROM Account WHERE Win_Ratio__c != NULL];
    }
}