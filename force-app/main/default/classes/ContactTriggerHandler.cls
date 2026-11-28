public with sharing class ContactTriggerHandler {

    public static void afterInsertHandler(Map<Id, Contact> newMap) {
        ContactService.enqueueStripeCustomerCreation(newMap.keySet());
    }





    /*public static void afterInsertHandler(Map<Id, Contact> newMap) {
            ContactService.enqueuePaymentLinkGeneration(newMap.keySet());

    }*/
}