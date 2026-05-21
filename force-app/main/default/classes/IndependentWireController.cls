public with sharing class IndependentWireController {

    @AuraEnabled(cacheable=true)
    public static List<Task> fetchTaskRecord(){
        try {
            return [SELECT Id,Subject, Description ,CallObject FROM Task LIMIT 10];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled(cacheable=true)
    public static List<Case> fetchCaseRecord(){
        try {
            return [SELECT Id, Origin, Type, Status, Priority FROM Case LIMIT 10];            
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}