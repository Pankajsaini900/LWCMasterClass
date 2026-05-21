public class contactTrigger {
    public static void contatTriggerForDuplicateEmail(list<Contact> ConList){
        set<string> emailtoCheck = new set<string>();  //to store which email check
        
        for(contact conRecord : ConList){
            if(conRecord.Email != null){
                emailtoCheck.add(conRecord.Email);
            }            
        }
        
        List<Contact> existingContacts = [SELECT Id, AccountId, Email FROM Contact WHERE Email IN :emailtoCheck];
    }
}