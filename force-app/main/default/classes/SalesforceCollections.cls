public class SalesforceCollections {
    
    public static List<string> collectionUseCaseOne() {
        List<String> accountNames = new List<String>();

        for(Account acc : [SELECT Name FROM Account LIMIT 50]) {
            accountNames.add(acc.Name);
        }

        System.debug(accountNames.size());
        System.debug(accountNames);
        return accountNames;
    }

    public static Set<String> collectionUseCaseTwo() { 
        Set<String> accEmails = new Set<String>();

        for(Contact con : [SELECT Email FROM Contact WHERE email != null]) {
            accEmails.add(con.Email);
        }

        System.debug(accEmails.size());
        System.debug(accEmails);
        return accEmails;
    }

    public static List<Decimal> collectionUseCaseThree() {
        List<Decimal> oppAmount = new List<Decimal>();

        for(Opportunity opp : [SELECT Id, Amount FROM Opportunity WHERE StageName  = 'Closed Won']) {
            oppAmount.add(opp.Amount);
        }

        System.debug(oppAmount.size());
        System.debug(oppAmount);
        return oppAmount;
    }

    public static Set<Id> collectionUseCaseFour() {
        Set<Id> accountIds = new Set<Id>();

        for(Contact con : [SELECT Id,AccountId FROM Contact WHERE AccountId != null]) {
            accountIds.add(con.AccountId);
        }

        System.debug(accountIds.size());
        System.debug(accountIds);
        return accountIds;
    }
}