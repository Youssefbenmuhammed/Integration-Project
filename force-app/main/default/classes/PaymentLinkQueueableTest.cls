@isTest
public class PaymentLinkQueueableTest {
    
    @isTest
    public static void updateContactsTest(){
        
        Test.setMock(HttpCalloutMock.class,new PaymentLinkCalloutMock());
        
        List<Contact> contactList = new List<Contact>();
        for(Integer i = 0; i < 150; i++){
            contactList.add(new Contact(LastName = 'Test Contact Queueable' + i, Email = 'ABC@sf.com'));
        }
        
        Test.startTest();
        try {
            insert contactList;
        } catch (DmlException e) {
            Assert.fail('FULL ERROR: ' + e.getMessage() + ' | ' + e.getStackTraceString());
        }
        Test.stopTest();
        
        
        List<Contact> contacts = [SELECT Id, Description FROM Contact];
        List<Contact> contactsDescription = new List<Contact>();
        for(Contact con : contacts){
            if(con.Description != null){
                contactsDescription.add(con);
            }
        }
        
        Assert.isNotNull(contacts[0].Description);
        Assert.areEqual(contacts.size(), contactsDescription.size());
        
    }
}