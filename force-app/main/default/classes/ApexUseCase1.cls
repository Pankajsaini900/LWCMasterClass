public class ApexUseCase1 {
    public static void CreateContact(string firstName, string lastName ,string EmailAdd) {
        list<Contact> ContList = new list<Contact>();
        Contact Contobj = new Contact();
        Contobj.FirstName = firstName;
        Contobj.LastName = lastName;
        Contobj.Email = EmailAdd;
        ContList.add(Contobj);
        
        Database.insert(ContList);
    } 
}