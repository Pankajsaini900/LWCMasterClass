public class newPageController {
    public String userPageLayout {get;set;}
    public Id recordId {get;set;}
    public String userObjectName {get;set;} // Id.getSobjectType().
    public List<SectionWrapper> sections {get;set;}
    public List<String> FieldsApiName {get;set;}
    public String logoURL {get;set;}
    public List<id> recordIdsList {get;set;}
    public Map<id,List<SectionWrapper>> multipalIdsRecords {get;set;}
    public Map<Id, SObject> recordDataList {get;set;}
    public Map<String, List<SObject>> relatedListRecords {get;set;}
    public List<String> relatedListDurableId {get;set;}
    public List<String> relatedListAliasName {get;set;}
    
    // Input -> Pagelayout - User given OR [System Detected]. 
    //  Input -> List<Id> - This will be selected by user from list view. 
    //  Output -> PDF for each record detail page. 
    //  // Schema - Run logic for reference fields. 
    //  - Standard [Field]Id, Custom Object - Field__c. 
    //  - Refrence describe Sobject Name. 
    //  - Name, CaseNumber, ContractNumber. 
    //  - Field__r.[KeyField] , Field.[KeyField]. 
    //  Field List string - keyField.
    
    public newPageController() { 
        sections = new List<SectionWrapper>();
        FieldsApiName = new List<String>();
        multipalIdsRecords = new Map<Id, List<SectionWrapper>>();
        recordDataList = new Map<Id, SObject>();
        relatedListDurableId = new List<String>();
        relatedListAliasName = new List<String>();
        //userPageLayout = 'Contact Layout';
        logoURL = 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMwAAADACAMAAAB/Pny7AAAAtFBMVEX///8NndoAPIIAPoMANn8Al9i3xdcAOoEAIXcYUY7z9vn5+/yYpsEtUo0AOIAAMH0AM37f5eyJm7oALHsAQoXr7/RCZ5oAJHgAKXpuhq2xu8/Y4esAkdbR2eR6krWUqcQAG3Wv2vDp9/xNY5dacZ4ASotpfafF4vNSa5vBzt52v+bY6/c3otyj1O4+qt+SzOpQsuEqXpYAC3EAE3M4TIsoRYdVeaVEWZKjtc0AAG9JcKBiueOHXqo6AAAG3klEQVR4nO2ZaXfaOBSGjSQsY9e7hLfYbgADBkJKAoQh//9/jWSzOA0kkNKTmXPu86EQo+31XXSlKgoAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAvKE3un+4nxrfvYxb0JvMZ61WazZ/3D8YjUa9b13Sl3lotVs17dZU/D2atyW/Rt+9sC8w2UuR3I16v+52D+5ev2Ydw7jQXw3dTflNffux9Zb5UVtbqjEMXb9uwgVbqJe0cyMSaE+bG6qZzlvnaT9Opw+Pk8nDqHfFlAUxLxGTYJ8yRtMvL/0dxmP7AzHSTjXzh+nFY3bQRWJMhw3yfKN/ffG/M/31sZijkS7PB5eJSZ/x2P2Tpb9ndJkUqWZ+qZrLxGQ28/5o6e8ZXWgYqWb21tP0JHEPkWTwJOG77w0xhus23Ign6bHHgprl8Qf3rbfp+uGX408Gd7nyEVeIEZ7W6OhG436/P/ASObWaDcQf/aFqvBFTyjbjLNn1yI494uGQMbYdDmTDeN2XzSqf0zeDdZJG4/EwqQboVz/JJKHnYo7xboozYi7XItTcH/qlBXKCwLfYslSMHwgT27cJRp7eEOOtRJuQsFVlgcRERPQgyNwIHxM9GbNIECvGUDQLfYKXspnuBawrWjpLLr6vEPVD238RYsoXZoWBjVB2PmN8mJnfcTTNgtBunkfFT19YPg6DYh2tC5tZ6lFMjpi/yDPTQUS8dL52yEL0YM/LVNEjVggxnWJRKpHF/G4WMYKdRIqxRboOKI3EO3Kwj6NsXQx1JXmxqJXlW4LC/KxtPkvNb5ntS4L0pzWs3lAqg9jdVC5iZI4tTVOLSU3s5+Ipjyx7LQxjk2Hl8UlejZCLdyw/Nyvmx7LZkFqLWoy1qByzJMw5pIiI4I78jAv285xpjPvZNZZp7ROaGtDo/ZhpQbbuXoyH0KJ+2keOrqQBiZrhu8ZoIxcQWWRdN3thT4kUgzt19GS+c5ijfMFhncczK9ic0fJwjV0E+6BJNVZ4yXFxosgSqCbp7sUYQ+LnOhe4A6oliksYa/QwutiSYZ2McVAnNWNIhSWFGKcKPMXtIueQ7jYMd6rBdI850WkxV4V/U4yxtbHdyeK08l8j8brY962iQAcxQgIdRBUm00rhbT62iyhO65ftmhjLb2UfB7utM0MkkmL8ulpLCro4lDoeYp16sC7bWfKdYeZXGubgZkoypA51QtOTKykXvo/MRYexo5hkjJitSQLf+aeUuZw5In2ZXh0Qy9oJVRFZO1/KsFimEGPHtfEt2k0OYiyGqsG00NFOi5neXalldjwT8Dhb2A6yB1wYgZBhXJZl3rGaYkj2Y4fHmz3kEnNGKm8pTRyeFpOgphiKu5v9aKfLi6symaS5ayo8jSPEnFxRHataoJIsSNPNQlUebSr2PdTMYVSmqKhOdTI7aLslR9TJGmLcDioObvYD0e1hsNOp+fVKMY1Ns0b3KFqLbcb2qgnSRgIQydTJ3k+p5zaVSX2AtCq6udBcZycuHsUNMXxLd9+UKgHgTw4hV4ppzw89jV16VIkUEzj1tty0jHAkTJLjXHxXhyTVDsXH6Kn2rgzVG4jcQZ6MhhjjR4DN/QBJn9qflKXXijlGTPzcVcVieFdUMIpqMSuXS0sbMaPwPmWrDTcMrq5FyJTP/Y340LeUZlVx8rMeKV0ia6srRmxizVMaYoSdLcRyl/NSnHk8KlJyIk69aXamIh9dlQDajaK5a5MgxCykdMUVLqp53y8YCXFtGasqZ5Ilxb7mh1rwj6jAssAKfVaEFpWVVmxai91QKkJEI06InK0hxfj+3rnKQg4QaM+m6LEmmGihH2ha97S/GddomTcPADxaFoxSvJLziKy7ElUjwmy5lCXLAr9Ub49vxWOEMVsJW/BsuWLUwuxFxkrO7ENAqS8rjGQjaVzdI+QQKeVYDIAZW8knnuhftVudKWcuLgBm88ffhuCxl0XZ/jYi3XhZ5m3Kaocv1ZK/eZw0e1TjZPuwr+V4h0ZKoqrH86dRbuRP9dasi/5ZlpfnEoE++VzHRPB4f9srQT60ghsfmRV5l9n62Djtyc3nVORWaXX+wl2wfj+ZtU/oae/+nfyNW1o9Q+Gtz/81vdHofvSuFnht3d21W683di+J6okzHWLJ5y2/Su83uzz2pkLi9C+YxeiImtEJ489bfp03W057fvmN37VwJwyc7kfXEn+O8XBU8/ud0m3RXfe2l+WnGM12cdP+4uX/fwrj/nU2m80n/8f/ljlFr3fNbT8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAfCv/AtcymusvWhF5AAAAAElFTkSuQmCC';
        String idsParam = ApexPages.currentPage().getParameters().get('ids');
        userPageLayout = ApexPages.currentPage().getParameters().get('pageLayout');
        if (!String.isBlank(idsParam)) {
            recordIdsList = new List<Id>();
            for (String idStr : idsParam.split(',')) {
                recordIdsList.add((Id)idStr.trim());
            }
        }
        if (recordIdsList != null && !recordIdsList.isEmpty()) {
            getRecordsForMultipleids();
        }
    }
    
    public void getRecordsForMultipleids() {
        if (recordIdsList == null || recordIdsList.isEmpty()) {
            return;
        }
        
        Schema.SObjectType sObjectType = recordIdsList[0].getSObjectType();
        userObjectName = sObjectType.getDescribe().getName();
        
        List<String> componentNameList = new List<String>{ userObjectName + '-' + userPageLayout };
            List<Metadata.Metadata> components = Metadata.Operations.retrieve(Metadata.MetadataType.Layout, componentNameList);
        if (components.isEmpty()){
            return;
        }
        
        Metadata.Layout layout = (Metadata.Layout) components.get(0);
        Schema.DescribeSObjectResult objDesc = Schema.getGlobalDescribe().get(userObjectName).getDescribe();
        Map<String, Schema.SObjectField> fieldMap = objDesc.fields.getMap();
        
        List<SectionWrapper> tempSections = new List<SectionWrapper>();
        for (Metadata.LayoutSection section : layout.layoutSections) {
            SectionWrapper wrapper = new SectionWrapper();
            wrapper.sectionLabel = section.label;
            
            for (Metadata.LayoutColumn column : section.layoutColumns) {
                if (column.layoutItems == null) continue;
                
                for (Metadata.LayoutItem item : column.layoutItems) {
                    if (String.isBlank(item.field)) continue;
                    
                    String fieldName = item.field.trim();
                    
                    if (!FieldsApiName.contains(fieldName)) {
                        if (fieldMap.containsKey(fieldName)) {
                            Schema.DescribeFieldResult fDesc = fieldMap.get(fieldName).getDescribe();
                            if (fDesc.getType() == Schema.DisplayType.ADDRESS ||
                                fDesc.getType() == Schema.DisplayType.LOCATION ||
                                fDesc.getType() == Schema.DisplayType.ANYTYPE) {
                                    continue;
                                }
                            FieldsApiName.add(fieldName);
                            wrapper.fields.add(new FieldWrapper(fDesc.getLabel(), fieldName));
                        }
                    }
                }
            }
            tempSections.add(wrapper);
        }
        Map<String,String> relationshipNameByRelatedListDurableId = new Map<String,String>();
        List<String> allAlias = new List<String>();
        for(MetaData.RelatedListItem rltListItem : layout.relatedLists ) {
            if(rltListItem.fields != null && rltListItem.relatedList != null){
                allAlias.addAll(rltListItem.fields);
                relationshipNameByRelatedListDurableId.put(rltListItem.relatedList,null);
                relatedListDurableId.add(rltListItem.relatedList);
            }
        }
        Map<String,String> durableIdByRelatedListName = new Map<String,String>();
        for (RelatedListDefinition col : [SELECT RelatedListName, DurableId,RelatedListId FROM RelatedListDefinition WHERE ParentEntityDefinitionId =: userObjectName AND RelatedListId IN :relationshipNameByRelatedListDurableId.keySet()]) {
            relationshipNameByRelatedListDurableId.put(col.RelatedListId,col.RelatedListName);
            durableIdByRelatedListName.put(col.RelatedListId,col.DurableId);
        }
        
        Map<String,List<String>> soqlFieldsByRelatedDefinitionId = new Map<String,List<String>>();
        for(RelatedListColumnDefinition colDefs : [ SELECT DurableId, ColumnSoql, RelatedListDefinitionId
                                                   FROM RelatedListColumnDefinition 
                                                   WHERE RelatedListDefinitionId =: durableIdByRelatedListName.values()
                                                   AND Alias IN :allAlias
                                                   AND ColumnSoql != null]){
                                                       List<String> soqlFields = soqlFieldsByRelatedDefinitionId.get(colDefs.RelatedListDefinitionId);
                                                       
                                                       if(soqlFields == null){
                                                           soqlFields = new List<String>();
                                                       }
                                                       soqlFields.add(colDefs.ColumnSoql);
                                                       
                                                       soqlFieldsByRelatedDefinitionId.put(colDefs.RelatedListDefinitionId,soqlFields);
                                                   }
        
        List<String> childQueries = new List<String>();
        for(String relatedListName : relationshipNameByRelatedListDurableId.keySet()){
            String durableId = durableIdByRelatedListName.get(relatedListName);
            String objectName = relationshipNameByRelatedListDurableId.get(relatedListName);
            if(soqlFieldsByRelatedDefinitionId.get(durableId) != null){
                childQueries.add('(SELECT ' + String.join(soqlFieldsByRelatedDefinitionId.get(durableId),',') + ' FROM ' + objectName + ')');
            }
        }
        String childSOQL = String.join(childQueries, ',');
        
        for (Id idVar : recordIdsList) {
            multipalIdsRecords.put(idVar,tempSections);
        }
        fetchFieldsValueOfMultiPalIds();
        getPageLayoutRelatedList(childSOQL, recordIdsList);
    }
    
    public void getPageLayoutRelatedList(String childSOQL, List<Id> listOfIds) {
        
        String soqlQuery = 'SELECT Id,' + childSOQL +
            ' FROM ' + userObjectName +
            ' WHERE Id IN :listOfIds';
        List<SObject> recList = Database.query(soqlQuery);
        for(SObject rec : recList){
            Map<String, Object> fieldsMap = rec.getPopulatedFieldsAsMap();
            for(String fieldName : fieldsMap.keySet()){
                Object fieldValue = fieldsMap.get(fieldName);
                
                if(fieldValue instanceOf List<SObject>){
                    for(SObject child : (List<SObject>)fieldValue){
                        System.debug('Child Record: ' + child);
                    }
                } else {
                    System.debug(fieldName + ' => ' + fieldValue);
                }
            }
        }
    }
    
    public void fetchFieldsValueOfMultiPalIds() {
        List<String> ListOfFields = new List<String>();
        if (multipalIdsRecords == null || multipalIdsRecords.isEmpty()) {
            return;
        }
        Set<Id> listOfIds = new Set<Id>(multipalIdsRecords.keySet());
        
        if (listOfIds.isEmpty() || FieldsApiName.isEmpty()){
            return;
        }
        String fieldList = String.join(FieldsApiName, ',');
        String soqlQuery = 'SELECT ' + fieldList + ' FROM ' + userObjectName + ' WHERE Id IN :listOfIds';
        List<SObject> records = Database.query(soqlQuery);
        
        for (SObject rec : records) {
            recordDataList.put(rec.Id, rec);
        }
    }
    
    public Integer handleColumn(String styleName) {
        Integer columnValue = 1;
        switch on styleName {
            when 'CustomLinks' {
                columnValue = 1;
            }    
            when 'OneColumn' {
                columnValue = 1;
            }
            when 'TwoColumnsLeftToRight' {
                columnValue = 2;
            }
            when 'TwoColumnsTopToBottom' {
                columnValue = 2;
            }
        }
        return columnValue;
    }
    
    public class SectionWrapper {
        public String sectionLabel {get;set;}
        public Metadata.LayoutSectionStyle sectionStyle {get;set;}
        public Integer columns {get;set;}
        public List<FieldWrapper> fields {get;set;}
        
        public SectionWrapper() {
            fields = new List<FieldWrapper>();
            columns = 2;
        }
    }
    
    public class FieldWrapper {
        public String name {get;set;}
        public String fieldAPIName {get;set;}
        public FieldWrapper(String name, String fieldAPIName) {
            this.name = name;
            this.fieldAPIName = fieldAPIName;
        }
    }
}