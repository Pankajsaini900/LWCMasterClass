public class NonprimitiveQueueable implements Queueable {
    Private List<Contact> conList = new List<Contact>();
    
    public  NonprimitiveQueueable(List<Contact> conList) {
        this.conList = conList;
    }
    
    public void execute(QueueableContext qc) {
        if (conList != null && !conList.isEmpty()) {
            insert conList;
        }
    }
}