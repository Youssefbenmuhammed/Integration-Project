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

        List<Contact> contactList= [SELECT Id,LastName from Contact WHERE AccountId = :acc.Id];

        Assert.areEqual(expectedSize, contactList.size(), 'The List size should be 200');
        //make sure to check a field value not just the list size
        List<Contact> contacts= [SELECT Id,LastName from Contact WHERE AccountId = :acc.Id
                                    AND LastName LIKE '%200%'];
        Assert.isFalse(contacts.isEmpty(), 'The List shoud not be Empty');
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
        Assert.isTrue(con[0].LastName == 'Number 1', 'Last Name should be Number 1');
    }

    //testing partial insert method
    @isTest
    static void testInsertWithPartialSuccess(){

        List<Contact> contactList = new List<Contact>();
        contactList.add(new Contact(LastName='Joe', Email='ABC1@gmail.com'));
        contactList.add(new Contact(LastName='Layla', Email='ABC2@gmail.com'));
        contactList.add(new Contact(LastName='Belal', Email='ABC3@gmail.com'));
        contactList.add(new Contact(FirstName='Adam', Email='ABC4@gmail.com'));

        Test.startTest();
        Map<String, Integer> failedAndInsertedContactsCount = ContactServiceClaude.insertWithPartialSuccess(contactList);
        Test.stopTest();

        List<Contact> contacts = [SELECT Id FROM Contact];
        Assert.areEqual(3, failedAndInsertedContactsCount.get('success'), 'The success count should be 3');
        Assert.areEqual(1, failedAndInsertedContactsCount.get('failure'), 'The failed records should be 1');
        Assert.areEqual(3, contacts.size(), 'Only the 3 valid contacts should be saved');
    }
}