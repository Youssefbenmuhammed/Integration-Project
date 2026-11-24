@isTest
private with sharing class AccountDmlServiceTest {

    @isTest
    static void testCreateAccounts_Positive(){

        List<String> accountNames = new List<String>{'Acme', 'Globex', 'Initech'};

        Test.startTest();
        AccountDmlService.createAccounts(accountNames);
        Test.stopTest();

        List<Account> createdAccounts = [SELECT Id, Name FROM Account WHERE Name IN :accountNames];
        Assert.areEqual(accountNames.size(), createdAccounts.size(), 'The number of created accounts should match the input list size.' );
    }

    @isTest
    static void testCreateAccounts_BlankName(){

        List<String> accountNames = new List<String>{'', 'Globex', 'Initech'};

        Test.startTest();
        try{
            AccountDmlService.createAccounts(accountNames);
            Assert.fail('Expected AccountDmlServiceException was not thrown.');
        } catch(AccountDmlService.AccountDmlServiceException e){
            // Expected exception
            Assert.isTrue(e.getMessage().contains('Account name cannot be null or empty'), 'Expected exception message to contain "Account name cannot be null or empty".');
        }

        // enhanced this by making sure no partial inserts happen when a blank name is provided.
        List<Account> createdAccounts = [SELECT Id, Name FROM Account WHERE Name IN :accountNames];
        Assert.areEqual(0, createdAccounts.size(), 'No accounts should be created when a blank name is provided.');
        Test.stopTest();
    }

    @isTest
    static void testCreateAccounts_NullList(){

        List<String> accountNames = null;

        Test.startTest();
        try{
            List<Account> createdAccounts = AccountDmlService.createAccounts(accountNames);
            Assert.fail('Expected AccountDmlServiceException was not thrown.');
        } catch(AccountDmlService.AccountDmlServiceException e){
            // Expected exception
            Assert.isTrue(e.getMessage().contains('Account names list'), 'Expected exception message to contain \'Account names list\'');
        }
        Test.stopTest();
    }

    @isTest
    static void testMarkAsCustomer_Positive(){

        List<Account> accounts = new List<Account>{new Account(Name = 'Acme'), new Account(Name = 'Globex')};
        insert accounts;

        Set<Id> accountIds = new Set<Id>();
        for(Account acc : accounts){
            accountIds.add(acc.Id);
        }        

        Test.startTest();
        AccountDmlService.markAsCustomer(accountIds);
        Test.stopTest();

        List<Account> updatedAccounts = [SELECT Id, Type FROM Account WHERE Id IN :accountIds];

        //used isFalse and made sure the assert statements are in good orders
        Assert.isFalse(updatedAccounts.isEmpty(), 'Inserted accounts should not be empty after update.');
        Assert.areEqual(accountIds.size(), updatedAccounts.size(), 'The number of updated accounts should match the input Ids set size.');

        for(Account acc : updatedAccounts){
            Assert.areEqual('Customer - Direct', acc.Type, 'The account type should be updated to "Customer - Direct".');
        }
        
    }

    @isTest
    static void testMarkAsCustomer_NullSet(){
        Set<Id> accountIds;

        Test.startTest();
        try {
            AccountDmlService.markAsCustomer(accountIds);
            Assert.fail('Expected AccountDmlServiceException was not thrown.');
        } catch(AccountDmlService.AccountDmlServiceException e){
            // Expected exception
            Assert.isTrue(e.getMessage().contains('Account Ids set cannot'), 'Expected exception message to contain "Account Ids set cannot".');
        }
        Test.stopTest();
    }

    @isTest
    static void testMarkAsCustomer_BadIdValue(){

        Account acc = new Account(Name = 'Acme');
        insert acc;
        delete acc;

        Set<Id> badIds = new Set<Id>{acc.Id};

        Test.startTest();
        try {
            AccountDmlService.markAsCustomer(badIds);
            Assert.fail('Expected AccountDmlServiceException was not thrown.');
        } catch(AccountDmlService.AccountDmlServiceException e){
            // Expected exception
            Assert.isTrue(e.getMessage().contains('No accounts found for the provided Ids'), 'Expected exception message to contain "No accounts found for the provided Ids".');
        }
        Test.stopTest();
    }
}