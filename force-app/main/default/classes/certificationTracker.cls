public class certificationTracker {
    
    public static map<string , date> certinformation = new map<string,Date>();
    
    public Static void addnewcertification(string certificationName , date issuedate){
        certinformation.put(certificationName,issuedate);
    }
    
    public static set<string> certcounter() {
        return certinformation.keyset();
    }
}