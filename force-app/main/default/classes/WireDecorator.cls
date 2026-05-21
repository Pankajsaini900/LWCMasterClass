public class WireDecorator {
    @auraEnabled(cacheable = true)
    
    public static string ShowMessage() {
        System.debug('we are learning wire Decorator');
        return 'we are returning from the apex class';
        
    }
}