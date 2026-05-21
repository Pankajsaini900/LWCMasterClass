public class testingtestclass {
    
    public void testfunction(string name){
        system.debug(name);
    }
    
    public static void getExternalData() {
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://ddm0000025coouaq-dev-ed.develop.my.salesforce.com/services/data/v31.0/analytics/dashboards/01ZdM000000R05ZUAS'); 
        req.setMethod('PUT');
        
        Http http = new Http();
        try {
            HttpResponse res = http.send(req);
            
            if (res.getStatusCode() == 200) {
                System.debug('Response Body: ' + res.getBody());
            } else {
                System.debug('Callout failed with status code: ' + res.getStatusCode());
            }
        } catch (System.CalloutException e) {
            System.debug('Callout Error: ' + e.getMessage());
        }
    }
    
    public static void testDashboardRefreshUPI(){
        Id dashboardId = '01ZdM000006voB7UAI';
        Http h = new Http();
        HttpRequest req = new HttpRequest();
        String baseUrl = URL.getOrgDomainUrl().toExternalForm();
        system.debug('baseUrl: '+ baseUrl);
        String endpoint = baseUrl + '/services/data/v31.0/analytics/dashboards/'+dashboardId;
        req.setEndpoint(endpoint);
        req.setMethod('PUT');
        req.setHeader('Authorization', 'Bearer ' + UserInfo.getSessionId());
        req.setHeader('Content-Type', 'application/json');
        HttpResponse res = h.send(req);
        System.debug('##> status code ' + res.getStatusCode());
        System.debug('##> body ' + res.getBody());
    }
}