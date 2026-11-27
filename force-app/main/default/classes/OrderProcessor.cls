public with sharing class OrderProcessor {

    public static void processOrder(String orderId){
        
        Logger.info('Starting order processing for: ' + orderId);
        Logger.warn('Order validation pending');
        Logger.info('Order processing completed for: ' + orderId);
        Logger.saveLog();
    }
}