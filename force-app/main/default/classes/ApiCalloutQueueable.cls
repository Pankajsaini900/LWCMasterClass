public class ApiCalloutQueueable implements Queueable,Database.AllowsCallouts {
    public void execute(QueueableContext qc) {
    	makeAPICallOut();    
    }
    
    public static void makeAPICallOut() {
        http ht = new http();
        
        httpRequest request = new httpRequest();
        request.setEndPoint('https://api.zunoy.com/api/v1/mps/demoAPI/1763545149');
        request.setMethod('POST');

        try {
            HttpResponse  response = ht.send(request);
            
            if(response.getStatusCode() == 200) {
                System.debug('successful: ' + JSON.serialize(response));
                System.debug('API Success');
                System.debug('Response Body: ' + response.getBody());
            }else {
                System.debug('API Failed: ' + response.getStatusCode());
            }            
        }catch(Exception e){
            System.debug('Exception during callout: ' + e.getMessage());
        }
    }
}