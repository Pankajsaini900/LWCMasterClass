public class Demo2 {
    
    public static void findSelfLookupObjectsNA() {
        List<String> objectNames = new List<String>(Schema.getGlobalDescribe().keySet());
        
		        
        //for(String objectApiName : Schema.getGlobalDescribe().keySet()){
        //    Schema.DescribeSObjectResult objDesc = Schema.getGlobalDescribe().get(objectApiName).getDescribe();
        //    if(!objDesc.isCustom()){
        //        objectNames.add(objectApiName);
        //    }
            
        //}
        System.debug('Total Records ' + objectNames.size());
        for(Integer i=0; i < objectNames.size(); i++){
            String objectAPIName = objectNames[i];
            if(Limits.getCpuTime() >= Limits.getLimitCpuTime()){
                break;
            }
            Schema.DescribeSObjectResult objDesc = Schema.getGlobalDescribe().get(objectApiName).getDescribe();
            for (Schema.SObjectField field : objDesc.fields.getMap().values()) {
                Schema.DescribeFieldResult fDesc = field.getDescribe();
                
                if (fDesc.getType() == Schema.DisplayType.REFERENCE) {
                    for (Schema.SObjectType refObj : fDesc.getReferenceTo()) {
                        if (refObj.getDescribe().getName() == objDesc.getName()) {
                            System.debug('Object Name = ' + objDesc.getName());
                        }
                    }
                }
            }
        }
    }
    
    public static void findSelfLookupObjects() {
        List<String> objectNames = new List<String>(Schema.getGlobalDescribe().keySet());
        for(String objectApiName : objectNames){
            
            Schema.DescribeSObjectResult objDesc = Schema.getGlobalDescribe().get(objectApiName).getDescribe();
            if(objDesc.isCustom()){
                continue;
                
            }
            Map<String, Schema.SObjectField> fields = objDesc.fields.getMap();
            
            for (Schema.SObjectField field : fields.values()) {
                Schema.DescribeFieldResult fDesc = field.getDescribe();
                
                if (fDesc.getType() == Schema.DisplayType.REFERENCE) {
                    for (Schema.SObjectType refObj : fDesc.getReferenceTo()) {
                        if (refObj.getDescribe().getName() == objDesc.getName()) {
                            System.debug('Object Name = ' + objDesc.getName());
                        }
                    }
                }
            }
        }
    }
}