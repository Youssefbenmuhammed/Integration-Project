@isTest
public class LeadStatusBatchTest {

    @isTest
    public static void testBatchWithCustomSize(){
        Lead newLead = new Lead(LastName= 'Test Lead', Company = 'Test Company', Status = 'Open - Not Contacted');
        insert newLead;
        
        Test.startTest();
        Database.executeBatch(new LeadStatusBatch(), 50);
        Test.stopTest();
        
        Lead updatedLead = [SELECT Id, Description FROM Lead];
        Assert.areNotEqual('In progress', updatedLead.Description);
    }
}