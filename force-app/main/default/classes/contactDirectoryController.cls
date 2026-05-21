public with sharing class contactDirectoryController {
    @AuraEnabled(cacheable=true)
    public static List<Contact> fetchContact(){
        try {
            return [SELECT Id, Name, Email, Phone, DoNotCall FROM Contact LIMIT 20];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}