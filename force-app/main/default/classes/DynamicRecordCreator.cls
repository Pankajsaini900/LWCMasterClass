public with sharing class DynamicRecordCreator {
    public DynamicRecordCreator() { }

    @AuraEnabled(cacheable=true)
    public static List<String> getAllObjectNames() {
        Map<String, Schema.SObjectType> globalDesc = Schema.getGlobalDescribe();
        List<String> objectApiNames = new List<String>();

        for (Schema.SObjectType sobjType : globalDesc.values()) {
            Schema.DescribeSObjectResult describeResult = sobjType.getDescribe();
            objectApiNames.add(describeResult.getName());
        }

        objectApiNames.sort();
        return objectApiNames;
    }
}