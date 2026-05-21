/********************************************
*
*
*
*
*
*
********************************************

public class learningSalesforce {
    public static void studentInfo(String name ,Integer age) {
        string studentName = name;
        integer studentAge = age;
        String Email = 'Xyzgmail.com';
       	System.debug(studentName); 
        System.debug(studentAge);
    }
    
    public static void toCheckNumberPositveOrNegative(Integer Num) {
        if(num < 0) {
            System.Debug('Number is Negative');
        }else if(num == 0) {
            System.Debug('Number is Zero it\'s neutral point');
        }else {
            System.Debug('Number is Positive');
        }
    }
    
    public static void printingReverse(Integer num) {
        for(Integer i = num; i>=0 ; i--) {
            System.Debug(i);
        }
    }
    public Static void useOfWhileLoop(Integer num) {
        Integer i = 0;
        
        while(i <= num) {
            System.Debug(i);
            i++;
        }
    }
    
    public static void listofFruits(List<string> fruitsList) {
        For(String fruitsName : fruitsList ){
            System.Debug(fruitsName);
        }
    }
    
    public static void useOfSwitch(String grade) {
        switch on grade {
    when 'A' {
        System.debug('Excellent');
    }
    when 'B' {
        System.debug('Good');
    }
    when else {
        System.debug('Needs Improvement');
    }
} 
    }
    
}*/
/*public class Car {
    public String brand;
    public Integer price;
    
    public Car() {
        this.brand = 'BMW';
        this.price = 10000000;
    }
    public  void carInfo() {
        System.debug(this.brand);
        System.debug(this.price);
    }   
    public static void displayCompany() {
        System.debug('Tesla Inc.');
    }
}*/

/*public Class Mobile {
    public String brand;
    Public Integer price;
    public String is5gEnabled;
    
    public Mobile(String brand,Integer price,String is5gEnabled) {
        this.brand = brand; 
        this.price = price;
        this.is5gEnabled = is5gEnabled;
    }
    
    public void showDetails() {
        System.debug(this.brand);
        System.debug(this.price);
        System.debug(this.is5gEnabled);
    }
    
    public Static void companyPolicy() {
        System.debug('Warranty: 1 year');
    }
}

public class BankAccount {
    
    public String accountHolder;
	public Integer balance;
    
    public BankAccount(String name, Integer initialBlance) {
        this.accountHolder = name;
        this.balance = initialBlance;
    }
    
    public void deposit(Integer amount) {
        this.balance += amount;
    }
    
    public void showBalance() {
        System.debug('Account Holder: ' + this.accountHolder);
        System.debug('Current Balance: ' + this.balance);
    } 
    
    public void withdraw(Integer amount) {
        if(this.balance < amount) {
            System.debug('Sorry:(....insufficient funds');
        }else {
            System.debug('Case withdraw....Amount:- ' + amount );
            this.balance -= amount;
            System.debug('Remaing Amount:-' + this.balance );
        }
    }
}*/

/*public class Product {
     public string name; 
     public Integer price; 
   
    public Product(String name , Integer price) {
        this.name = name;
        this.price = price;
    }
}*/
/*
public Class EnterContacts{
    public static void insertingcontact(Integer numberOfContact) {
        list<Contact> toStoreContact = new list<Contact>();
        
        for(Integer i = 1 ; i<=numberOfContact ;i++){
           toStoreContact.add(new Contact(LastName = 'Auto Created contact '+i));
        }
        INSERT toStoreContact;
    }
}
*/
/*public Class Student{
    public String name;
    public Decimal marks;
    
    public Student(String name , Decimal marks){
        this.name = name;
        this.marks=marks;
    }
}*/

/*public Class Book{
    public String title;
    public Decimal price;
    
    public Book(String title , Decimal Price) {
        this.title = title;
        this.price = price;
    }
}


public class LearingApex {
    
    /*public static void setDublicateCheck() {
        Set<String> fruitsName = new Set<String>{'Mango', 'Banana', 'Strawberry','Orange', 'Banana','Papaya', 'Strawberry','Pineapple', 'Apple'};
        system.debug(fruitsName);
    }*/
    
   /* public static void countColorAppearing(List<String> colourlist) {
        Map<String, Integer> numberOfAppearing = new Map<String, Integer>();
        
        for(String colourName : colourlist ) {
            if(numberOfAppearing.keyset().contains(colourName)) {
                numberOfAppearing.put(colourName, numberOfAppearing.get(colourName) + 1);
            }else {
                numberOfAppearing.put(colourName,1);
            }
        }
        System.debug(numberOfAppearing);
    }*/
    
    /*public static void practiceSOQLQuestions() {
        
        /*List<Contact> conList = new List<Contact>();
            
            for(Contact conRecord : [SELECT Id, Name, MobilePhone FROM Contact LIMIT 5]) {
                System.debug(conRecord);
            }
		*/
        
        /*List<Opportunity> oppList = New List<Opportunity>();
        for(Opportunity oppRecord : [SELECT Id, Name FROM Opportunity WHERE Amount > 10000]) {
                oppList.add(oppRecord);
            }
        System.debug(oppList);
		*/
        
        /*List<Account> AccList = new List<Account>();
        
        For(Account AccRecord : [SELECT Id, Name FROM Account WHERE CreatedDate >= LAST_N_DAYS:30]) {
            AccList.add(AccRecord);
        }
        System.debug(AccList);
        
    } */  
    
    /*Public static void fatchAllContat() {
       List<Contact> conList = [SELECT Id,Name,Email FROM Contact WHERE Email LIKE '%gmail.com']; 
       System.Debug(conList);
    }*/
    
    /*public static void fatchAllAccount() {
        List<Account> accList = [SELECT Id,Name,Type FROM Account WHERE Type IN('Customer - Direct' OR Type = 'Customer - Channel')];
        System.Debug(accList);
    }*/
    
    /*public static void allAcountClosed() {
        List<Opportunity> oppList = [SELECT Id,Name FROM Opportunity WHERE CloseDate >= LAST_N_DAYS:60 ];
        System.Debug(oppList);
    }
        public static void countOfContact() {
        Integer conList = [SELECT COUNT() FROM Contact];
        System.Debug(conList);
    }
}*/
public class LearingApex {
	/*public static void relationshipQueries() {
        List<Contact> conList =[SELECT Id, FirstName, LastName ,Account.Name FROM Contact LIMIT 3];
        for(Contact con : ConList){
            System.Debug(conList);
            System.Debug(con.Account.Name);
        }
    }*/
    
