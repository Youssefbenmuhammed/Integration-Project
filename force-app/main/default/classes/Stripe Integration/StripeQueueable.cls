    public with sharing class StripeQueueable implements Queueable, Database.AllowsCallouts{
        
        private Set<Id> contactIds;
        /** Maximum number of contacts processed by one queueable execution. */
        private static final Integer CHUNK_SIZE = 100;
        
        /** Stores the contact IDs to synchronize with Stripe. */
        public StripeQueueable(Set<Id> contactIds){
            this.contactIds = contactIds;
        }
        
        /** Loads eligible contacts, creates Stripe customers, and queues any remaining contacts. */
        public void execute(QueueableContext context) {
            Logger.debug('Depth: ' + AsyncInfo.getCurrentQueueableStackDepth() + ' / Max: ' + AsyncInfo.getMaximumQueueableStackDepth());
            List<Contact> contacts = queryContacts();
            processContacts(contacts);
            Logger.saveLog();
        }
        
        /** Retrieves requested contacts that do not already have a Stripe customer ID. */
        private List<Contact> queryContacts(){
            return [SELECT Id, FirstName, LastName, Email FROM Contact WHERE Id IN :contactIds AND Stripe_Customer_Id__c = null];
        }
        
        /** Splits contacts into the current batch and any contacts that need a chained job. */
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


        /** Creates Stripe customers where email is available and updates each contact's sync outcome. */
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
        
        
        /** Stores the Stripe customer ID and marks a successfully synchronized contact. */
        private void setFieldsForSyncedContacts(Contact contact, String customerId){
            contact.Stripe_Customer_Id__c = customerId;
            contact.stripe_Sync_Status__c = 'Synced';
            contact.Stripe_Sync_Error__c = '';
        }
        
        /** Stores the failure status and error message for a contact whose Stripe callout failed. */
        private void markContactAsFailed(Contact contact, String errorMessage){
            contact.stripe_Sync_Status__c = 'Failed';
            contact.Stripe_Sync_Error__c = errorMessage;
            
        }
        
        /** Saves contact sync results and logs any record-level update failures. */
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
        
        /** Enqueues another job when there are contacts left after processing the current batch. */
        private void chainRemainingContacts(Set<Id> remainingContacts){
            if(!remainingContacts.isEmpty()){
                System.enqueueJob(new StripeQueueable(remainingContacts));
            }
        }
    }