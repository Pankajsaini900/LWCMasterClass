/************************************
 * Name : APSD_LocationController
 * Date : June 14 2025
 * Author : Yash Bhagwani
 * Description : This Class will be used by APSD_Location Vf Page
**************************************/

public class APSD_LocationController {
     // Header
    public String companyName { get; set; }
    public String companyLogoUrl { get; set; }
    public String companyTagline { get; set; }
     // Footer
    public String footer1Icon { get; set; }
    public String footer1Url { get; set; }
    public String footer2Icon { get; set; }
    public String footer2Url { get; set; }
    public String footer3Icon { get; set; }
    public String footer3Url { get; set; }
    public String termsUrl { get; set; }
    
    public String configurationId {get; set;}
    public String searchKeyword {get; set;}
    public List<String> locationToShow{get; set;}
    public String selectedLocationId{get; set;}
    public String serviceConfigurationId{get;set;}
    public APSD_LocationController(){
        configurationId = ApexPages.currentPage().getParameters().get('configurationId');
        serviceConfigurationId = ApexPages.currentPage().getParameters().get('serviceId');
        locationToShow = new List<String>();
        for (Appointment_Scheduler_Configuration__c appConfiguration : [
            SELECT Id, Service_Configuration__c, Available_Services__c,
                   Location_Configuration__c,Available_Location__c,
                   Company_Logo__c, Company_Name__c, Company_Tagline__c,
                   Footer_1_Icon_Image__c, Footer_1_URL__c,
                   Footer_2_Icon_Image__c, Footer_2_URL__c,
                   Footer_3_Icon_Image__c, Footer_3_URL__c,
                   Footer_Terms_Conditions__c
            FROM Appointment_Scheduler_Configuration__c
            WHERE Id = :configurationId
        ]) {
            companyName = appConfiguration.Company_Name__c;
            companyLogoUrl = appConfiguration.Company_Logo__c;
            companyTagline = ''+appConfiguration.Company_Tagline__c;
            footer1Icon = ''+appConfiguration.Footer_1_Icon_Image__c;
            footer1Url = ''+appConfiguration.Footer_1_URL__c;
            footer2Icon = ''+appConfiguration.Footer_2_Icon_Image__c;
            footer2Url = ''+appConfiguration.Footer_2_URL__c;
            footer3Icon = ''+appConfiguration.Footer_3_Icon_Image__c;
            footer3Url = ''+appConfiguration.Footer_3_URL__c;
            termsUrl = ''+appConfiguration.Footer_Terms_Conditions__c;
            System.debug(companyName);
            if (appConfiguration.Location_Configuration__c == 'Single' || appConfiguration.Location_Configuration__c == 'Mutiple') {
                locationToShow.addAll(appConfiguration.Available_Location__c.split(';'));
            }
        }
    }
    
    public pagereference init(){
        if(locationToShow.size() == 1){
            return new pagereference('/apex/APSD_Provider?configurationId='+configurationId+'&serviceId='+serviceConfigurationId+'&locationId='+locationToShow.get(0));
        }
        return null;
    }
    
    public pagereference goNext(){
        return new pagereference('/apex/APSD_Provider?configurationId='+configurationId+'&serviceId='+serviceConfigurationId+'&locationId='+selectedLocationId);
    }
    // getting all records of location object
    public List<LocationWrapper> getLocations(){
        List<LocationWrapper> locations = new List<LocationWrapper>();
        
        String query = 'select id,Name,Address__c from Location__c';
        
        if(locationToShow.size()>0)
        {
            query += ' WHERE Id IN :locationToShow';
        }
        query += ' LIMIT 100';
        for(Location__c locationRecord : Database.query(query)){
            locations.add(new LocationWrapper(locationRecord));
        }
        
        return locations;
    }
    public class LocationWrapper {
    public String name { get; set; }
    public String address { get; set; }
    public String locationId {get; set;}

    LocationWrapper(Location__c loc) {
        this.name = loc.Name;
        this.address = '';
        this.locationId = loc.Id;

        if (loc.Address__c != null) {
            Address addr = (Address)loc.Address__c;
            List<String> parts = new List<String>();

            if (addr.getStreet() != null) parts.add(addr.getStreet());
            if (addr.getCity() != null) parts.add(addr.getCity());
            if (addr.getState() != null) parts.add(addr.getState());
            if (addr.getPostalCode() != null) parts.add(addr.getPostalCode());
            if (addr.getCountry() != null) parts.add(addr.getCountry());

            this.address = String.join(parts, ' ');
        } else {
            this.address = 'Address not available';
        }
    }
}

}