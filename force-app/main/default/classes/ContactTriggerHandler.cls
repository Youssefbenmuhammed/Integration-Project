public with sharing class ContactTriggerHandler {
    
    public static void afterInsertHandler(Map<Id, Contact> newMap) {
        Set<Id> contactIds = newMap.keySet();
        ContactService.enqueuePaymentLinkGeneration(contactIds);
    }
}