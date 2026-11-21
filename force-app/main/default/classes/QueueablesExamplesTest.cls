@isTest
public class QueueablesExamplesTest {

    @isTest
    public static void queueableTest(){
        
        Set<Id> accIds = new Set<Id>();
        Account newAccount = new Account(Name= 'Test Queueable');
        insert newAccount;
        accIds.add(newAccount.Id);
        
        Test.startTest();
        System.enqueueJob(new QueueablesExamples(accIds));
        Test.stopTest();
        
        Account updatedAccount = [
            SELECT Id, Description
            FROM Account
            WHERE Id = :newAccount.Id
        ];
        
        Assert.areEqual('Updated by Queueable', updatedAccount.Description,'Account Description not Updated');
    }
}