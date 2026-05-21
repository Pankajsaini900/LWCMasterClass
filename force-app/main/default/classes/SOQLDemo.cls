public class SOQLDemo {
    public void QuaryDemo() {
        
        String indus = 'media';
        List<Account> acclist = [SELECT id,name,Industry FROM Account WHERE Industry =: indus LIMIT 10];
        
        for(Account acc : acclist){
            system.debug(acc);
        }
    }
}