    /*public static void gettingRelatedContact() {
        List<Account> accList =[SELECT Id , Name,(SELECT FirstName,Email FROM Contacts LIMIT 2) FROM Account LIMIT 3];
        for(Account acc : accList){
            System.Debug(acc.Name);
            For(Contact conRecord : acc.Contacts){
                System.Debug(conRecord.FirstName+' and '+ conRecord.Email);
            }
        }     
    }*/
    /*
    public static void somePracticequestions() {
       List<Contact> conlist = [SELECT FirstName, Email, Account.Name, Account.Industry FROM Contact WHERE Account.Industry = 'Technology'];
       System.Debug(conlist);

    }*/
    
    /*public static Integer apexPracticeQuestion(String monthName) {
        map<String,Integer> monthNumberBymonthName  = new map<String,Integer>();
        monthNumberBymonthName.put('January',1);
        monthNumberBymonthName.put('February',2);
        monthNumberBymonthName.put('March',3);
        monthNumberBymonthName.put('April',4);
        monthNumberBymonthName.put('May',5);
        monthNumberBymonthName.put('June',6);
        monthNumberBymonthName.put('July',7);
        monthNumberBymonthName.put('August',8);
        monthNumberBymonthName.put('September',9);
        monthNumberBymonthName.put('October',10);
        monthNumberBymonthName.put('November',11);
        monthNumberBymonthName.put('December',12);
        
        String formatedName = monthName.substring(0,1).touppercase() + monthName.substring(1).tolowercase();
        
        system.debug(monthNumberBymonthName.get(formatedName));
        
        system.debug(monthName.substring(2,4));
        system.debug(monthName.substring(1));
		
        
        return monthNumberBymonthName.get(formatedName);
           
    }*/
    /*public static Integer getWeekendName(String weekName) {
        map<String,Integer> weekNumberByWeekName  = new map<String,Integer>();
        weekNumberByWeekName.put('Sunday',0);
        weekNumberByWeekName.put('Monday',1); 
        weekNumberByWeekName.put('Tuesday',2);
        weekNumberByWeekName.put('Wednesday',3);
        weekNumberByWeekName.put('Thursday',4);
        weekNumberByWeekName.put('Friday',5);
        weekNumberByWeekName.put('Saturday',6);
        
        String formatedName = weekName.substring(0,1).touppercase() + weekName.substring(1).toLowercase();
        return weekNumberByWeekName.get(formatedName);

    }*/
    
    Public Static String gettingDate(String strDate) {
        String storeSubString;
        String StoreRemaingSubstring;
      
        for(Integer i = 0 ; i < strDate.length(); i++ ) {
            if(strDate.charAT(i) == 32){
                storeSubString = strDate.substring(0,i);
				StoreRemaingSubstring = strDate.substring(i);
                break;
            }  
        }
		map<String,Integer> monthNumberBymonthName  = new map<String,Integer>();
        monthNumberBymonthName.put('January',1);
        monthNumberBymonthName.put('February',2);
        monthNumberBymonthName.put('March',3);
        monthNumberBymonthName.put('April',4);
        monthNumberBymonthName.put('May',5);
        monthNumberBymonthName.put('June',6);
        monthNumberBymonthName.put('July',7);
        monthNumberBymonthName.put('August',8);
        monthNumberBymonthName.put('September',9);
        monthNumberBymonthName.put('October',10);
        monthNumberBymonthName.put('November',11);
        monthNumberBymonthName.put('December',12);
        
        String formatedName = storeSubString.substring(0,1).touppercase() + storeSubString.substring(1).tolowercase();
        
        return monthNumberBymonthName.get(formatedName) + StoreRemaingSubstring; 
        
    }
}