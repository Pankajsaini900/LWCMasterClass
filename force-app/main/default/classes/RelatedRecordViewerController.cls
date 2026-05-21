public with sharing class RelatedRecordViewerController {
    public RelatedRecordViewerController() {

    }

    @AuraEnabled(cacheable=true)
    public static List<Contact> getRelatedContact(Id recordId , string childObjectApiName , string fieldList , String  lookupFieldApiName , String limitSize) {

        String soql = 'SELECT ' + fieldList + ' FROM ' + childObjectApiName + ' WHERE ' + lookupFieldApiName + ' =: recordId' + ' LIMIT 5';

        return database.query(soql);
    }
}