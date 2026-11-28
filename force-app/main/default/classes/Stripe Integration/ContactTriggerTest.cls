@isTest
public with sharing class ContactTriggerTest {
    
    @isTest
    static void testAfterInsertTrigger() {

        // Create a test contact
        Contact testContact = new Contact(LastName = 'Test', Email = 'test@example.com');
        insert testContact;
    }
}