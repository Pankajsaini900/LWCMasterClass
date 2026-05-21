public class WebScrapingClass {
    public static void testWebScraping(){
    	String endPoint = 'https://www.salesforce.com/trailblazer/nisar799';
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        
        // 2. Set the request properties
        request.setEndpoint(endPoint);
        request.setMethod('GET');
        //request.setHeader('Content-Type', 'application/json'); // Optionally set headers
        
        HttpResponse response;
		response = http.send(request);
        String responseBody = response.getBody();
        String afterId = responseBody.substring(responseBody.indexOf('0051I000004YAM2QAO'));
        System.debug('Response Body: ' + afterId);
    }
	
}