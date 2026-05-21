public with sharing class RelatedListSimpleController {
    
    public String recordId { get; set; }
    public String objectName { get; set; }
    public List<RelatedListWrapper> relatedLists { get; set; }
    public String debugInfo { get; set; }
    
    public RelatedListSimpleController() {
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
            
            // Try multiple common layout name patterns
            List<String> layoutNames = new List<String>{
                objectName + '-' + objectName + ' Layout',
                    objectName + '-Account Layout', // Common fallback
                    'Account-Account Layout'
                    };
                        
                        debugInfo += 'Attempting to retrieve layouts: ' + String.join(layoutNames, ', ') + '\n';
            
            List<Metadata.Metadata> components = Metadata.Operations.retrieve(Metadata.MetadataType.Layout, layoutNames);
            debugInfo += 'Found ' + components.size() + ' component(s).\n';
            
            if (!components.isEmpty()) {
                for (Metadata.Metadata comp : components) {
                    Metadata.Layout layout = (Metadata.Layout)comp;
                    debugInfo += 'Processing Layout: ' + layout.fullName + '\n';
                    processLayout(layout);
                    if (!relatedLists.isEmpty()) break; // Stop at first successful layout
                }
            } else {
                debugInfo += 'No layout metadata found for the predicted names.\n';
            }
            
            if (relatedLists.isEmpty()) {
                debugInfo += 'No records were returned for any of the identified related lists.\n';
            }
            
        } catch (Exception e) {
            String errorMsg = 'Error in init: ' + e.getMessage() + ' (' + e.getStackTraceString() + ')';
            debugInfo += errorMsg + '\n';
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, errorMsg));
        }
    }
    
    private void processLayout(Metadata.Layout layout) {
        if (layout.relatedLists == null) {
            debugInfo += 'Layout has no related lists defined.\n';
            return;
        }
        
        debugInfo += 'Layout has ' + layout.relatedLists.size() + ' related list entries.\n';
        
        Schema.DescribeSObjectResult describe = Schema.getGlobalDescribe().get(objectName).getDescribe();
        Map<String, Schema.ChildRelationship> relMapByRelName = new Map<String, Schema.ChildRelationship>();
        Map<String, Schema.ChildRelationship> relMapByObjName = new Map<String, Schema.ChildRelationship>();
        
        for (Schema.ChildRelationship cr : describe.getChildRelationships()) {
            String relName = cr.getRelationshipName();
            String objName = cr.getChildSObject().getDescribe().getName();
            
            if (relName != null) {
                relMapByRelName.put(relName.toLowerCase(), cr);
            }
            relMapByObjName.put(objName.toLowerCase(), cr);
        }
        
        for (Metadata.RelatedListItem item : layout.relatedLists) {
            String metaRelName = item.relatedList;
            debugInfo += 'Checking Meta RelatedList: ' + metaRelName + '\n';
            
            // Mapping logic: Metadata names like 'RelatedContactList' often map to relationship 'Contacts' or object 'Contact'
            String searchName = metaRelName.toLowerCase();
            if (searchName.startsWith('related')) searchName = searchName.substring(7);
            if (searchName.endsWith('list')) searchName = searchName.substring(0, searchName.length() - 4);
            
            debugInfo += 'Probable name to match: ' + searchName + '\n';
            
            Schema.ChildRelationship cr = relMapByRelName.get(searchName);
            if (cr == null) cr = relMapByObjName.get(searchName);
            
            // Special Case: Contact vs Contacts
            if (cr == null && searchName.endsWith('s')) cr = relMapByRelName.get(searchName.substring(0, searchName.length() - 1));
            if (cr == null && !searchName.endsWith('s')) cr = relMapByRelName.get(searchName + 's');
            
            if (cr != null) {
                debugInfo += 'Matched to Relationship: ' + cr.getRelationshipName() + ' (' + cr.getChildSObject().getDescribe().getName() + ')\n';
                
                List<String> cleanFields = new List<String>();
                for (String f : item.fields) {
                    if (f.contains('.')) {
                        cleanFields.add(f.substringAfter('.'));
                    } else {
                        cleanFields.add(f);
                    }
                }
                
                List<SObject> records = fetchRelatedRecords(cr, cleanFields);
                debugInfo += 'Fetched ' + records.size() + ' records.\n';
                
                if (!records.isEmpty()) {
                    RelatedListWrapper wrapper = new RelatedListWrapper();
                    wrapper.label = cr.getChildSObject().getDescribe().getLabelPlural();
                    wrapper.fields = cleanFields;
                    wrapper.records = records;
                    relatedLists.add(wrapper);
                }
            } else {
                debugInfo += 'Could not find a matching relationship for ' + metaRelName + '\n';
            }
        }
    }
    
    private List<SObject> fetchRelatedRecords(Schema.ChildRelationship cr, List<String> fields) {
        String childObj = cr.getChildSObject().getDescribe().getName();
        String fieldName = cr.getField().getDescribe().getName();
        
        Set<String> fieldSet = new Set<String>();
        fieldSet.add('Id');
        
        // Validate fields against child object describe
        Map<String, Schema.SObjectField> childFieldMap = cr.getChildSObject().getDescribe().fields.getMap();
        for (String f : fields) {
            if (childFieldMap.containsKey(f)) {
                fieldSet.add(f);
            } else {
                debugInfo += 'Skipping invalid field for ' + childObj + ': ' + f + '\n';
            }
        }
        
        if (fieldSet.size() <= 1) { // Only Id
            // Add a common fallback field like Name
            if (childFieldMap.containsKey('Name')) fieldSet.add('Name');
        }
        
        String query = 'SELECT ' + String.join(new List<String>(fieldSet), ', ') + 
            ' FROM ' + childObj + 
            ' WHERE ' + fieldName + ' = \'' + recordId + '\'' +
            ' LIMIT 5';
        
        try {
            return Database.query(query);
        } catch (Exception e) {
            debugInfo += 'Query failed for ' + childObj + ': ' + e.getMessage() + '\n';
            return new List<SObject>();
        }
    }
    
    public class RelatedListWrapper {
        public String label { get; set; }
        public List<String> fields { get; set; }
        public List<SObject> records { get; set; }
    }
}