public with sharing class RelatedListController {
    
    public String recordId { get; set; }
    public String objectName { get; set; }
    public List<RelatedListWrapper> relatedLists { get; set; }
    public String debugInfo { get; set; }
    
    // Explicit mapping for common standard related list metadata names
    private static final Map<String, String> STANDARD_REL_MAPPING = new Map<String, String>{
        'RelatedContactList' => 'Contacts',
        'RelatedOpportunityList' => 'Opportunities',
        'RelatedCaseList' => 'Cases',
        'RelatedActivityList' => 'OpenActivities',
        'RelatedHistoryList' => 'ActivityHistories',
        'RelatedNoteList' => 'Notes',
        'RelatedContentNoteList' => 'ContentNotes',
        'RelatedProcessHistoryList' => 'ProcessSteps'
    };

    public RelatedListController() {
        recordId = '001dM00002RTn3GQAT'; 
        relatedLists = new List<RelatedListWrapper>();
        debugInfo = '';
        init();
    }
    
    public void init() {
        try {
            Id myId = (Id)recordId;
            objectName = myId.getSObjectType().getDescribe().getName();
            debugInfo += 'Object identified: ' + objectName + '\n';
            
            List<String> layoutNames = new List<String>{
                objectName + '-' + objectName + ' Layout',
                objectName + '-Account Layout',
                'Account-Account Layout'
            };
            
            List<Metadata.Metadata> components = Metadata.Operations.retrieve(Metadata.MetadataType.Layout, layoutNames);
            Set<String> processedRelNames = new Set<String>();

            if (!components.isEmpty()) {
                for (Metadata.Metadata comp : components) {
                    Metadata.Layout layout = (Metadata.Layout)comp;
                    debugInfo += 'Processing Layout: ' + layout.fullName + '\n';
                    processLayout(layout, processedRelNames);
                }
            } else {
                debugInfo += 'No layout metadata found.\n';
            }
            
        } catch (Exception e) {
            String errorMsg = 'Error in init: ' + e.getMessage() + '\n' + e.getStackTraceString();
            debugInfo += errorMsg + '\n';
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, errorMsg));
        }
    }
    
    private void processLayout(Metadata.Layout layout, Set<String> processedRelNames) {
        if (layout.relatedLists == null) return;
        
        Schema.DescribeSObjectResult describe = Schema.getGlobalDescribe().get(objectName).getDescribe();
        
        // Map relationship names and object names to a list of relationships to handle ambiguity
        Map<String, List<Schema.ChildRelationship>> relNameMap = new Map<String, List<Schema.ChildRelationship>>();
        Map<String, List<Schema.ChildRelationship>> objNameMap = new Map<String, List<Schema.ChildRelationship>>();
        
        for (Schema.ChildRelationship cr : describe.getChildRelationships()) {
            String relName = cr.getRelationshipName();
            String childObj = cr.getChildSObject().getDescribe().getName();
            
            if (relName != null) {
                String key = relName.toLowerCase();
                if (!relNameMap.containsKey(key)) relNameMap.put(key, new List<Schema.ChildRelationship>());
                relNameMap.get(key).add(cr);
            }
            
            String objKey = childObj.toLowerCase();
            if (!objNameMap.containsKey(objKey)) objNameMap.put(objKey, new List<Schema.ChildRelationship>());
            objNameMap.get(objKey).add(cr);
        }

        for (Metadata.RelatedListItem item : layout.relatedLists) {
            String metaRelName = item.relatedList;
            if (processedRelNames.contains(metaRelName)) continue;
            processedRelNames.add(metaRelName);

            debugInfo += 'Checking Meta RelatedList: ' + metaRelName + '\n';
            
            Schema.ChildRelationship selectedCr = null;
            
            // 1. Check explicit mapping
            if (STANDARD_REL_MAPPING.containsKey(metaRelName)) {
                String relToFind = STANDARD_REL_MAPPING.get(metaRelName).toLowerCase();
                if (relNameMap.containsKey(relToFind)) {
                    selectedCr = relNameMap.get(relToFind)[0];
                }
            }
            
            // 2. Generic name matching if no explicit map
            if (selectedCr == null) {
                String searchName = metaRelName.toLowerCase();
                if (searchName.contains('.')) searchName = searchName.substringBefore('.');
                if (searchName.startsWith('related')) searchName = searchName.substring(7);
                if (searchName.endsWith('list')) searchName = searchName.substring(0, searchName.length() - 4);
                
                List<Schema.ChildRelationship> candidates = new List<Schema.ChildRelationship>();
                if (relNameMap.containsKey(searchName)) candidates.addAll(relNameMap.get(searchName));
                if (objNameMap.containsKey(searchName)) candidates.addAll(objNameMap.get(searchName));
                
                // Pluralization fallbacks
                if (candidates.isEmpty()) {
                    if (searchName.endsWith('s') && relNameMap.containsKey(searchName.substring(0, searchName.length()-1))) 
                        candidates.addAll(relNameMap.get(searchName.substring(0, searchName.length()-1)));
                    if (!searchName.endsWith('s') && relNameMap.containsKey(searchName + 's')) 
                        candidates.addAll(relNameMap.get(searchName + 's'));
                }
                
                if (!candidates.isEmpty()) {
                    // Resolve ambiguity: Prioritize lookup fields named AccountId or ParentId
                    for (Schema.ChildRelationship cr : candidates) {
                        String fieldName = cr.getField().getDescribe().getName();
                        if (fieldName == 'AccountId' || fieldName == 'ParentId' || fieldName == 'Account__c') {
                            selectedCr = cr;
                            break;
                        }
                    }
                    if (selectedCr == null) selectedCr = candidates[0];
                }
            }

            if (selectedCr != null) {
                processMatchedRelationship(selectedCr, item);
            } else {
                debugInfo += '  Could not find relationship for ' + metaRelName + '\n';
            }
        }
    }
    
    private void processMatchedRelationship(Schema.ChildRelationship cr, Metadata.RelatedListItem item) {
        String childObjName = cr.getChildSObject().getDescribe().getName();
        debugInfo += '  Matched: ' + cr.getRelationshipName() + ' (' + childObjName + ')\n';
        
        Map<String, Schema.SObjectField> fieldMap = cr.getChildSObject().getDescribe().fields.getMap();
        List<String> cleanFields = new List<String>();
        
        if (item.fields != null) {
            for (String f : item.fields) {
                String clean = normalizeField(f, fieldMap);
                if (clean != null) cleanFields.add(clean);
                else debugInfo += '    Skip field: ' + f + '\n';
            }
        }
        
        if (!cleanFields.isEmpty()) {
            List<SObject> records = fetchRelatedRecords(cr, cleanFields);
            if (!records.isEmpty()) {
                RelatedListWrapper wrapper = new RelatedListWrapper();
                wrapper.label = cr.getChildSObject().getDescribe().getLabelPlural();
                wrapper.fields = cleanFields;
                wrapper.records = records;
                wrapper.recordCount = records.size();
                relatedLists.add(wrapper);
                debugInfo += '    Added to relatedLists: ' + wrapper.label + ' with ' + wrapper.recordCount + ' records.\n';
            } else {
                debugInfo += '    No records found for ' + childObjName + ', skipping wrapper.\n';
            }
        } else {
            debugInfo += '    No valid fields found for ' + childObjName + ', skipping wrapper.\n';
        }
    }
    
    private String normalizeField(String metaFieldName, Map<String, Schema.SObjectField> fieldMap) {
        String search = metaFieldName;
        if (search.contains('.')) search = search.substringAfter('.');
        
        // Manual mappings for metadata specialities
        if (search == 'FULL_NAME') return resolve(fieldMap, 'Name');
        if (search.startsWith('OPPORTUNITY.')) search = search.substring(12);
        if (search.startsWith('CASES.')) search = search.substring(6);
        if (search.startsWith('CONTACT.')) search = search.substring(8);
        if (search.contains('CREATED_DATE')) return resolve(fieldMap, 'CreatedDate');
        
        String res = resolve(fieldMap, search);
        if (res == null) res = resolve(fieldMap, search.replace('_', ''));
        return res;
    }
    
    private String resolve(Map<String, Schema.SObjectField> fieldMap, String name) {
        for (String key : fieldMap.keySet()) {
            if (key.equalsIgnoreCase(name)) return fieldMap.get(key).getDescribe().getName();
        }
        return null;
    }
    
    private List<SObject> fetchRelatedRecords(Schema.ChildRelationship cr, List<String> fields) {
        String childObj = cr.getChildSObject().getDescribe().getName();
        String fieldName = cr.getField().getDescribe().getName();
        
        Set<String> fieldSet = new Set<String>(fields);
        fieldSet.add('Id');
        
        String query = 'SELECT ' + String.join(new List<String>(fieldSet), ', ') + 
                       ' FROM ' + childObj + 
                       ' WHERE ' + fieldName + ' = \'' + recordId + '\'' +
                       ' LIMIT 10';
        
        debugInfo += '    Query: ' + query + '\n';
        try {
            List<SObject> results = Database.query(query);
            debugInfo += '    Results: ' + results.size() + '\n';
            return results;
        } catch (Exception e) {
            debugInfo += '    Error: ' + e.getMessage() + '\n';
            return new List<SObject>();
        }
    }
    
    public class RelatedListWrapper {
        public String label { get; set; }
        public List<String> fields { get; set; }
        public List<SObject> records { get; set; }
        public Integer recordCount { get; set; }
    }
}