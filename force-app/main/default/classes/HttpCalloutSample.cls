public with sharing class HttpCalloutSample {

    @AuraEnabled
    public static String getCalloutResponseContents(String url) {
        Http h = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndpoint(url);
        req.setMethod('GET'); // Use GET for weather API

        try {
            HttpResponse res = h.send(req);

            // Check HTTP status code
            if(res.getStatusCode() == 200) {
                // Success → return body
                return res.getBody();
            } else if(res.getStatusCode() == 400) {
                return '{"erro. Status: ' 
                        + res.getStatusCode() + '"}';
            } else  {
                // Something went wrong → return error message
                return '{"error":"Unable to fetch weather. Status: ' 
                        + res.getStatusCode() + '"}';
            }

        } catch (Exception e) {
            // Catch any exception (like callout failed)
            return '{"error":"Exception occurred: ' + e.getMessage() + '"}';
        }
    }
}