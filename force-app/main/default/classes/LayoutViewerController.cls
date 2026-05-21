public class LayoutViewerController {
    public String userPageLayout {get;set;}
    public Id recordId {get;set;}
    public String userObjectName {get;set;}
    public List<SectionWrapper> sections {get;set;}
    public List<String> FieldsApiName {get;set;}
    public String logoURL {get;set;}
    public List<id> recordIdsList {get;set;}
    public Map<id,List<SectionWrapper>> multipalIdsRecords {get;set;}
    public Map<Id, SObject> recordDataList {get;set;}
    public Map<String, List<SObject>> relatedListRecords {get;set;}
    public List<String> relatedListDurableId {get;set;}
    public List<String> relatedListAliasName {get;set;}
    
    // Error handling properties
    public Boolean hasError {get;set;}
    public String errorMessage {get;set;}
    public String errorType {get;set;} // 'NO_IDS', 'INVALID_LAYOUT', 'INVALID_OBJECT', 'DATA_FETCH_ERROR', 'GENERAL_ERROR'
    public List<String> errorDetails {get;set;}
    
    public LayoutViewerController() { 
        sections = new List<SectionWrapper>();
        FieldsApiName = new List<String>();
        multipalIdsRecords = new Map<Id, List<SectionWrapper>>();
        recordDataList = new Map<Id, SObject>();
        relatedListDurableId = new List<String>();
        relatedListAliasName = new List<String>();
        errorDetails = new List<String>();
        hasError = false;
        
        logoURL = 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAMwAAADACAMAAAB/Pny7AAAAtFBMVEX///8NndoAPIIAPoMANn8Al9i3xdcAOoEAIXcYUY7z9vn5+/yYpsEtUo0AOIAAMH0AM37f5eyJm7oALHsAQoXr7/RCZ5oAJHgAKXpuhq2xu8/Y4esAkdbR2eR6krWUqcQAG3Wv2vDp9/xNY5dacZ4ASotpfafF4vNSa5vBzt52v+bY6/c3otyj1O4+qt+SzOpQsuEqXpYAC3EAE3M4TIsoRYdVeaVEWZKjtc0AAG9JcKBiueOHXqo6AAAG3klEQVR4nO2ZaXfaOBSGjSQsY9e7hLfYbgADBkJKAoQh//9/jWSzOA0kkNKTmXPu86EQo+31XXSlKgoAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAvKE3un+4nxrfvYxb0JvMZ61WazZ/3D8YjUa9b13Sl3lotVs17dZU/D2atyW/Rt+9sC8w2UuR3I16v+52D+5ev2Ydw7jQXw3dTflNffux9Zb5UVtbqjEMXb9uwgVbqJe0cyMSaE+bG6qZzlvnaT9Opw+Pk8nDqHfFlAUxLxGTYJ8yRtMvL/0dxmP7AzHSTjXzh+nFY3bQRWJMhw3yfKN/ffG/M/31sZijkS7PB5eJSZ/x2P2Tpb9ndJkUqWZ+qZrLxGQ28/5o6W8ZXWgYqWb21tP0JHEPkWTwJOG77w0xhus23Ign6bHHgprl8Qf3rbfp+uGX408Gd7nyEVeIEZ7W6OhG436/P/ASObWaDcQf/aFqvBFTyjbjLNn1yI494uGQMbYdDmTDeN2XzSqf0zeDdZJG4/EwqQboVz/JJKHnYo7xboozYi7XItTcH/qlBXKCwLfYslSMHwgT27cJRp7eEOOtRJuQsFVlgcRERPQgyNwIHxM9GbNIECvGUDQLfYKXspnuBawrWjpLLr6vEPVD238RYsoXZoWBjVB2PmN8mJnfcTTNgtBunkfFT19YPg6DYh2tC5tZ6lFMjpi/yDPTQUS8dL52yEL0YM/LVNEjVggxnWJRKpHF/G4WMYKdRIqxRboOKI3EO3Kwj6NsXQx1JXmxqJXlW4LC/KxtPkvNb5ntS4L0pzWs3lAqg9jdVC5iZI4tTVOLSU3s5+Ipjyx7LQxjk2Hl8UlejZCLdyw/Nyvmx7LZkFqLWoy1qByzJMw5pIiI4I78jAv285xpjPvZNZZp7ROaGtDo/ZhpQbbuXoyH0KJ+2keOrqQBiZrhu8ZoIxcQWWRdN3thT4kUgzt19GS+c5ijfMFhncczK9ic0fJwjV0E+6BJNVZ4yXFxosgSqCbp7sUYQ+LnOhe4A6oliksYa/QwutiSYZ2McVAnNWNIhSWFGKcKPMXtIueQ7jYMd6rBdI850WkxV4V/U4yxtbHdyeK08l8j8brY962iQAcxQgIdRBUm00rhbT62iyhO65ftmhjLb2UfB7utM0MkkmL8ulpLCro4lDoeYp16sC7bWfKdYeZXGubgZkoypA51QtOTKykXvo/MRYexo5hkjJitSQLf+aeUuZw5In2ZXh0Qy9oJVRFZO1/KsFimEGPHtfEt2k0OYiyGqsG00NFOi5neXalldjwT8Dhb2A6yB1wYgZBhXJZl3rGaYkj2Y4fHmz3kEnNGKm8pTRyeFpOgphiKu5v9aKfLi6symaS5ayo8jSPEnFxRHataoJIsSNPNQlUebSr2PdTMYVSmqKhOdTI7aLslR9TJGmLcDioObvYD0e1hsNOp+fVKMY1Ns0b3KFqLbcb2qgnSRgIQydTJ3k+p5zaVSX2AtCq6udBcZycuHsUNMXxLd9+UKgHgTw4hV4ppzw89jV16VIkUEzj1tty0jHAkTJLjXHxXhyTVDsXH6Kn2rgzVG4jcQZ6MhhjjR4DN/QBJn9qflKXXijlGTPzcVcVieFdUMIpqMSuXS0sbMaPwPmWrDTcMrq5FyJTP/Y340LeUZlVx8rMeKV0ia6srRmxizVMaYoSdLcRyl/NSnHk8KlJyIk69aXamIh9dlQDajaK5a5MgxCykdMUVLqp53y8YCXFtGasqZ5Ilxb7mh1rwj6jAssAKfVaEFpWVVmxai91QKkJEI06InK0hxfj+3rnKQg4QaM+m6LEmmGihH2ha97S/GddomTcPADxaFoxSvJLziKy7ElUjwmy5lCXLAr9Ub49vxWOEMVsJW/BsuWLUwuxFxkrO7ENAqS8rjGQjaVzdI+QQKeVYDIAZW8knnuhftVudKWcuLgBm88ffhuCxl0XZ/jYi3XhZ5m3Kaocv1ZK/eZw0e1TjZPuwr+V4h0ZKoqrH86dRbuRP9dasi/5ZlpfnEoE++VzHRPB4f9srQT60ghsfmRV5l9n62Djtyc3nVORWaXX+wl2wfj+ZtU/oae/+nfyNW1o9Q+Gtz/81vdHofvSuFnht3d21W683di+J6okzHWLJ5y2/Su83uzz2pkLi9C+YxeiImtEJ489bfp03W057fvmN37VwJwyc7kfXEn+O8XBU8/ud0m3RXfe2l+WnGM12cdP+4uX/fwrj/nU2m80n/8f/ljlFr3fNbT8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAfCv/AtcymusvWhF5AAAAAElFTkSuQmCC';
        
        try {
            String idsParam = ApexPages.currentPage().getParameters().get('ids');
            userPageLayout = ApexPages.currentPage().getParameters().get('pageLayout');
            
            // Validation 1: Check if IDs parameter exists and is not blank
            if (String.isBlank(idsParam)) {
                setError('NO_IDS', 'No record IDs provided', 'The "ids" parameter is required but was not provided. Please select records from the list view and try again.');
                return;
            }
            
            // Validation 2: Check if page layout is provided
            if (String.isBlank(userPageLayout)) {
                setError('INVALID_LAYOUT', 'Page Layout not specified', 'The "pageLayout" parameter is required but was not provided. Please specify a valid page layout name.');
                return;
            }
            
            // Validation 3: Parse IDs and validate format
            recordIdsList = new List<Id>();
            List<String> invalidIds = new List<String>();
            
            for (String idStr : idsParam.split(',')) {
                idStr = idStr.trim();
                if (String.isBlank(idStr)) {
                    continue;
                }
                try {
                    recordIdsList.add((Id)idStr);
                } catch (Exception e) {
                    invalidIds.add(idStr);
                }
            }
            
            if (!invalidIds.isEmpty()) {
                setError('INVALID_OBJECT', 'Invalid Record IDs', 'The following IDs are invalid: ' + String.join(invalidIds, ', '));
                return;
            }
            
            if (recordIdsList.isEmpty()) {
                setError('NO_IDS', 'No valid record IDs found', 'No valid record IDs were found in the provided parameter.');
                return;
            }
            
            // Proceed with data retrieval
            getRecordsForMultipleids();
            
        } catch (Exception e) {
            setError('GENERAL_ERROR', 'An unexpected error occurred', 'Error: ' + e.getMessage() + ' at line ' + e.getLineNumber());
        }
    }
    
    public void getRecordsForMultipleids() {
        try {
            if (recordIdsList == null || recordIdsList.isEmpty()) {
                setError('NO_IDS', 'No records to process', 'The record ID list is empty.');
                return;
            }
            
            // Get the object type from the first ID
            Schema.SObjectType sObjectType = recordIdsList[0].getSObjectType();
            userObjectName = sObjectType.getDescribe().getName();
            
            // Validate that the object type is supported
            if (String.isBlank(userObjectName)) {
                setError('INVALID_OBJECT', 'Unable to determine object type', 'The object type could not be determined from the provided record IDs.');
                return;
            }
            
            // Retrieve the page layout metadata
            List<String> componentNameList = new List<String>{ userObjectName + '-' + userPageLayout };
                List<Metadata.Metadata> components = Metadata.Operations.retrieve(Metadata.MetadataType.Layout, componentNameList);
            
            if (components == null || components.isEmpty()) {
                setError('INVALID_LAYOUT', 'Page Layout not found', 
                         'The page layout "' + userPageLayout + '" could not be found for the object "' + userObjectName + '". ' +
                         'Please verify that the layout exists and the name is spelled correctly.');
                return;
            }
            
            Metadata.Layout layout = (Metadata.Layout) components.get(0);
            
            if (layout == null || layout.layoutSections == null || layout.layoutSections.isEmpty()) {
                setError('INVALID_LAYOUT', 'Page Layout is empty', 
                         'The page layout "' + userPageLayout + '" exists but contains no sections. Please check the layout configuration.');
                return;
            }
            
            // Get object field descriptions
            Schema.DescribeSObjectResult objDesc = Schema.getGlobalDescribe().get(userObjectName).getDescribe();
            
            if (objDesc == null) {
                setError('INVALID_OBJECT', 'Object not accessible', 
                         'The object "' + userObjectName + '" could not be described. You may not have access to this object.');
                return;
            }
            
            Map<String, Schema.SObjectField> fieldMap = objDesc.fields.getMap();
            
            // Process layout sections
            List<SectionWrapper> tempSections = new List<SectionWrapper>();
            Integer fieldCount = 0;
            
            for (Metadata.LayoutSection section : layout.layoutSections) {
                SectionWrapper wrapper = new SectionWrapper();
                wrapper.sectionLabel = section.label != null ? section.label : 'Untitled Section';
                
                if (section.layoutColumns != null) {
                    for (Metadata.LayoutColumn column : section.layoutColumns) {
                        if (column.layoutItems == null) continue;
                        
                        for (Metadata.LayoutItem item : column.layoutItems) {
                            if (String.isBlank(item.field)) continue;
                            
                            String fieldName = item.field.trim();
                            
                            if (!FieldsApiName.contains(fieldName)) {
                                if (fieldMap.containsKey(fieldName)) {
                                    Schema.DescribeFieldResult fDesc = fieldMap.get(fieldName).getDescribe();
                                    
                                    // Skip unsupported field types
                                    if (fDesc.getType() == Schema.DisplayType.ADDRESS ||
                                        fDesc.getType() == Schema.DisplayType.LOCATION ||
                                        fDesc.getType() == Schema.DisplayType.ANYTYPE) {
                                            continue;
                                        }
                                    
                                    FieldsApiName.add(fieldName);
                                    wrapper.fields.add(new FieldWrapper(fDesc.getLabel(), fieldName));
                                    fieldCount++;
                                } else {
                                    errorDetails.add('Field "' + fieldName + '" not found in object "' + userObjectName + '".');
                                }
                            }
                        }
                    }
                }
                
                if (!wrapper.fields.isEmpty()) {
                    tempSections.add(wrapper);
                }
            }
            
            if (fieldCount == 0) {
                setError('INVALID_LAYOUT', 'No fields found in layout', 
                         'The page layout "' + userPageLayout + '" does not contain any accessible fields. ' +
                         'Please verify the layout configuration and your field-level security settings.');
                return;
            }
            
            // Process related lists
            try {
                processRelatedLists(layout, userObjectName);
            } catch (Exception e) {
                errorDetails.add('Warning: Could not process related lists: ' + e.getMessage());
                // Don't fail the entire process if related lists fail
            }
            
            // Store sections for all records
            for (Id idVar : recordIdsList) {
                multipalIdsRecords.put(idVar, tempSections);
            }
            
            // Fetch field values and related data
            fetchFieldsValueOfMultiPalIds();
            
            // Get page layout related list data
            String childSOQL = buildChildSOQL();
            if (!String.isBlank(childSOQL)) {
                getPageLayoutRelatedList(childSOQL, recordIdsList);
            }
            
        } catch (Exception e) {
            setError('DATA_FETCH_ERROR', 'Error processing page layout', 
                     'An error occurred while processing the page layout: ' + e.getMessage() + ' at line ' + e.getLineNumber());
        }
    }
    
    private void processRelatedLists(Metadata.Layout layout, String objectName) {
        Map<String,String> relationshipNameByRelatedListDurableId = new Map<String,String>();
        List<String> allAlias = new List<String>();
        
        if (layout.relatedLists == null) {
            return;
        }
        
        for (MetaData.RelatedListItem rltListItem : layout.relatedLists) {
            if (rltListItem.fields != null && rltListItem.relatedList != null) {
                allAlias.addAll(rltListItem.fields);
                relationshipNameByRelatedListDurableId.put(rltListItem.relatedList, null);
                relatedListDurableId.add(rltListItem.relatedList);
            }
        }
        
        if (relationshipNameByRelatedListDurableId.isEmpty()) {
            return;
        }
        
        Map<String,String> durableIdByRelatedListName = new Map<String,String>();
        
        try {
            // Query RelatedListDefinition with required filters on reified columns
            for (RelatedListDefinition col : [SELECT RelatedListName, DurableId, RelatedListId 
                                              FROM RelatedListDefinition 
                                              WHERE ParentEntityDefinitionId = :objectName 
                                              AND DurableId != null]) {
                                                  if (relationshipNameByRelatedListDurableId.containsKey(col.RelatedListId)) {
                                                      relationshipNameByRelatedListDurableId.put(col.RelatedListId, col.RelatedListName);
                                                      durableIdByRelatedListName.put(col.RelatedListId, col.DurableId);
                                                  }
                                              }
        } catch (Exception e) {
            errorDetails.add('Warning: Could not retrieve related list definitions: ' + e.getMessage());
            return;
        }
        
        if (durableIdByRelatedListName.isEmpty()) {
            return;
        }
        
        Map<String,List<String>> soqlFieldsByRelatedDefinitionId = new Map<String,List<String>>();
        
        try {
            // Query RelatedListColumnDefinition with required filters
            for (RelatedListColumnDefinition colDefs : [SELECT DurableId, ColumnSoql, RelatedListDefinitionId
                                                        FROM RelatedListColumnDefinition 
                                                        WHERE RelatedListDefinitionId IN :durableIdByRelatedListName.values()
                                                        AND DurableId != null
                                                        AND ColumnSoql != null]) {
                                                            if (allAlias.contains(colDefs.DurableId) || colDefs.ColumnSoql != null) {
                                                                List<String> soqlFields = soqlFieldsByRelatedDefinitionId.get(colDefs.RelatedListDefinitionId);
                                                                
                                                                if (soqlFields == null) {
                                                                    soqlFields = new List<String>();
                                                                }
                                                                soqlFields.add(colDefs.ColumnSoql);
                                                                soqlFieldsByRelatedDefinitionId.put(colDefs.RelatedListDefinitionId, soqlFields);
                                                            }
                                                        }
        } catch (Exception e) {
            errorDetails.add('Warning: Could not retrieve related list columns: ' + e.getMessage());
        }
    }
    
    private String buildChildSOQL() {
        List<String> childQueries = new List<String>();
        Map<String,String> relationshipNameByRelatedListDurableId = new Map<String,String>();
        Map<String,String> durableIdByRelatedListName = new Map<String,String>();
        
        if (relatedListDurableId == null || relatedListDurableId.isEmpty()) {
            return '';
        }
        
        try {
            // Query with required filter on ParentEntityDefinitionId and DurableId
            for (RelatedListDefinition col : [SELECT RelatedListName, DurableId, RelatedListId 
                                              FROM RelatedListDefinition 
                                              WHERE ParentEntityDefinitionId = :userObjectName
                                              AND DurableId != null]) {
                                                  if (relatedListDurableId.contains(col.RelatedListId)) {
                                                      relationshipNameByRelatedListDurableId.put(col.RelatedListId, col.RelatedListName);
                                                      durableIdByRelatedListName.put(col.RelatedListId, col.DurableId);
                                                  }
                                              }
            
            Map<String,List<String>> soqlFieldsByRelatedDefinitionId = new Map<String,List<String>>();
            
            for (RelatedListColumnDefinition colDefs : [SELECT DurableId, ColumnSoql, RelatedListDefinitionId
                                                        FROM RelatedListColumnDefinition 
                                                        WHERE RelatedListDefinitionId IN :durableIdByRelatedListName.values()
                                                        AND DurableId != null
                                                        AND ColumnSoql != null]) {
                                                            List<String> soqlFields = soqlFieldsByRelatedDefinitionId.get(colDefs.RelatedListDefinitionId);
                                                            
                                                            if (soqlFields == null) {
                                                                soqlFields = new List<String>();
                                                            }
                                                            soqlFields.add(colDefs.ColumnSoql);
                                                            soqlFieldsByRelatedDefinitionId.put(colDefs.RelatedListDefinitionId, soqlFields);
                                                        }
            
            for (String relatedListName : relationshipNameByRelatedListDurableId.keySet()) {
                String durableId = durableIdByRelatedListName.get(relatedListName);
                String objectName = relationshipNameByRelatedListDurableId.get(relatedListName);
                
                if (soqlFieldsByRelatedDefinitionId.get(durableId) != null) {
                    childQueries.add('(SELECT ' + String.join(soqlFieldsByRelatedDefinitionId.get(durableId), ',') + ' FROM ' + objectName + ')');
                }
            }
        } catch (Exception e) {
            errorDetails.add('Warning: Could not build child SOQL: ' + e.getMessage());
        }
        
        return String.join(childQueries, ',');
    }
    
    public void getPageLayoutRelatedList(String childSOQL, List<Id> listOfIds) {
        try {
            if (String.isBlank(childSOQL) || listOfIds == null || listOfIds.isEmpty()) {
                return;
            }
            
            String soqlQuery = 'SELECT Id,' + childSOQL + ' FROM ' + userObjectName + ' WHERE Id IN :listOfIds';
            List<SObject> recList = Database.query(soqlQuery);
            
            for (SObject rec : recList) {
                Map<String, Object> fieldsMap = rec.getPopulatedFieldsAsMap();
                for (String fieldName : fieldsMap.keySet()) {
                    Object fieldValue = fieldsMap.get(fieldName);
                    
                    if (fieldValue instanceof List<SObject>) {
                        for (SObject child : (List<SObject>)fieldValue) {
                            System.debug('Child Record: ' + child);
                        }
                    } else {
                        System.debug(fieldName + ' => ' + fieldValue);
                    }
                }
            }
        } catch (QueryException qe) {
            errorDetails.add('Warning: Query error retrieving related lists: ' + qe.getMessage());
        } catch (Exception e) {
            errorDetails.add('Warning: Error retrieving related lists: ' + e.getMessage());
        }
    }
    
    public void fetchFieldsValueOfMultiPalIds() {
        try {
            if (multipalIdsRecords == null || multipalIdsRecords.isEmpty()) {
                setError('NO_IDS', 'No records to fetch', 'No records found to fetch field values.');
                return;
            }
            
            Set<Id> listOfIds = new Set<Id>(multipalIdsRecords.keySet());
            
            if (listOfIds.isEmpty() || FieldsApiName.isEmpty()) {
                setError('INVALID_LAYOUT', 'No fields to fetch', 'No fields were configured in the page layout.');
                return;
            }
            
            String fieldList = String.join(FieldsApiName, ',');
            String soqlQuery = 'SELECT ' + fieldList + ' FROM ' + userObjectName + ' WHERE Id IN :listOfIds';
            
            List<SObject> records = Database.query(soqlQuery);
            
            if (records == null || records.isEmpty()) {
                setError('DATA_FETCH_ERROR', 'No records found', 
                         'No records were found for the provided IDs in the ' + userObjectName + ' object.');
                return;
            }
            
            for (SObject rec : records) {
                recordDataList.put(rec.Id, rec);
            }
            
            // Verify all requested records were found
            if (recordDataList.size() < recordIdsList.size()) {
                List<Id> notFoundIds = new List<Id>();
                for (Id idVar : recordIdsList) {
                    if (!recordDataList.containsKey(idVar)) {
                        notFoundIds.add(idVar);
                    }
                }
                errorDetails.add('Warning: ' + notFoundIds.size() + ' records could not be found: ' + String.join(notFoundIds, ', '));
            }
            
        } catch (QueryException qe) {
            setError('DATA_FETCH_ERROR', 'Query error', 
                     'An error occurred while querying records: ' + qe.getMessage());
        } catch (Exception e) {
            setError('DATA_FETCH_ERROR', 'Error fetching field values', 
                     'An unexpected error occurred: ' + e.getMessage() + ' at line ' + e.getLineNumber());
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
    
    // Helper method to set error state
    private void setError(String type, String message, String details) {
        hasError = true;
        errorType = type;
        errorMessage = message;
        if (String.isNotBlank(details)) {
            errorDetails.add(details);
        }
    }
    
    // Helper method to get complete error description
    public String getCompleteErrorDescription() {
        String result = 'ERROR TYPE: ' + errorType + '\n';
        result += 'MESSAGE: ' + errorMessage + '\n';
        if (!errorDetails.isEmpty()) {
            result += 'DETAILS:\n';
            for (String detail : errorDetails) {
                result += '- ' + detail + '\n';
            }
        }
        return result;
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