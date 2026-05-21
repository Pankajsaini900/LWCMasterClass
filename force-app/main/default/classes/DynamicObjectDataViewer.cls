public class DynamicObjectDataViewer {
    
    @AuraEnabled(cacheable=true)
    public static list<Account> getAccount(){
        return [SELECT Id, AccountNumber, Type, Name, Rating FROM Account LIMIT 10];
    }
    
    public static list<Case> getCase(){
        return [SELECT Id, Type, Status, Reason, Origin, Subject, Priority FROM Case  LIMIT 10];
    }
    
    public static list<Opportunity> getOpportunity(){
        return [SELECT Id, Name, StageName, Amount, CloseDate, Type FROM Opportunity LIMIT 10];
    }
    
    public static list<Contact> getContact(){
        return [SELECT Id, Name, Phone, Email, Title, Birthdate FROM Contact LIMIT 10];
    }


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