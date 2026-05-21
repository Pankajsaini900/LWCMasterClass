public with sharing class DynamicObjectController {
    @AuraEnabled
    public static List<SObject> getData(String objectApiName, List<String> fieldNames, Integer recordLimit) {
        System.debug('Object API Name: ' + objectApiName);
        System.debug('Selected Fields: ' + fieldNames);
        System.debug('Record Limit: ' + recordLimit);
        
        if (String.isNotBlank(objectApiName) && 
            fieldNames != null && !fieldNames.isEmpty() && 
            recordLimit != null && recordLimit > 0) {
                
                String soql = 'SELECT ' + String.join(fieldNames, ',') +
                    ' FROM ' + objectApiName +
                    ' LIMIT ' + recordLimit;
                
                System.debug('Generated SOQL: ' + soql);
                return Database.query(soql);
            }
        return new List<SObject>();
    }
}