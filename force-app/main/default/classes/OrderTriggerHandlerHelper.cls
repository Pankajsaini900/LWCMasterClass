public class OrderTriggerHandlerHelper {
    public static void createTasksForOrders(List<Order> newOrders) {
        
        System.debug('*** Starting createTasksForOrders ***');
        
        // Collection to store tasks
        List<Task> tasksToInsert = new List<Task>();
        
        // Loop through orders and create tasks
        for(Order ord : newOrders) {
            
            // Create task for each order
            Task newTask = new Task();
            newTask.Subject = 'Follow up on Order: ' + ord.OrderNumber;
            newTask.Status = 'Not Started';
            newTask.Priority = 'High';
            newTask.OwnerId = ord.OwnerId;
            newTask.WhatId = ord.Id;  // Link to Order
            newTask.ActivityDate = Date.today().addDays(2);  // Due in 2 days
            newTask.Description = 'Follow up with customer for Order ' + ord.OrderNumber;
            
            // Add to collection
            tasksToInsert.add(newTask);
        }
        
        // Single DML operation for all tasks
        if(!tasksToInsert.isEmpty()) {
            try {
                insert tasksToInsert;
                System.debug('✅ Successfully created ' + tasksToInsert.size() + ' tasks');
            } catch(DmlException e) {
                System.debug('❌ Error inserting tasks: ' + e.getMessage());
            }
        }
    }
    
    /**
* @description Sends confirmation emails to customers
* @param newOrders List of newly created Order records
*/
    public static void sendConfirmationEmails(List<Order> newOrders) {
        
        System.debug('*** Starting sendConfirmationEmails ***');
        
        // Step 1: Collect Contact IDs from orders
        Set<Id> contactIds = new Set<Id>();
        
        for(Order ord : newOrders) {
            if(ord.CustomerAuthorizedById != null) {  // Contact lookup field
                contactIds.add(ord.CustomerAuthorizedById);
            }
        }
        
        System.debug('📧 Found ' + contactIds.size() + ' unique contacts');
        
        // Return if no contacts
        if(contactIds.isEmpty()) {
            System.debug('⚠️ No contacts found, skipping email send');
            return;
        }
        
        // Step 2: Query contacts to get email addresses (Single SOQL)
        Map<Id, Contact> contactMap = new Map<Id, Contact>(
            [SELECT Id, Email, FirstName, LastName 
             FROM Contact 
             WHERE Id IN :contactIds 
             AND Email != null]
        );
        
        System.debug('📬 Found ' + contactMap.size() + ' contacts with valid emails');
        
        // Step 3: Create email messages
        List<Messaging.SingleEmailMessage> emailsToSend = new List<Messaging.SingleEmailMessage>();
        
        for(Order ord : newOrders) {
            
            // Check if order has valid contact with email
            if(ord.CustomerAuthorizedById != null && 
               contactMap.containsKey(ord.CustomerAuthorizedById)) {
                   
                   Contact customer = contactMap.get(ord.CustomerAuthorizedById);
                   
                   // Create email message
                   Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
                   
                   // Set recipient
                   email.setToAddresses(new String[] { customer.Email });
                   
                   // Set subject
                   email.setSubject('Order Confirmation - ' + ord.OrderNumber);
                   
                   // Set email body
                   String emailBody = 'Dear ' + customer.FirstName + ',\n\n';
                   emailBody += 'Thank you for your order!\n\n';
                   emailBody += 'Order Details:\n';
                   emailBody += '- Order Number: ' + ord.OrderNumber + '\n';
                   emailBody += '- Order Date: ' + ord.EffectiveDate + '\n';
                   emailBody += '- Total Amount: ₹' + ord.TotalAmount + '\n\n';
                   emailBody += 'We will process your order shortly.\n\n';
                   emailBody += 'Best regards,\n';
                   emailBody += 'Sales Team';
                   
                   email.setPlainTextBody(emailBody);
                   
                   // Optional: Set HTML body for better formatting
                   String htmlBody = '<html><body>';
                   htmlBody += '<p>Dear ' + customer.FirstName + ',</p>';
                   htmlBody += '<p>Thank you for your order!</p>';
                   htmlBody += '<h3>Order Details:</h3>';
                   htmlBody += '<ul>';
                   htmlBody += '<li><strong>Order Number:</strong> ' + ord.OrderNumber + '</li>';
                   htmlBody += '<li><strong>Order Date:</strong> ' + ord.EffectiveDate + '</li>';
                   htmlBody += '<li><strong>Total Amount:</strong> ₹' + ord.TotalAmount + '</li>';
                   htmlBody += '</ul>';
                   htmlBody += '<p>We will process your order shortly.</p>';
                   htmlBody += '<p>Best regards,<br/>Sales Team</p>';
                   htmlBody += '</body></html>';
                   
                   email.setHtmlBody(htmlBody);
                   
                   // Add to collection
                   emailsToSend.add(email);
               }
        }
        
        // Step 4: Send all emails in one operation
        if(!emailsToSend.isEmpty()) {
            try {
                Messaging.SendEmailResult[] results = Messaging.sendEmail(emailsToSend);
                
                // Check results
                Integer successCount = 0;
                Integer failureCount = 0;
                
                for(Messaging.SendEmailResult result : results) {
                    if(result.isSuccess()) {
                        successCount++;
                    } else {
                        failureCount++;
                        System.debug('❌ Email send error: ' + result.getErrors()[0].getMessage());
                    }
                }
                
                System.debug('✅ Successfully sent ' + successCount + ' emails');
                if(failureCount > 0) {
                    System.debug('⚠️ Failed to send ' + failureCount + ' emails');
                }
                
            } catch(Exception e) {
                System.debug('❌ Error sending emails: ' + e.getMessage());
            }
        }
    }
    
    /**
* @description Updates Total Orders count on related Accounts
* @param newOrders List of newly created Order records
*/
    public static void updateAccountOrderCounts(List<Order> newOrders) {
        
        System.debug('*** Starting updateAccountOrderCounts ***');
        
        // Step 1: Collect unique Account IDs
        Set<Id> accountIds = new Set<Id>();
        
        for(Order ord : newOrders) {
            if(ord.AccountId != null) {
                accountIds.add(ord.AccountId);
            }
        }
        
        System.debug('🏢 Found ' + accountIds.size() + ' unique accounts');
        
        // Return if no accounts
        if(accountIds.isEmpty()) {
            System.debug('⚠️ No accounts found, skipping update');
            return;
        }
        
        // Step 2: Use AggregateResult to count total orders per account
        // This is the MOST EFFICIENT way - Single SOQL query!
        Map<Id, Integer> accountOrderCountMap = new Map<Id, Integer>();
        
        for(AggregateResult ar : [SELECT AccountId, COUNT(Id) orderCount 
                                  FROM Order 
                                  WHERE AccountId IN :accountIds 
                                  GROUP BY AccountId]) {
                                      
                                      Id accId = (Id)ar.get('AccountId');
                                      Integer count = (Integer)ar.get('orderCount');
                                      accountOrderCountMap.put(accId, count);
                                      
                                      System.debug('📊 Account ' + accId + ' has ' + count + ' total orders');
                                  }
        
        // Step 3: Query accounts to update (needed for DML)
        List<Account> accountsToUpdate = new List<Account>();
        
        for(Account acc : [SELECT Id, Total_Orders__c 
                           FROM Account 
                           WHERE Id IN :accountIds]) {
                               
                               // Get count from map
                               Integer totalOrders = accountOrderCountMap.get(acc.Id);
                               
                               if(totalOrders != null) {
                                   // Update the field
                                   acc.Total_Orders__c = totalOrders;
                                   accountsToUpdate.add(acc);
                                   
                                   System.debug('📝 Updating Account ' + acc.Id + ' with ' + totalOrders + ' orders');
                               }
                           }
        
        // Step 4: Single DML operation to update all accounts
        if(!accountsToUpdate.isEmpty()) {
            try {
                update accountsToUpdate;
                System.debug('✅ Successfully updated ' + accountsToUpdate.size() + ' accounts');
            } catch(DmlException e) {
                System.debug('❌ Error updating accounts: ' + e.getMessage());
            }
        }
    }
}