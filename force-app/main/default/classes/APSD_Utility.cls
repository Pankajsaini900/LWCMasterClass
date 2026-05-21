public class APSD_Utility {
	
    //getting values from CustomerInfoForAppointmentBooking Field Sets (Member__C).
    public static List<String> getCustomerFields(){
        List<String> fields = new List<String>();
        for(Schema.FieldSetMember fsMember: Schema.SObjectType.Member__c.fieldSets.getMap().get('CustomerInfoForAppointmentBooking').getFields()){
           fields.add(fsMember.getFieldPath());
		}
        return fields;
    }
    
    
    //getting values from AppointmentConfirmation Screen Field Set(Appointment__c).
    public static List<String> getAppointmentConfirmationScreenDetails() {
        List<String> fields = new list<String>();
        for(Schema.FieldSetMember fsAppointment : Schema.SObjectType.Appointment__c.fieldSets.getMap().get('AppointmentDetailOnConfirmationScreen').getFields()){
            fields.add(fsAppointment.getFieldPath());
        }
        return fields;
    }
    
    //getting values from AppointmentBooking Field Set(Appointment__c).
    public static List<String> getAppointmentDetails() {
        List<String> fields = new list<String>();
        for(Schema.FieldSetMember fsAppointment : Schema.SObjectType.Appointment__c.fieldSets.getMap().get('AppointmentBooking').getFields()){
            fields.add(fsAppointment.getFieldPath());
        }
        return fields;
    }
    //creting slots...
    public static List<APSD_Slot> createSlot(Date weekStartDate, Date weekEndDate, List<Workshift__c> workShifts, Decimal duration, Datetime bufferStartDatetime,String slotDisplayFormat) {
        List<APSD_Slot> listOfslot = new List<APSD_Slot>();
        DateTime current = Date.today();
        
        boolean isOvernightSlotCreatedForPreviousWeekLastDay = false;
        while(weekStartDate <= weekEndDate){  // Creating Week day
            String weekday = DateTime.newInstance(weekStartDate, Time.newInstance(0, 0, 0, 0)).format('EEEE');
            for (Workshift__c shift : workShifts) {
                boolean isOverNightShift = (Time)shift.get(weekday+'_Start_Time__c') > (Time)shift.get(weekday+'_End_Time__c');
                boolean isWithinWorkshift = weekStartDate >= shift.Start_Date__c && weekStartDate <= shift.End_Date__c;
                if(isWorking(weekday,shift) == false || isWithinWorkshift == false){
                    continue;
                }
                
                
                Datetime slotStartDateTime  = Datetime.newInstance(weekStartDate,(Time)shift.get(weekday+'_Start_Time__c')); // 10:00 AM
                Datetime slotEndDateTime  = Datetime.newInstance(weekStartDate,(Time)shift.get(weekday+'_End_Time__c')); // 1:00 AM
                if(isOverNightShift){
                    slotEndDateTime = slotEndDateTime.addDays(1);
                }
                
                while(slotStartDateTime < slotEndDateTime){ // Creating slots
                    Datetime slotEndDatetimeLocal = slotStartDateTime.addMinutes((Integer)duration);
                    if(slotEndDatetimeLocal <= slotEndDateTime && slotStartDateTime >= bufferStartDatetime){
                        listOfslot.add(new APSD_Slot(slotStartDateTime,slotEndDatetimeLocal,false,slotDisplayFormat));
                    }
                    slotStartDateTime = slotEndDatetimeLocal;
                }
                if(isOvernightSlotCreatedForPreviousWeekLastDay == false && isOverNightShift){
                    isOvernightSlotCreatedForPreviousWeekLastDay = true;
                    slotStartDateTime  = Datetime.newInstance(weekStartDate.addDays(-1),(Time)shift.get(weekday+'_Start_Time__c')); // 10:00 AM
                    slotEndDateTime  = Datetime.newInstance(weekStartDate.addDays(-1),(Time)shift.get(weekday+'_End_Time__c')); // 1:00 AM
                    slotEndDateTime = slotEndDateTime.addDays(1);
                    
                    while(slotStartDateTime < slotEndDateTime){ // Creating slots
                        Datetime slotEndDatetimeLocal = slotStartDateTime.addMinutes((Integer)duration);
                        if(slotEndDatetimeLocal <= slotEndDateTime && slotStartDateTime >= bufferStartDatetime){
                            listOfslot.add(new APSD_Slot(slotStartDateTime,slotEndDatetimeLocal,false,slotDisplayFormat));
                        }
                        slotStartDateTime = slotEndDatetimeLocal;
                    }
                }
                
                
            }
            weekStartDate = weekStartDate.addDays(1);
        }
        return listOfslot;
    }
    
    //This function will get week start date and week end date of current date...
   	public static map<string,Date> getWeekStartAndEndDate(Date currentDate) {
        Map<String, Date> startAndEndDayByDate = new Map<String, Date>();
        
        Date startOfWeek = currentDate.toStartOfWeek();
        
        startAndEndDayByDate.put('startDate', startOfWeek);
        startAndEndDayByDate.put('endDate', startOfWeek.addDays(6));
        
        return startAndEndDayByDate;
    } 
    
    //checking provider is working on current day...
    public static boolean isWorking(String weekday, Workshift__c workshift){
        return (boolean)workshift.get(weekday+'__c');       
    }
    
    //getting values of Appointment_Scheduler_Configuration__c 
    public static Appointment_Scheduler_Configuration__c getConfiguration(Id configurationId){
        return [SELECT Id, Service_Configuration__c, Available_Services__c,
                Company_Logo__c, Company_Name__c, Company_Tagline__c,Availability_Window__c,
                Buffer_Period__c, Buffer_Period_Unit__c,Slot_Display_Format__c
                FROM Appointment_Scheduler_Configuration__c
                WHERE Id = :configurationId LIMIT 1];
    }
    
    //getting buffer Minutes accourding buffer period
    public static integer getBufferMinutes(Appointment_Scheduler_Configuration__c appConfiguration){
        Integer bufferTimeInMinutes = (Integer)(appConfiguration.Buffer_Period__c ?? 0);
        switch on appConfiguration.Buffer_Period_Unit__c {
            when 'Minutes' {        
                
            }   
            when 'Hours' {      
                bufferTimeInMinutes *= 60;
            }
            when 'Days' {
                bufferTimeInMinutes *= 60*24;
            }
        }
        return bufferTimeInMinutes;
    }
    
    //getting calender Title
    public static string getCalendarTitle(Datetime startDate , Datetime endDate){
        String calendarTitle = '';
        String startMonth =  startDate.format('MMMM');//june
        String startMonthYear = startDate.format('yyyy');//25
        
        String endMonth = endDate.format('MMMM');//june
        String endMonthYear = endDate.format('yyyy');//25
        
        if(startMonth == endMonth && startMonthYear == endMonthYear){
            calendarTitle = startMonth + ' ' + startMonthYear;
        }else if(startMonthYear == endMonthYear) {
            calendarTitle = startMonth + ' - ' + endMonth + ' ' + startMonthYear;
        }else {
            calendarTitle = startMonth + ' ' + startMonthYear + ' - ' + endMonth + ' ' + endMonthYear;
        }
        return calendarTitle;
    }
    
}