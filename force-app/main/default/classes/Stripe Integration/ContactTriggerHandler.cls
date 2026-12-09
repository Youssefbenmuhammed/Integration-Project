public with sharing class ContactTriggerHandler {

    /** Lets tests suppress the after-insert Stripe sync when creating fixture contacts. */
    public static Boolean bypassTrigger = false;

    /** Queues contacts that do not yet have a Stripe customer ID, unless trigger work is bypassed. */
    public static void afterInsertHandler(List<Contact> newRecords){
        if(bypassTrigger){
            return;
        }
        Set<Id> contactIds = new Set<Id>();
        
        for(Contact contact : newRecords){
            if(contact.Stripe_Customer_Id__c == null){
                contactIds.add(contact.Id);
            }
        }
        if(!contactIds.isEmpty()){
            ContactService.enqueueStripeCustomerCreation(contactIds);
        }
    }





    /*public static void afterInsertHandler(Map<Id, Contact> newMap) {
            ContactService.enqueuePaymentLinkGeneration(newMap.keySet());

    }*/
}