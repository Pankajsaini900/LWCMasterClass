public class InsertRecods {
    public static void createOrderWithTwoLookups() {
        Account acc = new Account(Name = 'Galaxy Traders');
        insert acc;


        Order ord = new Order(
            Name = 'Mega Order 001',
            AccountId = acc.Id, 
            Status = 'Draft',
            EffectiveDate = System.today()
        );
        insert ord;

        Order ord2 = new Order(
            Name = 'Mega Order 002',
            AccountId = acc.Id, 
            Status = 'Draft',
            EffectiveDate = System.today(),
            OriginalOrderId =  ord.id                          
        );
        insert ord2;
    }
}