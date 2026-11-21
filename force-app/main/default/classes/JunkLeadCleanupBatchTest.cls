@isTest
public class JunkLeadCleanupBatchTest {
    
    @TestSetup
    public static void createTestData() {
    List<Lead> leadTestList = new List<Lead>();
    for(Integer i = 0; i < 200; i++){
        leadTestList.add(new Lead(LastName = 'Test Lead ' + i, Company = 'Test Company ' + i, Status = 'Open - Not Contracted'));
    }
    insert leadTestList;
    
    }
    @isTest
    public static void testJunkLeadsDeleted(){
     	
        List<Lead> leadList = [SELECT Id, CreatedDate FROM Lead];
        for(Lead leadRecord : leadList){
        Test.setCreatedDate(leadRecord.Id, Date.today().addDays(-366));
    }
        Test.startTest();
        Database.executeBatch(new JunkLeadCleanupBatch());
        Test.stopTest();
        
        List<Lead> remainingLeads = [SELECT Id FROM Lead];
        Assert.areEqual(0, remainingLeads.size());
    }
}