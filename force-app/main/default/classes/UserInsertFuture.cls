public class UserInsertFuture {

    @future
    public static void insertUserWithRole(String username, String email, String alias, String lastname) {
        
        Profile p = [SELECT Id FROM Profile WHERE Name = 'Standard User' LIMIT 1];

        UserRole r = [SELECT Id FROM UserRole WHERE Name = 'COO' LIMIT 1];

        User u = new User(
            Username = username,
            Email = email,
            LastName = lastname,
            Alias = alias,
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US',
            TimeZoneSidKey = 'America/Los_Angeles',
            ProfileId = p.Id,
            UserRoleId = r.Id
        );

        insert u;
    }
}