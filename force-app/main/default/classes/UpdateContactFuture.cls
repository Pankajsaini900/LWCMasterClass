public class UpdateContactFuture {
    
    @future
    public static void updateContact(List<Id> ids) {
        List<Contact> conList = new List<Contact>();
        
        System.debug('future method called');
        for( Contact conRec : [SELECT Id, Description, Name FROM Contact WHERE AccountId  IN : ids]) {
            conRec.Description = 'This contact related Account Rating is updated.';
            conList.add(conRec);
        }
        
        if(conList != null) {
            update conList;
        }
    }
}