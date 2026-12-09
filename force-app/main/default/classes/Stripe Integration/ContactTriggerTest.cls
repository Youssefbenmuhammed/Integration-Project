@isTest
public with sharing class ContactTriggerTest {
    
    @isTest
    // Inserts a contact to exercise the after-insert trigger path.
    static void testAfterInsertTrigger() {

        // Create a test contact
        Contact testContact = new Contact(LastName = 'Test', Email = 'test@example.com');
        insert testContact;
    }
}