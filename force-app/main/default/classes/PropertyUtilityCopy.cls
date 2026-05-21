public class PropertyUtilityCopy {

    public static void newListedPropertiesCopy() {
        List<Property__c> newPropListCopy = [
            SELECT Name, Broker__r.Email__c, Days_On_Market__c
            FROM Property__c
            WHERE Date_Listed__c >= :System.today().addDays(-30)
        ];
        for (Property__c prop : newPropListCopy) {
            String propEmailCopy = prop.Name + ' : ' + prop.Broker__r.Email__c;
            System.debug(propEmailCopy);
        }
    }
}