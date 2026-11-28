public with sharing class ContactTriggerHandler {

    public static void afterInsertHandler(List<Contact> newRecords){
        Set<Id> contactIds = new Set<Id>();
        
        for(Contact contact : newRecords){
            if(contact.Stripe_Customer_Id__c == null){
                contactIds.add(contact.Id);
            }
        }
        ContactService.enqueueStripeCustomerCreation(contactIds);
    }





    /*public static void afterInsertHandler(Map<Id, Contact> newMap) {
            ContactService.enqueuePaymentLinkGeneration(newMap.keySet());

    }*/
}