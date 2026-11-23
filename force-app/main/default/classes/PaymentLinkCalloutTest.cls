@isTest
public class PaymentLinkCalloutTest {

    @isTest
    public static void testGenerateLink_UnitTest(){
        
        
        Test.setMock(HttpCalloutMock.class, new PaymentLinkCalloutMock());
        String expectedPaymentLink = 'https://pry.me/p/1795338579';
        
        Contact testContact = new Contact();
        testContact.LastName = 'Joe';
        testContact.Email = 'ABC@gmail.com';
        insert testContact;
        
        PaymentLinkCallout paymentLink = new PaymentLinkCallout();
        
        Test.startTest();
        String actualPaymentLink = paymentLink.generateLink(testContact);
        Test.stopTest();
        
        Assert.areEqual(expectedPaymentLink, actualPaymentLink);
    }
}