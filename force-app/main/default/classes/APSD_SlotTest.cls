@isTest
private class APSD_SlotTest {

    @isTest
    static void testSlotConstructor() {
        // Define start and end datetime values
        Datetime start = Datetime.now();
        Datetime endDate = start.addMinutes(30);
        Boolean isBooked = false;
        String displayFormat = 'hh:mm a';

        // Create an APSD_Slot instance
        APSD_Slot slot = new APSD_Slot(start, endDate, isBooked, displayFormat);

        // Assertions
        System.assertEquals(start, slot.startTime, 'Start time should match');
        System.assertEquals(endDate, slot.endTime, 'End time should match');
        System.assertEquals(start.format(), slot.startTimeText, 'Start time text should be correctly formatted');
        System.assertEquals(endDate.format(), slot.endTimeText, 'End time text should be correctly formatted');
        System.assertEquals(start.format('yyyy-MM-dd HH:mm:ss'), slot.startTimeVal, 'Start time value format should be correct');
        System.assertEquals(endDate.format('yyyy-MM-dd HH:mm:ss'), slot.endTimeVal, 'End time value format should be correct');
        System.assertEquals(isBooked, slot.isBooked, 'isBooked should match the value passed');
        System.assertEquals(start.format(displayFormat), slot.displayLabel, 'Display label should match the display format');
    }
}