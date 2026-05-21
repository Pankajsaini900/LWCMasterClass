public with sharing class AccountRecordController {


    @AuraEnabled(cacheable=true)
    public static List<Account> getAccount() {
        return [
            SELECT Id, Name, AccountNumber, BillingStreet, Type
            FROM Account
            LIMIT 10
        ];
    }

    @AuraEnabled
    public static Boolean validateUser(String email, String password) {

        List<Authorized_User__mdt> users = [
            SELECT Label, Password__c
            FROM Authorized_User__mdt
            WHERE Label = :email
            LIMIT 1
        ];

        if (users.isEmpty()) {
            return false;
        }

        if (users[0].Password__c != password) {
            return false;
        }

        String otp = generateOTP();

        User_OTP__c otpRec = new User_OTP__c(
            Email__c = email,
            OTP__c = otp,
            Attempt_Count__c = 0
        );

        upsert otpRec Email__c;

        sendOTPEmail(email, otp);

        return true;
    }

    @AuraEnabled
    public static Boolean verifyOtp(String email, String enteredOtp) {

        User_OTP__c rec = [
            SELECT OTP__c, Attempt_Count__c
            FROM User_OTP__c
            WHERE Email__c = :email
            LIMIT 1
        ];

        if (rec.OTP__c != enteredOtp) {
            rec.Attempt_Count__c++;
            update rec;
            return false;
        }

        delete rec;
        return true;
    }

    private static String generateOTP() {
        Integer otp = Math.mod(Math.abs(Crypto.getRandomInteger()), 1000000);
        return String.valueOf(otp).leftPad(6, '0');
    }

    private static void sendOTPEmail(String toEmail, String otp) {
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(new String[] { toEmail });
        mail.setSubject('Your Login OTP');
        mail.setHtmlBody(
            'Hello,<br/><br/>' +
            'Your OTP is <b>' + otp + '</b>.<br/>' +
            'This OTP will expire in 5 minutes.<br/><br/>' +
            'Regards,<br/>Salesforce Team'
        );

        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });
    }
}