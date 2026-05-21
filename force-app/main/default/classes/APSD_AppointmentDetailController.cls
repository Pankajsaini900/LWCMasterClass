public class APSD_AppointmentDetailController {
	public String companyName {get;set;}
    public String configurationId {get;set;}
    public String appointmentId{get;set;}
    public Appointment__c appointment {get;set;} 
    public List<String> fields {get;set;}
    public String objectName {get;set;}
    
    public APSD_AppointmentDetailController(){
        configurationId = ApexPages.currentPage().getParameters().get('configurationId');
        appointmentId = ApexPages.currentPage().getParameters().get('appointmentId');
        Appointment_Scheduler_Configuration__c appConfiguration = APSD_Utility.getConfiguration(configurationId);
        companyName = appConfiguration.Company_Name__c;
        appointment = new Appointment__c();
        objectName = 'Appointment__c';
        fields = APSD_Utility.getAppointmentConfirmationScreenDetails();
        String query = 'SELECT '+ String.join(fields,',') + ' FROM Appointment__c WHERE Id = :appointmentId';
        appointment = Database.query(query);
    }   
}