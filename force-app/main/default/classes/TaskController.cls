public with sharing class TaskController {
    
    @AuraEnabled(cacheable=true)
    public static List<Task> fetchTaskBySubject(String subjectName){
        try {
            return [SELECT Id, Subject, Status, Description, Priority FROM Task WHERE Subject LIKE :('%' + subjectName + '%') LIMIT 50];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}