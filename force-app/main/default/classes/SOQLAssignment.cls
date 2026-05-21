public class SOQLAssignment {
    
    
    
    /*public static void gettingContactWithName() {
        
        System.debug([SELECT Id ,Name,Email 
                      FROM Contact 
                      LIMIT 10]);
        
    }
    
    public static void fetchAccountsWithRelatedOpportunity() {
        System.Debug([SELECT Id,Name,(
            							SELECT Name,StageName  
            							FROM Opportunities) 
                      FROM Account 
                      LIMIT 10]);
    }
    
    public static void retrieveOpportunitieswithAccount() {
       System.debug([SELECT Id, Name 
                     FROM Opportunity 
                     WHERE Account.Industry ='Technology'
                     LIMIT 10]); 
    }
    
    Public static void gettingAccountRelatedContact() {
        System.debug([SELECT Name,(SELECT Name 
                                   FROM Contacts 
                                   WHERE Email LIKE '%@gmail.com') 
                      FROM Account 
                      WHERE Id 
                      IN (SELECT AccountId 
                          FROM Contact 
                          WHERE Email LIKE '%@gmail.com')]);
    } 
    
    public static void RetriveingLeads() {
        System.debug([SELECT Id,Name 
                      FROM LEAD 
                      WHERE CreatedDate >= LAST_N_DAYS:7]);
    }
    
    public static void OpportunityClosingThisMonth() {
        System.debug([SELECT Id,Name,Owner.Name 
                      FROM Opportunity 
                      WHERE IsClosed = TRUE 
                      AND CloseDate >= LAST_N_DAYS:30]);
    }
    
    public static void accounThatDoNotHaveRelatedOpportunity() {
        System.debug([SELECT Id,Name 
                      FROM Account 
                      WHERE id 
                      NOT IN (SELECT AccountId FROM Opportunity)]);
    }
    
    public static void retriveingOppClosedInLast30Days() {
        System.debug([SELECT Id,Name,CloseDate  
                      FROM Opportunity 
                      WHERE CloseDate >= LAST_N_DAYS:30]);
    }
    
    public static void fetchingLeads() {
        System.debug([SELECT Id,Name 
                      FROM Lead 
                      WHERE CreatedDate >= LAST_N_DAYS:7 
                      AND Status = 'Open - Not Contacted']);
    }
    
    public static void gettingContactCreatedLastYear(){
        
        System.debug([SELECT Id,Name 
                      FROM Contact 
                      WHERE CreatedDate >= LAST_YEAR]);
    }
    
    public static void gettingAccountForSomeTypeAndIndustryNull() {
       system.debug([SELECT Id,Name 
                     From Account 
                     WHERE Type ='Customer - Direct' 
                     AND Industry != NULL]); 
    }
    
    public static void gettingOpportunity() {
        System.debug([SELECT Id,Name 
                      From Opportunity 
                      WHERE StageName ='Closed Won' 
                      AND Amount >= 50000]);
    }
    
    
    public static void gettingContact(){
        
        System.debug([SELECT Id, Name 
                      FROM Opportunity 
                      WHERE OwnerId != :UserInfo.getUserId()]);
    }
    
    public static void gettingAccountWithConditions() {
        System.debug([SELECT id,Name 
                      FROM Account 
                      WHERE CreatedDate <= LAST_N_DAYS:90 
                      AND Phone = NULL]);
    }
    
    public static void fetchingOpportunityCurrentuser(){
        System.debug([SELECT Id, Name 
                      FROM Opportunity 
                      WHERE OwnerId = :UserInfo.getUserId() 
                      AND CreatedDate = THIS_MONTH]);
    }
    
    public static void gettingtaskThatAreAssign() {
        System.debug([SELECT Id, Subject, ActivityDate, Status 
                      FROM Task 
                      WHERE OwnerId = :UserInfo.getUserId() 
                      AND ActivityDate <= TODAY]);
    }
    
    public static void contactCategorization(List<Contact> contactList) {
        Map<String,List<Contact>> contactByEmail = new Map<String,List<Contact>>();
        
        contactByEmail.put('With Email',new List<Contact>());
        contactByEmail.put('Without Email',new List<Contact>());
        for(Contact conRecord : contactList) {
            if(conRecord.Email!=NULL){
                contactByEmail.get('With Email').add(conRecord);
            }else{
                contactByEmail.get('Without Email').add(conRecord);                
            }
        }
    }

    public static void contactCategorizationByNumber(List<Contact> contactList) {
    Map<String, List<Contact>> contactByNumberCat = new Map<String, List<Contact>>();

    for (Contact con : contactList) {
        if (String.isBlank(con.numbers__c)) {
            if (contactByNumberCat.containsKey('Without Number')) {
                contactByNumberCat.get('Without Number').add(con);
            } else {
                contactByNumberCat.put('Without Number', new List<Contact>{con});
            }
        } else if (contactByNumberCat.containsKey(con.numbers__c)) {
            contactByNumberCat.get(con.numbers__c).add(con);
        } else {
            contactByNumberCat.put(con.numbers__c, new List<Contact>{con});
        }
    }

    for (String key : contactByNumberCat.keySet()) {
        for (Contact con : contactByNumberCat.get(key)) {
            System.debug('KEY -> ' + key + '   CON -> ' + con);
        }
    }
}

     public static List<String> highValueOpportunities() {
        List<Opportunity> OppList = [SELECT Name FROM Opportunity WHERE Amount >= 50000];
        List<String> oppName =new List<String>();
        for(Opportunity var : OppList ){
            oppName.add(var.Name);
        }
        Return oppName;
    }

    public static Map<Id, Integer> accountContactSummary() {
    Map<Id, Integer> resultMap = new Map<Id, Integer>();

    for(AggregateResult ar : [
        SELECT AccountId, COUNT(Id) contactCount 
        FROM Contact 
        WHERE AccountId != NULL 
        GROUP BY AccountId
    ]) {
        resultMap.put((Id)ar.get('AccountId'), (Integer)ar.get('contactCount'));
    }

    return resultMap;
}
  
    public static Set<String> productPriceFilter() {
        //List<Product__c> prodList = [SELECT Name ,Price__c FROM Product__c WHERE Price__c < 1000];
        Set<String> ProductName = new Set<String>();
        for(Product__c ProdName : prodList){
            ProductName.add(ProdName.Name);
        }
        return ProductName;
    }
    
    public static List<Account> gettingAccountWithNoOpp() {
        List<Account> accList = [SELECT Id,Name 
                                 FROM Account 
                                 WHERE id NOT IN (SELECT AccountId FROM Opportunity)];
        return accList;
    }

    public static Integer constantDiscountLogic(Integer priceValue) {
        Final Integer  DISCOUNT_PERCENT = 10;
        Integer discount = (DISCOUNT_PERCENT * priceValue) / 100;
        return priceValue-discount;
    }

  public class StudentWrapper {
    	public String name,grade;
    	public Integer marks;	
	}
    
    public static StudentWrapper cumputingGradeByMarks(String name,Integer marks){
        
        StudentWrapper result = new StudentWrapper();
        result.name=name;
        result.marks=marks;
        if(marks >= 90){
            result.grade='A';
        }else if(marks >= 75){
            result.grade='B';
        }else{
            result.grade='C';
        }
		return result;
    }

    public Class ProductWrapper {
        Product__c product;
        Boolean isSelected;
        
        public ProductWrapper(Product__c product) {
        	this.product = product;
        	this.isSelected = false;
    	}
    }
    
    public static List<ProductWrapper> isSelectedToFalse() {
        List<Product__c> productList = [SELECT Name FROM Product__c LIMIT 10];
        List<ProductWrapper> ProList=new List<ProductWrapper>();
        for(Product__c ProRecord : productList ){
            ProductWrapper wrapper = new ProductWrapper(ProRecord);
            ProList.add(wrapper);
        } 
        return ProList;
    }

    public Class TaskWrapper {
        public Task taskRec;
        public Boolean isOverdue;
        
        public TaskWrapper(Task taskrec ,Boolean isOverdue){
         	this.taskRec =  taskrec;
            this.isOverdue = isOverdue;
        }
    }
    
    public static List<TaskWrapper> getTaskWithOverdueStatus() {
        List<TaskWrapper> wrapperList=new List<TaskWrapper>();
        
        for(Task taskRec : [SELECT Subject, ActivityDate FROM Task LIMIT 10]){
            wrapperList.add(new TaskWrapper(taskRec , taskRec.ActivityDate < Date.today()));
        }                
        return wrapperList;
    }

    public static void groupingByWeekedDay(List<Account> accList) {
        Map<String , List<Account>> accountByWeekDay = new Map<String , List<Account>>();
        
        for(Account accRecord : accList) {
            String weekDayName = accRecord.CreatedDate.format('EEEE');
            if(accountByWeekDay.containsKey(weekDayName)){
                accountByWeekDay.get(weekDayName).add(accRecord);                                
            }else{
                accountByWeekDay.put(weekDayName , new List<Account>{accRecord});
            }                                      
        }
		/*for (String key : accountByWeekDay.keySet()) {
        	for (Account acc : accountByWeekDay.get(key)) {
            	System.debug('KEY-> ' + key + '   Account-> ' + acc);
        	}
    	}
        System.debug(accountByWeekDay);
    }

    public static void groupingContactByAccountName(List<Contact> contactList) {
        //List<Contact> ConList = [SELECT Id, Name, AccountId, Account.Name, Account.Id
		//							FROM Contact
		//							WHERE AccountId != NULL];
		//							
        // {(account.name)=>(contact1),(contact1),(contact1)}
        // 
        Map<String , List<Contact>> contactByAccountName = new Map<String , List<Contact>>();
        
        for(Contact conRecord :contactList) {
            if(contactByAccountName.containsKey(conRecord.Account.Name)){
                contactByAccountName.get(conRecord.Account.Name).add(conRecord);
            }else{
                contactByAccountName.put(conRecord.Account.Name , new list<Contact>{conRecord});
            }
        }
        /*for (String key : contactByAccountName.keySet()) {
        	for (Contact con : contactByAccountName.get(key)) {
            	System.debug('KEY-> ' + key + '   Contact\'s-> ' + con);
        	}
    	}
        System.debug(contactByAccountName);
    }

    public static void sumOfAmountOfOpportunity(List<Account> accList) {
        //List<Account> accList = [SELECT Id, Name, (SELECT Id, Name, Amount,AccountId FROM Opportunities)
		//								FROM Account];
									
        Map<Id,Decimal> opportunityTotalByAccountId = new Map<Id,Decimal>();
        for(Account accRecord :accList){
            Decimal sumOfAmount = 0;
            for(opportunity oppList :accRecord.Opportunities){
                
                if(oppList.Amount!=null){
                //	system.debug(oppList.Amount);
            		sumOfAmount +=oppList.Amount;
                }
            }
             opportunityTotalByAccountId.put(accRecord.Id ,sumOfAmount);       
        }
        System.debug(opportunityTotalByAccountId);
    }

    public static void createContactMap(List<Contact> ContactList) {
        //[SELECT Id, Account.OwnerId FROM Contact]  
        //
        Map<id ,id> accountOwnerIdByContactId = new Map<id ,id>();
        for(Contact conRecord : ContactList){
            accountOwnerIdByContactId.put(conRecord.Id ,conRecord.Account.Ownerid);
        }
        System.debug(accountOwnerIdByContactId);
    }

    Public Static void gettingDate(String strDate) {
        //String storeSubString;
        //String StoreRemaingSubstring;
      
        /*for(Integer i = 0 ; i < strDate.length(); i++ ) {
            if(strDate.charAT(i) == 32){
                storeSubString = strDate.substring(0,i);
				StoreRemaingSubstring = strDate.substring(i);
                break;
            }  
        }
        List<String> splitedString = strDate.split(' ');
        String monthName = splitedString[0];
        Integer day = Integer.valueof(splitedString[1]); 
        Integer year = Integer.valueof(splitedString[2]);
        
        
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
        
        Date myDate = Date.newInstance(year,monthNumberBymonthName.get(formatedName), day);
        System.debug(monthNumberBymonthName.get(formatedName));
        System.debug(day);
        System.debug(year);
        System.debug(myDate);
    }

    public static void getWeekendName(Integer weekNumber) {
        map<Integer,String> WeekNameByweekNumber  = new map<Integer,String>();
        
        WeekNameByweekNumber.put(0,'Sunday');
        WeekNameByweekNumber.put(1,'Monday'); 
        WeekNameByweekNumber.put(2,'Tuesday');
        WeekNameByweekNumber.put(3,'Wednesday');
        WeekNameByweekNumber.put(4,'Thursday');
        WeekNameByweekNumber.put(5,'Friday');
        WeekNameByweekNumber.put(6,'Saturday');
        
        switch on weekNumber {
    		when 1 {		
        		System.debug(WeekNameByweekNumber.get(1));
    		}	
    		when 2 {		
        		System.debug(WeekNameByweekNumber.get(2));
    		}
    		when 3 {		
        		System.debug(WeekNameByweekNumber.get(3));
    		}
            when 4 {
                System.debug(WeekNameByweekNumber.get(4));
            }
            when 5 {
                System.debug(WeekNameByweekNumber.get(5));
            }
            when 6 {
                System.debug(WeekNameByweekNumber.get(6));
            }
            when 7 {
                System.debug(WeekNameByweekNumber.get(7));
            }
    		when else {
        		system.debug('Invalid Number'); 
    		}
		} 
    }
*/
    public static void aggregateFunctionForList(List<Integer> intList){
        //Create a method that takes a list of integer and print the sum, average, min and max.
        if(intList == NULL || intList.isEmpty()){
            System.debug('The input list is empty or null. Cannot calculate aggregate values.');
            return;
        }
        Integer sum = 0;
		Integer average = 0;
		Integer min = intList[0];
        Integer max = intList[0];
        Integer count = 0;
        
        for(Integer var :intList){
            sum +=var;
            count++;
            if(var<min){
                min=var;
            }
            if(var>max){
                max=var;
            }
        }
        average = (sum/count);
        
        System.debug('sum: '+sum);
        System.debug('Avrage: '+ average);
        system.debug('min: '+min);
        System.debug('max: '+max);
    } 
}