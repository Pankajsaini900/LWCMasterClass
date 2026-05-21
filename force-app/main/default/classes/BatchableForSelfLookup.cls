public class BatchableForSelfLookup implements Database.Batchable<String>, Database.STATEFUL{
    public Set<String> finalObjectListForSelfLookup;
	public Iterable<String> start(Database.BatchableContext BC) {
        finalObjectListForSelfLookup = new Set<String>();
        return  new List<String>(Schema.getGlobalDescribe().keySet());
    }

    public void execute(Database.BatchableContext info, List<String> objectNames) {
        // Do something really expensive with the string!
        for(String objectApiName : objectNames){
            Schema.DescribeSObjectResult objDesc = Schema.getGlobalDescribe().get(objectApiName).getDescribe();
            for (Schema.SObjectField field : objDesc.fields.getMap().values()) {
                Schema.DescribeFieldResult fDesc = field.getDescribe();
                
                if (fDesc.getType() == Schema.DisplayType.REFERENCE) {
                    for (Schema.SObjectType refObj : fDesc.getReferenceTo()) {
                        if (refObj.getDescribe().getName() == objDesc.getName()) {
                            finalObjectListForSelfLookup.add(objDesc.getLabel());
                        }
                    }
                }
            }
        }
    }

    public void finish(Database.BatchableContext info) {
        Messaging.SingleEmailMessage message = new Messaging.SingleEmailMessage();
        message.toAddresses = new List<String>{'pankaj@orbinius.com'};
        message.htmlBody = String.join(finalObjectListForSelfLookup,',');
        message.subject = 'Self lookup object names';

        Messaging.SingleEmailMessage[] messages =   new List<Messaging.SingleEmailMessage> {message};
		Messaging.SendEmailResult[] results = Messaging.sendEmail(messages);

    }
}