/************************************************************
* 
* Name: APSD_AppointmentController
* Date: June 16, 2025
* Author: Pankaj Saini
* Description: This apex class will be used by the VF page APSD_Appointment
* 
*************************************************************/
public class APSD_AppointmentController {
    
    public String companyName {get;set;}
    public String configurationId {get;set;}
    public String serviceId {get;set;}
    public String locationId {get;set;}
    public String providerId {get;set;}
    public String calendarTitle {get;set;}
    
    public List<WeekDayWrapper> weekdaywrapperlist { get; set;}
    
    public Date currentStartDate { get; set; }
    public Date maxCalendarDate {get;set;}
    public Date minCalendarDate {get;set;}
    public String slotDisplayFormat {get;set;}
    public boolean nextButtonDisabled {get;set;}
    public boolean previousButtonDisabled {get;set;}
    public Integer bufferMinutes {get;set;}
    
    public Member__c customerDetail {get;set;}
    public Appointment__c appointmentDetail {get;set;}
    
    public List<String> customerFields {get;set;}
    public String objectName {get;set;}
    public List<String> appointmentFields {get;set;}
    public String appointmentObjectName {get;set;}
    
    public String startDatetimeText {get;set;}
    public String endDatetimeText {get;set;}
    public Decimal duration {get;set;}
    public String errorMessage {get; set;}
        
    public APSD_AppointmentController() {
        configurationId = ApexPages.currentPage().getParameters().get('configurationId');
        serviceId = ApexPages.currentPage().getParameters().get('serviceId');
        locationId = ApexPages.currentPage().getParameters().get('locationId');
        providerId = ApexPages.currentPage().getParameters().get('providerId');
        
        customerDetail = new Member__c();
        customerFields = APSD_Utility.getCustomerFields();
        objectName = 'Member__c';
        
        appointmentDetail = new Appointment__c();
        appointmentFields = APSD_Utility.getAppointmentDetails();
        appointmentObjectName = 'Appointment__c';
        
        
        Appointment_Scheduler_Configuration__c appConfiguration = APSD_Utility.getConfiguration(configurationId);
        
        currentStartDate = Date.today();
        minCalendarDate = Date.today();
        previousButtonDisabled = true;
        nextButtonDisabled = false;
        
        slotDisplayFormat  = appConfiguration.Slot_Display_Format__c ?? 'hh:mm a';
        companyName = appConfiguration.Company_Name__c;
        maxCalendarDate = Date.today().addDays((Integer)appConfiguration.Availability_Window__c);
        bufferMinutes = APSD_Utility.getBufferMinutes(appConfiguration);
        
        getProviderWorkingSlot();
    }
    
    public void previousWeek(){
        currentStartDate = currentStartDate.addDays(-7);
        getProviderWorkingSlot();
    }
    
    public void nextWeek(){
        currentStartDate = currentStartDate.addDays(7);
        getProviderWorkingSlot();
    }
    
