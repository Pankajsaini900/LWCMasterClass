public class CreateAccountQueueable implements Queueable {
	
    Private String accName;
    
    public CreateAccountQueueable(String PassedName) {
        this.accName = PassedName;
    } 
    
    public void execute(QueueableContext Qt) {
        Account a = new Account();
        a.Name = accName;
        insert a;
    }
}