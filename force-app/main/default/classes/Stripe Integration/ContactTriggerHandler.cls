public with sharing class ContactTriggerHandler {

    public static Boolean bypassTrigger = false;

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