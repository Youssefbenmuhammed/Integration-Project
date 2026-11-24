public with sharing class ContactTriggerHandler {

    public static void afterInsertHandler(Map<Id, Contact> newMap) {
        /*try {
            ContactService.enqueuePaymentLinkGeneration(newMap.keySet());
        } catch (Exception e) {
            System.debug(LoggingLevel.ERROR, 'ENQUEUE FAILED: ' + e.getTypeName() + ' | ' + e.getMessage() + ' | ' + e.getStackTraceString());
            throw e;
        }*/
    }
}