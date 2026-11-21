@isTest
public class AccountDescriptionBatchTest {

    @isTest
    public static void testBatchExecution(){
        
        Account accountToUpdate = new Account();
        accountToUpdate.Name = 'Test Account';
        insert accountToUpdate;
        
        Test.startTest();
        Database.executeBatch(new AccountDescriptionBatch());
        Test.stopTest();
        
        Account accountToCheck = [SELECT Id, Description FROM Account WHERE Id = :accountToUpdate.Id];
        
        Assert.areEqual('Processed',accountToCheck.Description);
    }
}