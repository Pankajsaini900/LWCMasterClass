public class DMLoperations {
    
    public static void insertcommend() {
       /* 
        Account accobj1 = new Account();
        accobj1.Name = 'jay saini';
        
        
        Account accobj2 = new Account();
        accobj2.Name = 'rajkumar';
        */
        
        list<Account> acclist = new list<Account>();
        //acclist.add(accobj1);
        //acclist.add(accobj2);
        insert acclist;
        Account acc = new Account(Name = 'acc1005',Rating = 'cold');
        insert acc;
    }
    /*
    public static void HandelUpdateOperation(id contactid) {
        
        list<Contact> conlist = [SELECT id , Name, Title, Department FROM Contact WHERE id = :contactid];
        if(conlist.size() > 0){
            conlist[0].Department = 'just practicing';
        } 
        update conlist[0];
    }
    
    public static void HandelDeleteOperation(id accID) {
        
        Account acc = [SELECT Id ,Name FROM Account WHERE id = :accID];
        Delete acc;
    }
    
    public Static void HandleDatabaseOperation() {
        Account acc1 = new account(Name = 'fourth Account' , Rating = 'warm',NumberOfEmployees = 14000);
        Account acc2 = new account(Name = 'fiveth Account' , Rating = 'hot',NumberOfEmployees = 12000);
        Account acc3 = new account(Rating = 'cold',NumberOfEmployees = 04000);
            
        list<Account> Acclist2 = new list<Account>{acc1,acc2,acc3};
           
        Database.insert(Acclist2 , false);
         
            
    }*/
}