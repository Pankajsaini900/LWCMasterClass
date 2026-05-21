public class OpportunityTriggerHandelerHelper {
    
    @future (callout = true)
    public static void calloutBillingSystem(set<id> ids) {
        for(Opportunity oppRec : [SELECT Id, Name, StageName FROM Opportunity WHERE Id IN: ids]) {
            System.debug(oppRec.StageName);
        }
        
    }
}