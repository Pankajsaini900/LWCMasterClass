public class TriggerDateAutomationHelper {
    
    public static void handleInsert(List<Trigger_Calendar__c> calList) {
        Date startDate;
        Date endDate;
        Id recordId;
            
        for(Trigger_Calendar__c  obj : calList) { 
            startDate = obj.Start_Date__c;
            endDate = obj.End_Date__c;
            recordId = obj.Id ;
        }
        
        Integer daysDifference = startDate.daysBetween(endDate);
        List<Trigger_Date__c> trggDate = new List<Trigger_Date__c>();
        
        for(Integer i = 0 ; i<= daysDifference ; i++) {
            if( i == 0){
            	Trigger_Date__c td = new Trigger_Date__c(Date__c = startDate , Trigger_Calendar__c = recordId);   
                trggDate.add(td);
            }
            else {
                Trigger_Date__c td = new Trigger_Date__c(Date__c = startDate.addDays(i) , Trigger_Calendar__c = recordId);
                trggDate.add(td);
            }
        }
        insert trggDate;
    }
    
    public static void handleUpdate(List<Trigger_Calendar__c> calList , map<Id,Trigger_Calendar__c> oldList) {
        
    }
}