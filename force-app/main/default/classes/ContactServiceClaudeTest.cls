@isTest
private with sharing class ContactServiceClaudeTest {

    @isTest
    static void createContactsForAccountPositive(){

        Integer expectedSize = 200;
        Account acc = new Account(Name = 'Test Account');
        insert acc;

        Test.startTest();
        ContactServiceClaude.createContactsForAccount(acc.Id, 200);
        Test.stopTest();

        List<Contact> contacts= [SELECT Id,LastName from Contact WHERE AccountId = :acc.Id];

        Assert.areEqual(expectedSize, contacts.size(), 'The List size should be 200');
        //make sure to check a field value not just the list size
        Assert.isTrue(contacts[199].LastName.contains('200'));
    }

    @isTest
    static void createContactsForAccount_NoAccId(){

        Test.startTest();
        try{
            ContactServiceClaude.createContactsForAccount(null, 150);
            Assert.fail('Expected an exception to be thrown');
        }catch(ContactServiceClaude.ContactServiceException e){
            Assert.isTrue(e.getMessage().contains('Account Id is required'));
        }
        Test.stopTest();
    }

    @isTest
    static void createContactsForAccount_NullCount(){

        Account acc = new Account(Name = 'Test Account');
        insert acc;

        Test.startTest();
        try{
            ContactServiceClaude.createContactsForAccount(acc.Id, null);
            Assert.fail('Expected an exception to be thrown');
        }catch(ContactServiceClaude.ContactServiceException e){
            Assert.isTrue(e.getMessage().contains('Count must be between 1 and 200'));
        }
        Test.stopTest();
    }

    @isTest
    static void createContactsForAccount_ExcessCountLimit(){

        Account acc = new Account(Name = 'Test Account');
        insert acc;

        Test.startTest();
        try{
            ContactServiceClaude.createContactsForAccount(acc.Id, 201);
            Assert.fail('Expected an exception to be thrown');
        }catch(ContactServiceClaude.ContactServiceException e){
            Assert.isTrue(e.getMessage().contains('Count must be between 1 and 200'));
        }
        Test.stopTest();
    }

    @isTest
    static void createContactsForAccount_BelowCountLimit(){

        Account acc = new Account(Name = 'Test Account');
        insert acc;

        Test.startTest();
        try{
            ContactServiceClaude.createContactsForAccount(acc.Id, 0);
            Assert.fail('Expected an exception to be thrown');
        }catch(ContactServiceClaude.ContactServiceException e){
            Assert.isTrue(e.getMessage().contains('Count must be between 1 and 200'));
        }
        Test.stopTest();
    }

    @isTest
    static void createContactsForAccount_WithCountOne(){

        Account acc = new Account(Name = 'Test Account');
        insert acc;

        Test.startTest();
            ContactServiceClaude.createContactsForAccount(acc.Id, 1);
        Test.stopTest();

        List<Contact> con = [SELECT Id, LastName FROM Contact WHERE AccountId = :acc.Id];

        Assert.areEqual(1, con.size(), 'Inserted Contact must be only 1');
        Assert.isTrue(con[0].LastName.contains('1'), 'Last Name should contain 1');
    }
}