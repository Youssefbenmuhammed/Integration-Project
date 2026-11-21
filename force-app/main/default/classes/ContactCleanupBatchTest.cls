@isTest
public class ContactCleanupBatchTest {
    
    @TestSetup
    public static void setupTestData(){
        
        List<Contact> contactList = new List<Contact>();
        for(Integer i = 0; i < 5; i++){
            contactList.add(new Contact(LastName = 'Test Contact' + i));
        }
        insert contactList;
    }
    
    @isTest
    public static void testBatchCleansContacts(){
        
        Test.startTest();
        Database.executeBatch(new ContactCleanupBatch());
        Test.stopTest();
        
        List<Contact> updatedContacts = [SELECT Id, Description FROM Contact];
        Assert.areEqual(5, updatedContacts.size());
        
        for (Contact con : updatedContacts) {
            Assert.areEqual('Cleaned', con.Description);
        }
    }
}