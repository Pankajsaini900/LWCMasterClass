public with sharing class EmployeeRecordDataTableController {
    @AuraEnabled(cacheable=true)
    public static List<Employee_Record__c> getEmployeeRecords(){
        return [SELECT Id,Age__c,Completed_Tasks__c,Date_of_Joining__c,Email__c,
                    Employee_Description__c,Employee_Name__c,Employee_Status__c,
                    Is_Active__c,Phone_Number__c,Salary__c,Progress_Auto__c,Skills__c,Manager__c,Manager__r.Name
                FROM Employee_Record__c];
    }
}