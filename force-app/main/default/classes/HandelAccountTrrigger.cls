public class HandelAccountTrrigger {
	
    public static void HandelAccountRating(list<Account> AccList){
        for(Account AccRecored : AccList){
            if(AccRecored.Rating == NULL){
                AccRecored.Rating = 'Hot';
            }
        }
    }
    
    public static void HandleAccountAfterInsert(list<Account> AccList){
        
        list<Contact> ConList = new list<Contact>();
        
        for(Account AccRecord : AccList){
            if(AccRecord.Industry == 'Banking'){
                Contact Con = new Contact();
                con.LastName = AccRecord.Name;
                con.AccountId = AccRecord.Id;
                ConList.add(con);
            }
        }
        insert ConList;
    }
    
}