public class Customer {
	public String Name, Email;
    public Integer totalPurchase;
    Map<String,string> loyaltyLevelByEmail = new Map<String,string>();
    
    public Customer(String Name ,string Email ,Integer totalPurchase){
        this.Name = Name;
        this.Email = Email;
        this.totalPurchase = totalPurchase;
    }
    
    public static void assignLoyaltyLevel(List<Customer> customerList) {
        for(Customer cusRecord : customerList){
            
        }
        
    }
}