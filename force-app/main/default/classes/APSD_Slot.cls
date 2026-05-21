public class APSD_Slot {
    public Datetime startTime { get; set; }
    public Datetime endTime { get; set; }
    
    public String startTimeText {get;set;}
    public String endTimeText {get;set;}
    
    public String startTimeVal {get;set;}
    public String endTimeVal {get;set;}
    
    public Boolean isBooked { get; set; }
    public String displayLabel {get;set;}
    
    public APSD_Slot(Datetime startTime, Datetime endTime, Boolean isBooked, String displayFormat) {
        this.startTime = startTime;
        this.endTime = endTime;
        
        this.startTimeText = startTime.format();
        this.endTimeText = endTime.format();
        
        this.startTimeVal = startTime.format('yyyy-MM-dd HH:mm:ss');
        this.endTimeVal = endTime.format('yyyy-MM-dd HH:mm:ss');
        
        this.isBooked = isBooked;
        this.displayLabel = startTime.format(displayFormat);
    }
}