public class LayoutViewer_Utility {
    
    // Check if field has refrence or not
    public static List<String> getrefrence(String objectApiName , List<String> fieldApiNames) {
        List<String> refrenceFields = new List<String>();
        
        Schema.DescribeSObjectResult objDesc = Schema.getGlobalDescribe().get(objectApiName).getDescribe();
        
        
        for(String fieldName : fieldApiNames){
            if(objDesc.fields.getMap().containsKey(fieldName)){
                Schema.DescribeFieldResult fieldDesc = objDesc.fields.getMap().get(fieldName).getDescribe();
                
                if(fieldDesc.getType() == Schema.DisplayType.REFERENCE){
                    //System.debug(fieldName + ' --> Reference Field, References: ' + fieldDesc.getReferenceTo());
                    refrenceFields.add(fieldName);
                }else {
                    System.debug(fieldName);
                    refrenceFields.add(fieldName);
                }
            }                    
        } 
        return refrenceFields;
    }
}