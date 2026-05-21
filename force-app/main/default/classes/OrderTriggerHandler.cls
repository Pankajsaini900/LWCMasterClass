public class OrderTriggerHandler {
    
    public static void automateOrderProcessingWorkflow(List<Order> newOrderList) {	
        OrderTriggerHandlerHelper.createTasksForOrders(newOrderList);
        OrderTriggerHandlerHelper.sendConfirmationEmails(newOrderList);
        OrderTriggerHandlerHelper.updateAccountOrderCounts(newOrderList);
    }
}