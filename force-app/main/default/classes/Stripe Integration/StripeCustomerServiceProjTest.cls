@isTest
public with sharing class StripeCustomerServiceProjTest {

    /** Verifies that inserting a contact creates and saves its Stripe customer ID and sync status. */
    @isTest
    static void testCreateStripeCustomer() {

        String expectedCustomerId = 'cus_test123';
        Test.setMock(HttpCalloutMock.class, new StripeCustomerServiceProjMock());

        Contact testContact = new Contact(LastName = 'Test Stripe Customer', Email = 'test@gmail.com');

        Test.startTest();
        insert testContact;
        Test.stopTest();

        Contact insertedContact = [SELECT Id, Stripe_Customer_Id__c, Stripe_Sync_Status__c FROM Contact WHERE Id = :testContact.Id LIMIT 1];

        Assert.areEqual(expectedCustomerId, insertedContact.Stripe_Customer_Id__c, 'Stripe Customer ID should be set correctly.');
        Assert.areEqual('Synced', insertedContact.Stripe_Sync_Status__c, 'Stripe Sync Status should be set to Synced.');
    }
}