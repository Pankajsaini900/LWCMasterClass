public class UpdateAccountWithEmptyNumber implements Queueable {
    public void execute(QueueableContext qc) {
        updateBlankPhoneAccounts();	
    }
    
    public static void updateBlankPhoneAccounts() {
        List<Account> accList = new List<Account>();
        
        for(Account accRecords : [SELECT Id, Phone FROM Account WHERE Phone = null]) {
            accRecords.Phone = '9999999999';
            accList.add(accRecords);
        } 
        
        if (!accList.isEmpty()) {
            update accList;
        }
    }
}