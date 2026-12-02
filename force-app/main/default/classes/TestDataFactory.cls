public with sharing class TestDataFactory {

    public static void createOpportunities(Integer count){

        List<Opportunity> oppList = new List<Opportunity>();

        for(Integer i = 1; i <= count; i++){
            oppList.add(New Opportunity(Name = 'Test Opportunity ' + i, CloseDate = Date.today().addDays(10), StageName = 'Qualification'));
        }
        insert oppList;
    }

    public static List<Opportunity> createOpportunitiesAsClosedWon(Integer count){

        List<Opportunity> oppList = new List<Opportunity>();

        for(Integer i = 1; i <= count; i++){
            oppList.add(New Opportunity(Name = 'Test Won Opportunity ' + i, CloseDate = Date.today().addDays(10), StageName = 'Closed Won'));
        }
        insert oppList;
        return oppList;
    }

    public static List<Contact> initializeContacts(Integer count){

        List<Contact> contactList = new List<Contact>();

        for(Integer i = 1; i <= count; i++){
            contactList.add(New Contact(FirstName='Queueable',LastName = 'Test Stripe Customer ' + i, Email='ABC' + i + '@gmail.com'));
        }
        return contactList;
    }

    public static List<Contact> initializeContactsWithoutEmail(Integer count){

        List<Contact> contactList = new List<Contact>();

        for(Integer i = 1; i <= count; i++){
            contactList.add(New Contact(FirstName='Queueable',LastName = 'Test Stripe Customer ' + i));
        }
        return contactList;
    }

    public static List<Contact> initializeContactsWithCustomerId(Integer count){

        List<Contact> contactList = new List<Contact>();

        for(Integer i = 1; i <= count; i++){
            contactList.add(New Contact(FirstName='Queueable',LastName = 'Test Stripe Customer ' + i, Stripe_Customer_Id__c = 'cust_123' + i));
        }
        return contactList;
    }
}