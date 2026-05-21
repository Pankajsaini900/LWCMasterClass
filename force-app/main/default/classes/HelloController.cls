public class HelloController {
    public String Username { get; set; }
    public Date todayDate { get; set; }
    public String UserProfile { get; set; }
    public String todayDateAndTime { get; set; }
    public List<IdWrapper> idList { get; set; }
    
    
    public HelloController() {
        idList = new List<IdWrapper>();
        Username = 'Pankaj Saini';
        todayDate = Date.today();
        todayDateAndTime = String.valueOf(System.now());
        User u = [SELECT Profile.Name FROM User WHERE Id = :UserInfo.getUserId()];
        UserProfile = u.Profile.Name;
        List<Opportunity> opps = [SELECT Id FROM Opportunity LIMIT 10];
        for (Opportunity opp : opps) {
            idList.add(new IdWrapper(opp.Id));
        }
    }
    
    public void toGetIds() {
        List<Opportunity> opps = [SELECT Id FROM Opportunity LIMIT 10];
        for (Opportunity opp : opps) {
            idList.add(new IdWrapper(opp.Id));
        }
    }
    
    public class IdWrapper {
        public String idName { get; set; }
        
        public IdWrapper(Id ids) {
            this.idName = (String)ids;
        }
    }
}