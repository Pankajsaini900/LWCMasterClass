public class AsynExecutionExample implements Queueable  {
    public void execute(QueueableContext context) {
        Account a = new Account(Name='Queable interface' , Phone='990987878');
        insert a;
    }
}