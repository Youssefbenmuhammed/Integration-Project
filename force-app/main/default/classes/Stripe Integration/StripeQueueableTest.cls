@isTest
private with sharing class StripeQueueableTest {
    
    @isTest
    /** Verifies a small contact insert creates Stripe customer IDs. */
    static void testStripeCustomerCreation(){
        
        Test.setMock(HttpCalloutMock.class, new StripeCustomerServiceProjMock());
        
        List<Contact> contacts = new List<Contact>();
        
        for(Integer i = 1; i <= 10; i++){
            contacts.add(New Contact(FirstName = 'Mr', LastName = 'Stripe Customer ' + i, Email = 'Stripecustomer' + i + '@gmail.com'));
        }
        
        Test.startTest();
        insert contacts;
        Test.stopTest();
        
        List<Contact> updatedContacts = [SELECT Id, LastName, FirstName, Email, Stripe_Customer_Id__c FROM Contact];
        Set<Id> contactIds = new Set<Id>();
        
        for(Contact con : updatedContacts){
            contactIds.add(con.Id);
            Assert.isNotNull(con.Stripe_Customer_Id__c, 'A customer Id should be assigned');
        }
        Assert.areEqual(10, contactIds.size(), 'List size must be 10');
    }
    
    @isTest
    /** Verifies bulk contact creation saves successful sync statuses without errors. */
    static void testStripeBulkCustomerCreation(){
        
        Test.setMock(HttpCalloutMock.class, new StripeCustomerServiceProjMock());
        
        List<Contact> contacts = TestDataFactory.initializeContacts(200);
        
        Test.startTest();
        insert contacts;
        Test.stopTest();
        
        List<Contact> updatedContacts = [SELECT Id, LastName, FirstName, Email, Stripe_Customer_Id__c, Stripe_Sync_Status__c, Stripe_Sync_Error__c FROM Contact];
        Set<Id> contactIds = new Set<Id>();
        
        for(Contact con : updatedContacts){
            contactIds.add(con.Id);
            Assert.isNotNull(con.Stripe_Customer_Id__c, 'A customer Id should be assigned');
            Assert.areEqual('Synced', con.Stripe_Sync_Status__c, 'Expected field value to be Synced');
            Assert.isNull(con.Stripe_Sync_Error__c, 'Expected field value to be null');
        }
        Assert.areEqual(200, contactIds.size(), 'List size must be 200');
    }
    
    @isTest
    /** Verifies contacts without email are skipped and do not receive Stripe customer IDs. */
    static void testCreateCustomerWithoutEmail(){
        
        Test.setMock(HttpCalloutMock.class, new StripeCustomerServiceProjMock());
        
        List<Contact> contacts = TestDataFactory.initializeContactsWithoutEmail(10);
        
        Test.startTest();
        insert contacts;
        Test.stopTest();
        
        List<Contact> updatedContacts = [SELECT Id, LastName, FirstName, Email, Stripe_Customer_Id__c, Stripe_Sync_Status__c, Stripe_Sync_Error__c FROM Contact];
        Set<Id> contactIds = new Set<Id>();
        
        for(Contact con : updatedContacts){
            contactIds.add(con.Id);
            Assert.isNull(con.Stripe_Customer_Id__c, 'Expected contact not to have a customer Id');
            Assert.areEqual('Skipped', con.Stripe_Sync_Status__c, 'Expected field value to be Skipped');
        }
        Assert.areEqual(10, contactIds.size(), 'List size must be 10');
    }
    
    @isTest
    /** Verifies contacts already carrying Stripe customer IDs are not queued for creation. */
    static void testCreateDuplicateCustomer(){
        
        Test.setMock(HttpCalloutMock.class, new StripeCustomerServiceProjMock());
        
        List<Contact> contacts = TestDataFactory.initializeContactsWithCustomerId(5);
        
        Test.startTest();
        insert contacts;
        Test.stopTest();
        
        List<Contact> updatedContacts = [SELECT Id, LastName, FirstName, Email, Stripe_Customer_Id__c, Stripe_Sync_Status__c, Stripe_Sync_Error__c FROM Contact];
        for(Contact con : updatedContacts){
            Assert.areEqual('Not sent', con.Stripe_Sync_Status__c, 'Expected field value to be Not sent');
        }
        List<AsyncApexJob> result = [SELECT Id, Status, NumberOfErrors FROM AsyncApexJob WHERE ApexClass.Name = 'StripeQueueable' AND JobType = 'Queueable'];
        Assert.isTrue(result.isEmpty(), 'List should be empty');
    }

    @isTest
    /** Verifies contacts with existing IDs, valid email, and missing email follow their respective paths. */
    static void testCreateCustomerMultipleScenarios(){
        
        Test.setMock(HttpCalloutMock.class, new StripeCustomerServiceProjMock());
        
        List<Contact> contacts = TestDataFactory.initializeContactsWithCustomerId(5);
        List<Contact> contacts1 = TestDataFactory.initializeContacts(50);
        List<Contact> contacts2 = TestDataFactory.initializeContactsWithoutEmail(50);
        
        List<Contact> allContacts = new List<Contact>();
        allContacts.addAll(contacts);
        allContacts.addAll(contacts1);
        allContacts.addAll(contacts2);
        Test.startTest();
        insert allContacts;
        Test.stopTest();
        
        List<Contact> updatedContacts = [SELECT Id, LastName, FirstName, Email, Stripe_Customer_Id__c, Stripe_Sync_Status__c, Stripe_Sync_Error__c FROM Contact];
        Integer skippedContacts = 0;
        Integer syncedContacts = 0;
        Integer notSentCount = 0;
        
        for(Contact contact : updatedContacts){
            if(contact.Stripe_Sync_Status__c == 'Synced'){
                syncedContacts++;
            } else if(contact.Stripe_Sync_Status__c == 'Not sent'){
                notSentCount++;
            } else if(contact.Stripe_Sync_Status__c == 'Skipped'){
                skippedContacts++;
            }
        }
        Assert.areEqual(50, syncedContacts, '50 Contacts should have status Synced');
        Assert.areEqual(50, skippedContacts, '50 Contacts should have status Skipped');
        Assert.areEqual(5, notSentCount, '5 Contacts should have status Not sent');
        Assert.areEqual(105, updatedContacts.size(), '150 Contact should be inserted');
    }
}