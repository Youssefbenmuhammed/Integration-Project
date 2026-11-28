public with sharing class StripeQueueable implements Queueable, Database.AllowsCallouts{
    private Set<Id> contactIds;
    
    public StripeQueueable(Set<Id> contactIds){
        this.contactIds = contactIds;
    }
    
    public void execute(QueueableContext context) {
        createStripeCustomer();
    }
    
    
    
    private void createStripeCustomer(){
        
        Contact[] contacts = [SELECT Id, FirstName, LastName, Email FROM Contact WHERE Id IN :contactIds AND Stripe_Customer_Id__c = null];
        
        for(Contact contact : contacts){
            if(contact.Email == null){
                contact.Stripe_Sync_Status__c = 'Skipped';
                Logger.debug('Contact with Id ' + contact.Id + ' does not have an email address. Skipping Stripe customer creation.');
                Logger.saveLog();
            } else {
                String fullName = contact.firstName != null? contact.firstName + ' ' + contact.lastName : contact.lastName;
                StripeCustomerServiceProj stripeService = new StripeCustomerServiceProj();
                String customerId = stripeService.createStripeCustomer(fullName, contact.Email);
                if(customerId != null){
                    contact.Stripe_Customer_Id__c = customerId;
                    contact.stripe_Sync_Status__c = 'Synced';
                    Logger.debug('Stripe customer created for contact with Id ' + contact.Id + '. Stripe Customer ID: ' + customerId);
                    Logger.saveLog();
                } else {
                    contact.stripe_Sync_Status__c = 'Failed';
                    Logger.debug('Failed to create Stripe customer for contact with Id ' + contact.Id);
                    Logger.saveLog();
                }
            } 
        }
        update contacts;
    }
}


/*if(contact.Email == null){
contact.Stripe_Sync_Status__c = 'Skipped';
Logger.debug('Contact with Id ' + contact.Id + ' does not have an email address. Skipping Stripe customer creation.');
Logger.saveLog();
}*/