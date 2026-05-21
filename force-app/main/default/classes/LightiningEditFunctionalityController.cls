public with sharing class LightiningEditFunctionalityController {
    public LightiningEditFunctionalityController() {

    }

    @AuraEnabled(Cacheable = true)
    public static List<Account> getObjectData(){
        try {
            return [SELECT Id, Name, Industry, Rating FROM Account LIMIT 100];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

    @AuraEnabled
    public static string deleteObjectData(Id rawId){
        Account accToDelete =  [SELECT Id, Name FROM Account WHERE Id =:rawId];
        try {
            delete accToDelete;
            return 'Record has deleted';
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }  
    }
}