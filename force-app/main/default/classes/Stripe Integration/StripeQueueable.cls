    public with sharing class StripeQueueable implements Queueable, Database.AllowsCallouts{
        
        private Set<Id> contactIds;
        private static final Integer CHUNK_SIZE = 100;
        
        public StripeQueueable(Set<Id> contactIds){
            this.contactIds = contactIds;
        }
        
        public void execute(QueueableContext context) {
            Logger.debug('Depth: ' + AsyncInfo.getCurrentQueueableStackDepth() + ' / Max: ' + AsyncInfo.getMaximumQueueableStackDepth());
            List<Contact> contacts = queryContacts();
            processContacts(contacts);
            Logger.saveLog();
        }
        
        private List<Contact> queryContacts(){
            return [SELECT Id, FirstName, LastName, Email FROM Contact WHERE Id IN :contactIds AND Stripe_Customer_Id__c = null];
        }
        
        private void processContacts(List<Contact> contactList){
            List<Contact> firstChunkToProcess = new List<Contact>();
            Set<Id> remainingContactsToEnqueue = new Set<Id>();
            
            for(Contact con : contactList){
                if(firstChunkToProcess.size() < CHUNK_SIZE){
                    firstChunkToProcess.add(con);
                } else {
                    remainingContactsToEnqueue.add(con.Id);
                }
            }
            invokeStripeCustomerCreation(firstChunkToProcess);
            chainRemainingContacts(remainingContactsToEnqueue);    
        }


        private void invokeStripeCustomerCreation(List<Contact> contacts){
            
            StripeCustomerServiceProj stripeService = new StripeCustomerServiceProj();
            
            for(Contact contact : contacts){
                if(contact.Email == null || String.isBlank(contact.Email)){
                    contact.Stripe_Sync_Status__c = 'Skipped';
                    Logger.debug('Contact with Id ' + contact.Id + ' does not have an email address. Skipping Stripe customer creation.');
                } else {
                    String fullName = contact.firstName != null? contact.firstName + ' ' + contact.lastName : contact.lastName;
                    try{
                        String customerId = stripeService.createStripeCustomer(fullName, contact.Email);
                            setFieldsForSyncedContacts(contact, customerId);
                            Logger.debug('Stripe customer created for contact with Id ' + contact.Id + '. Stripe Customer ID: ' + customerId);
                    } catch(Exception e){
                        markContactAsFailed(contact, e.getMessage());
                    }
                } 
            }
            updateContacts(contacts);
        }
        
        
        private void setFieldsForSyncedContacts(Contact contact, String customerId){
            contact.Stripe_Customer_Id__c = customerId;
            contact.stripe_Sync_Status__c = 'Synced';
            contact.Stripe_Sync_Error__c = '';
        }
        
        private void markContactAsFailed(Contact contact, String errorMessage){
            contact.stripe_Sync_Status__c = 'Failed';
            contact.Stripe_Sync_Error__c = errorMessage;
            
        }
        
        private void updateContacts(List<Contact> contactsToUpdate){
            Database.SaveResult[] results = Database.update(contactsToUpdate, false);
            for(Integer i = 0; i < results.size(); i++){
                if(!results[i].isSuccess()){
                    for(Database.Error err : results[i].getErrors()){
                        Logger.error('Failed to update Contact: ' + contactsToUpdate[i].Id + ', Error: ' + err.getMessage());
                    }
                }
            }
        }
        
        private void chainRemainingContacts(Set<Id> remainingContacts){
            if(!remainingContacts.isEmpty()){
                System.enqueueJob(new StripeQueueable(remainingContacts));
            }
        }
    }