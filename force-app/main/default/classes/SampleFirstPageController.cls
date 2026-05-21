public class SampleFirstPageController {
    
    public Account newAccount {get;set;}
    
    public SampleFirstPageController(){ //Constructor
        newAccount = new Account();
    }
    public pagereference saveAccount() {
        try{
            if(newAccount.Rating == 'Hot' && newAccount.Phone == null){
                ApexPages.Message myMsg = new ApexPages.Message(ApexPages.severity.ERROR,'Appno Message');
                ApexPages.addMessage(myMsg);
                return null;
            }
            INSERT newAccount;
            return new Pagereference('/'+newAccount.id);
        }catch(Exception e){
            ApexPages.addMessages(e);
            return null;
        } 
    }
}