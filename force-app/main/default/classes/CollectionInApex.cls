public class CollectionInApex {
    
    public static void ListCollection() {
        List<string> MyFavBook = new list<string>{'java' , 'python' , 'sql','java'};
            
        List<Integer> favNumber = new List<Integer>();
        favNumber.add(1);
        favNumber.add(2);
        favNumber.add(3);
        
        Account accobj = new Account();
        list<Account> accre = new list<Account>{accobj};
            
            accre = [SELECT Id , Name From Account LIMIT 10];

            System.debug(Accre.size());
        
        for(Account myacclist : accre){
            system.debug(myacclist.Name);
        }
            
       	string yourfavbook = 'java';
        
        if(MyFavBook.contains(yourfavbook)){
            system.debug('yha , we have comman book.');
        }else{
            system.debug('can i borrow your book.');
        }
    }
    
    public static void SetCollection() {                
    }
    
    public static void MapCollection() {
        Map<integer,String> students = new map<integer,String>();
        
        students.put(1001,'Pankaj saini');
        students.put(1002,'Ashutosh');
        students.put(1003,'Himanshu');
        students.put(1004,'Gaurav');
        
        for( integer key : students.keyset() ){
            
            system.debug('the key is :- ' + key + ' and the value is :- ' + students.get(key));            
        }
        
    }
}