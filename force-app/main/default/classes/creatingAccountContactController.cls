public class creatingAccountContactController {
    public Account newAccount {get;set;}
    public Contact newContact {get;set;}
    
    public creatingAccountContactController(){
        newAccount = new Account();
        newContact = new Contact();
    }
    
    public pageReference savingRecord(){
        try{
            INSERT newAccount;
            newContact.AccountId = newAccount.id;
            INSERT newContact; 
            return new pageReference('/'+newContact.id);
        }catch(Exception e){
            Apexpages.addMessages(e);
            return null;
        }
    }
    
    public pagereference CancelButton() {
        return new pagereference('/001/o');
    }
}