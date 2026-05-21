public with sharing class SpotifyIntegration {
    @AuraEnabled
    public static String searchWithSpotify(String trackName) {
        HttpRequest request = new HttpRequest();
        
        request.setMethod('GET');
        
        String encodedName = EncodingUtil.urlEncode(trackName, 'UTF-8');
        //'https://api.spotify.com/v1/search?q=Top+Boy&type=track&market=IN&limit=1
        request.setEndpoint('callout:spotify/v1/search?q=' + encodedName + '&type=track&market=IN&limit=10');

        Http http = new Http();
        
        try {
            HttpResponse response = http.send(request);
            
            if (response.getStatusCode() == 200) {
                System.debug(response.getBody());
                return response.getBody();

            } else {
                System.debug('Error: ' + response.getStatusCode() + ' - ' + response.getStatus());
                return null;
            }
        } catch (Exception ex) {
            System.debug('Exception: ' + ex.getMessage());
            return null;
        }
    }
}