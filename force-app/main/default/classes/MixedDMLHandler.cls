public class MixedDMLHandler {

    public static void createAccountAndUser() {
        
        Account acc = new Account(Name = 'Future Test Account');
        insert acc;

        UserInsertFuture.insertUserWithRole(
            'testfuture@example.com',
            'testfuture@example.com',
            'tfut',
            'FutureUser'
        );
    }
}