/************************************************************
* 
* Name: APSD_AppointmentCancellationController
* Date: July 03, 2025
* Author: Pankaj Saini
* Description: This apex class will be used by the VF page APSD_AppointmentCancellation
* 
*************************************************************/
public class APSD_AppointmentCancellationController {
    public list<appointmentWrapper> appointmentList {get;set;}
    public String appointmentId {get;set;}
    public String serviceName {get;set;}
    public String locationName {get;set;}
    public boolean showThankyouPage {get;set;}
    public String configurationId {get;set;}
    
    public Appointment__c appointmentCancellationModelDetails {get;set;}//appointmentDetails
    public Appointment__c appointmentCancellationDetails {get;set;}
    public List<String> appointmentCancellationModelFields {get;set;}//appointmentFields
    public List<string> appointmentCancellationFields {get;set;}
    public String objectName {get;set;}
    
    public APSD_AppointmentCancellationController() {
        showThankyouPage = false;
        appointmentList = new list<appointmentWrapper>();
        appointmentId = ApexPages.currentPage().getParameters().get('appointmentId');
        configurationId = ApexPages.currentPage().getParameters().get('configurationId');
        
        Appointment__c appointmentObj = getAppointmentDetails(appointmentId);
        
        if (appointmentObj != null) {
            serviceName = getServiceName(appointmentObj.Service__c);
            locationName = getLocationName(appointmentObj.Location__c);
            appointmentList.add(new appointmentWrapper(appointmentObj));
        }
        
        appointmentCancellationModelDetails = new Appointment__c();
        appointmentCancellationModelFields = getAppointmentFieldSetDetailForModel();
        objectName = 'Appointment__c';
        
        appointmentCancellationDetails = new Appointment__c();
        appointmentCancellationFields = getAppointmentFieldSetDetail();
        String query = 'SELECT '+ String.join(appointmentCancellationFields,',') + ' FROM Appointment__c WHERE Id = :appointmentId';
        appointmentCancellationDetails = Database.query(query);
        
    }
    
    
    public static Appointment__c getAppointmentDetails(String appointmentId) {
        return [SELECT Id, IsDeleted, Name, Service__c, Location__c, Appointment_Date__c, Start_Date_Time__c, End_Date_Time__c, 
                Status__c, Duration__c, Notes__c, Reminder_Sent__c, Cancellation_Reason__c FROM Appointment__c WHERE Id = :appointmentId LIMIT 1];
    }
    
    public static String getServiceName(id serviceId){
        Service__c service = [SELECT Name FROM Service__c WHERE Id = :serviceId LIMIT 1];
        return service.Name;     
    }
    
    public static String getLocationName(Id locationId) {
        Location__c location = [SELECT Name FROM Location__c WHERE Id = :locationId LIMIT 1];
        return location.Name;
    }
    
    public void cancelAppointment() {
        Appointment__c appointment = [SELECT Id, Status__c FROM Appointment__c WHERE Id = :appointmentId LIMIT 1];
        appointment.Status__c = 'Cancelled';
        appointment.Cancellation_Reason__c = appointmentCancellationModelDetails.Cancellation_Reason__c;
        update appointment;
        
        showThankyouPage = true;
    }

    
    
    public List<String> getAppointmentFieldSetDetailForModel(){
        List<String> fields = new List<String>();
        for(Schema.FieldSetMember fsAppointment: Schema.SObjectType.Appointment__c.fieldSets.getMap().get('AppointmentCancellationConfirmationModel').getFields()){
            fields.add(fsAppointment.getFieldPath());
        }
        return fields;
    }
	
    public List<String> getAppointmentFieldSetDetail(){
        List<String> fields = new List<String>();
        for(Schema.FieldSetMember fsAppointment: Schema.SObjectType.Appointment__c.fieldSets.getMap().get('AppointmentCancellationDetails').getFields()){
            fields.add(fsAppointment.getFieldPath());
        }
        return fields;
    }
    
    public class appointmentWrapper {
        public String appointmentNumber {get;set;}
        public String Service {get;set;}
        public String Location {get;set;}
        public String appointmentDate {get;set;}
        public String startDateTime {get;set;}
        public String endDateTime {get;set;}
        public Integer Duration {get;set;}
        public String Notes {get;set;}
        
        public appointmentWrapper(Appointment__c appointmentObj){
            this.appointmentNumber = appointmentObj.Name;
            this.Service = appointmentObj.Service__c;
            this.Location = appointmentObj.Location__c;
            this.appointmentDate = appointmentObj.Appointment_Date__c.format();
            this.startDateTime = appointmentObj.Start_Date_Time__c.format();
            this.endDateTime = appointmentObj.End_Date_Time__c.format();
            this.Duration = (Integer)appointmentObj.Duration__c;
            this.Notes = appointmentObj.Notes__c;
        }
    }   
}