    public PageReference saveAppointment() {
        try {
            // Parse date and time values
            Datetime newStartTime = Datetime.valueOf(startDatetimeText);
            Datetime newEndTime = Datetime.valueOf(endDatetimeText);
            
            // Get Customer record type ID
            Id customerRTId = Schema.SObjectType.Member__c.getRecordTypeInfosByName().get('Customer').getRecordTypeId();
            
            // Check for overlapping appointments
            List<Appointment_Participant__c> overlappingParticipants = [
                SELECT Id, Appointment__r.Start_Date_Time__c, Appointment__r.End_Date_Time__c
                FROM Appointment_Participant__c
                WHERE Member__c = :providerId
                AND Appointment__r.Start_Date_Time__c < :newEndTime
                AND Appointment__r.End_Date_Time__c > :newStartTime
            ];
            
            // ✅ Validate required fields in field set using DescribeFieldResult
           /* Schema.FieldSet fs = Schema.SObjectType.Member__c.FieldSets.CustomerInfoForAppointmentBooking;
            List<String> missingFields = new List<String>();
            
            for (Schema.FieldSetMember f : fs.getFields()) {
                String fieldApi = f.getFieldPath();
                Object fieldValue = customerDetail.get(fieldApi);
                
                // ✅ Correct way to get field describe info
                Schema.SObjectField fieldToken = Schema.SObjectType.Member__c.fields.getMap().get(fieldApi);
                if (fieldToken != null) {
                    Schema.DescribeFieldResult describeResult = fieldToken.getDescribe();
                    if (!describeResult.isNillable() && (fieldValue == null || String.valueOf(fieldValue).trim() == '')) {
                        missingFields.add(f.getLabel());
                    }
                    
                }
            }
            
            
            // If required fields are missing, return error
            if (!missingFields.isEmpty()) {
                errorMessage = 'The following fields are required: ' + String.join(missingFields, ', ');
                return null;
            }
            */
            // If appointment slot is already taken, return error
            if (!overlappingParticipants.isEmpty()) { 
                errorMessage = System.Label.AppointmentAlreadyBooked;
                return null;
            }
            
            // Prepare and insert appointment
            Appointment__c appointment = appointmentDetail;
            appointment.Start_Date_Time__c = newStartTime;
            appointment.End_Date_Time__c = newEndTime;
            appointment.Start_Date_Time_Text__c = startDatetimeText;
            appointment.End_Date_Time_Text__c = endDatetimeText;
            appointment.Service__c = serviceId;
            appointment.Appointment_Date__c = newStartTime.date();
            appointment.Location__c = locationId;
            appointment.Status__c = 'Scheduled';
            appointment.Duration__c = duration;
            appointment.Appointment_Scheduler_Configuration__c = configurationId;
            
            customerDetail.RecordTypeId = customerRTId;
            
            insert customerDetail;
            insert appointment;
            
            // Insert participants
            List<Appointment_Participant__c> participantToInsert = new List<Appointment_Participant__c>();
            participantToInsert.add(new Appointment_Participant__c(
                Member__c = customerDetail.Id,
                Appointment__c = appointment.Id,
                Email__c = customerDetail.Email__c,
                Type__c = 'Customer'
            ));
            participantToInsert.add(new Appointment_Participant__c(
                Member__c = providerId,
                Appointment__c = appointment.Id
            ));
            insert participantToInsert;
            
            // Redirect to appointment detail page
            return new PageReference('/apex/APSD_AppointmentDetail?configurationId=' + configurationId + '&appointmentId=' + appointment.Id);
            
        } catch (Exception e) {
            errorMessage = e.getMessage();
        }
        return null;
    }

    
    public void getProviderWorkingSlot(){
        List<APSD_Slot> availableSlots = new List<APSD_Slot>();
        Map<string,Date> weekStartAndEndDate = APSD_Utility.getWeekStartAndEndDate(currentStartDate);
        Service__c serviceRecord = [SELECT Id, Duration__c FROM Service__c WHERE Id = :serviceId];
        duration = serviceRecord.Duration__c;
        
        Date weekStartDate = weekStartAndEndDate.get('startDate');
        Date weekEndDate = weekStartAndEndDate.get('endDate');
        
        previousButtonDisabled = weekStartDate < Date.today();
        nextButtonDisabled = weekEndDate > maxCalendarDate;
        
        calendarTitle = APSD_Utility.getCalendarTitle(DateTime.newInstance(weekStartDate, Time.newInstance(0, 0, 0, 0)),DateTime.newInstance(weekEndDate, Time.newInstance(0, 0, 0, 0)));
        Date slotWeekStartDate = weekStartDate < Date.today() ? Date.today() : weekStartDate;
        Date slotWeekEndDate = weekEndDate > maxCalendarDate ? maxCalendarDate : weekEndDate;
        Datetime bufferStartDatetime = Datetime.now().addMinutes(bufferMinutes);
        
        List<Workshift__c> workShifts = [SELECT Id, Name,Start_Date__c, End_Date__c, Monday__c, Monday_start_time__c, Monday_end_time__c, 
                                         Tuesday__c,Tuesday_start_time__c, Tuesday_end_time__c, Wednesday__c, Wednesday_start_time__c, Wednesday_end_time__c, 
                                         Thursday__c, Thursday_start_time__c, Thursday_end_time__c, Friday__c, Friday_start_time__c, Friday_end_time__c, 
                                         Saturday__c, Saturday_start_time__c, Saturday_end_time__c, Sunday__c, Sunday_start_time__c, Sunday_end_time__c
                                         FROM Workshift__c 
                                         WHERE Provider__c = :providerId AND Location__c = :locationId];
        
        List<APSD_Slot> listOfslot = APSD_Utility.createSlot(slotWeekStartDate , slotWeekEndDate, workShifts, duration,bufferStartDatetime,slotDisplayFormat);
        
        // Fetch existing appointment for this week and provider,
        
        list<Appointment__c> appointmentList = [SELECT Id, Start_Date_Time__c, End_Date_Time__c  
                                                FROM Appointment__c 
                                                WHERE Start_Date_Time__c <= :weekEndDate AND End_Date_Time__c >= :weekStartDate AND Status__c != 'Cancelled'];
        
        
        
        for (APSD_Slot slot : listOfslot) {
            Boolean isBooked = false;
            
            for (Appointment__c appt : appointmentList) {
                if (slot.startTime < appt.End_Date_Time__c && slot.endTime > appt.Start_Date_Time__c) {
                    isBooked = true;
                    break;
                }
            }
            if (!isBooked) {
                availableSlots.add(slot);
            }
        }
        
        
        
        Map<Date,WeekDayWrapper> weekdayWrapperByDate = new Map<Date,WeekDayWrapper>();
        weekdaywrapperlist = new List<WeekDayWrapper>();
        for(;weekStartDate <= weekEndDate; weekStartDate = weekStartDate.addDays(1)  ){
            WeekDayWrapper weekdayWrapper = new WeekDayWrapper(weekStartDate);
            weekdayWrapperByDate.put(weekStartDate,weekdayWrapper);
        }
        for(APSD_Slot s : availableSlots){
            Date slotDate = s.startTime.date();
            if(weekdayWrapperByDate.containsKey(slotDate)){
                WeekDayWrapper weekdayWrapper = weekdayWrapperByDate.get(s.startTime.date());
                weekdayWrapper.slots.add(s);
                weekdayWrapperByDate.put(s.startTime.date(),weekdayWrapper);
            }
        }
        weekdaywrapperlist.addAll(weekdayWrapperByDate.values());
    }
    
    //WeekdayWrapper class for slots.....
    public class WeekDayWrapper {
        public Date dateOfday {get;set;}
        public String weekDay {get;set;}
        public String dateLabel {get;set;}
        public List<APSD_Slot> slots {get;set;}
        
        public WeekDayWrapper(Date currentDate) {
            this.dateOfday = currentDate;
            this.dateLabel = (Datetime.newInstance(currentDate,Time.newInstance(3, 3, 3, 0))).format('dd MMM');
            this.weekday = (Datetime.newInstance(currentDate,Time.newInstance(3, 3, 3, 0))).format('EEE');
            this.slots = new List<APSD_Slot>();
        }        
    }  
}