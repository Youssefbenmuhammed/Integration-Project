@isTest
private class StripeInvoiceCreationQueueableTest {
    
    @TestSetup
    /** Creates shared training and Stripe-linked contact records for invoice workflow tests. */
    static void setupData() {
        Training__c training = new Training__c(Name = 'Test Training');
        Contact con = new Contact(LastName = 'Test Customer',Stripe_Customer_Id__c = 'cus_test123');
        insert training;
        insert con;
    }
    /** Verifies the complete invoice, invoice-item, and hosted payment-link workflow. */
    @isTest
    static void testInvoiceCreationFullCycle(){
        String invoiceId = 'in_mock1231';
        String invoiceUrl = 'https://example.com/invoices/mock-invoice3';
        Test.setMock(HttpCalloutMock.class, new StripeInvoiceServiceCalloutMock());
        Training__c training = [SELECT Id FROM Training__c LIMIT 1];
        Contact con = [SELECT Id, Stripe_Customer_Id__c FROM Contact LIMIT 1];
        Invoice__c invoice = new Invoice__c(Contact__c = con.Id, Invoice_Amount__c = 1000.00, Training__c = training.Id);
        
        Test.startTest();
        insert invoice;
        Test.stopTest();
        
        Invoice__c updatedInvoice = [SELECT Id, Stripe_Invoice_Id__c, Status__c, Stripe_Payment_Link__c, Invoice_Item_Created__c FROM Invoice__c WHERE Id = :invoice.Id];
        Assert.areEqual(invoiceId, updatedInvoice.Stripe_Invoice_Id__c, 'Stripe Invoice ID should be set');
        Assert.areEqual(invoiceUrl, updatedInvoice.Stripe_Payment_Link__c, 'Stripe Payment Link should be set');
        Assert.isTrue(updatedInvoice.Invoice_Item_Created__c, 'Invoice Item should be created');
    }

    /** Verifies that a bulk insert is fully processed through the invoice workflow. */
    @isTest
    static void testInvoiceCreationFullCycleBULK(){
        Test.setMock(HttpCalloutMock.class, new StripeInvoiceServiceCalloutMock());
        Training__c training = [SELECT Id FROM Training__c LIMIT 1];
        List<Contact> con = [SELECT Id, Stripe_Customer_Id__c FROM Contact LIMIT 1];
        List<Invoice__c> invoicesToInsert = new List<Invoice__c>();
        for(Integer i = 0; i < 200; i++) {
            Invoice__c invoice = new Invoice__c(Contact__c = con[0].Id, Invoice_Amount__c = 1000.00 + i, Training__c = training.Id);
            invoicesToInsert.add(invoice);
        }
        
        Test.startTest();
        insert invoicesToInsert;
        Test.stopTest();
        
        Set<Id> invoiceIds = new Map<Id, Invoice__c>([SELECT Id FROM Invoice__c]).keySet();
        List<Invoice__c> updatedInvoices = [SELECT Id, Stripe_Invoice_Id__c, Status__c, Stripe_Payment_Link__c, Invoice_Item_Created__c FROM Invoice__c WHERE Id IN :invoiceIds];
        
        for(Invoice__c updatedInvoice : updatedInvoices) {
            Assert.isNotNull(updatedInvoice.Stripe_Invoice_Id__c, 'Stripe Invoice ID should be set');
            Assert.isNotNull(updatedInvoice.Stripe_Payment_Link__c, 'Stripe Payment Link should be set');
            Assert.isTrue(updatedInvoice.Invoice_Item_Created__c, 'Invoice Item should be created');
        }
    }

    /** Verifies invoices linked to contacts without Stripe IDs are left unprocessed. */
    @isTest
    static void testInvoiceSkippedWithoutStripeCustomerId(){
        Training__c training = [SELECT Id FROM Training__c LIMIT 1];
        Contact contactWithoutCustomer = new Contact(LastName = 'No Stripe Customer');
        ContactTriggerHandler.bypassTrigger = true;
        insert contactWithoutCustomer;
        ContactTriggerHandler.bypassTrigger = false;
        Invoice__c invoice = new Invoice__c(Contact__c = contactWithoutCustomer.Id,Invoice_Amount__c = 250,Training__c = training.Id);

        Test.startTest();
        insert invoice;
        Test.stopTest();

        Invoice__c updatedInvoice = [SELECT Stripe_Invoice_Id__c, Stripe_Payment_Link__c, Invoice_Item_Created__c, Status__c, Stripe_Sync_Error__c FROM Invoice__c WHERE Id = :invoice.Id];
        Assert.isNull(updatedInvoice.Stripe_Invoice_Id__c, 'No Stripe invoice ID should be created');
        Assert.isNull(updatedInvoice.Stripe_Payment_Link__c, 'No payment link should be created');
        Assert.isFalse(updatedInvoice.Invoice_Item_Created__c, 'No invoice item should be created');
        Assert.areEqual('New', updatedInvoice.Status__c, 'Invoice should remain New');
        Assert.isNull(updatedInvoice.Stripe_Sync_Error__c, 'No sync error should be recorded');
    }

    /** Verifies invoice-creation errors mark the Salesforce invoice as failed. */
    @isTest
    static void testInvoiceCreationFailure(){

        Test.setMock(HttpCalloutMock.class, new StripeInvoiceServiceCalloutMock('invoice'));
        Training__c training = [SELECT Id FROM Training__c LIMIT 1];
        Contact con = [SELECT Id FROM Contact LIMIT 1];
        Invoice__c invoice = new Invoice__c(Contact__c = con.Id,Invoice_Amount__c = 500,Training__c = training.Id);

        Test.startTest();
        insert invoice;
        Test.stopTest();

        Invoice__c updatedInvoice = [SELECT Id, Status__c, Stripe_Invoice_Id__c, Invoice_Item_Created__c,Stripe_Payment_Link__c, Stripe_Sync_Error__c FROM Invoice__c
                                        WHERE Id = :invoice.Id LIMIT 1];
        Assert.areEqual('Failed', updatedInvoice.Status__c, 'Invoice should be marked Failed');
        Assert.isNull(updatedInvoice.Stripe_Invoice_Id__c, 'Invoice ID should not be set');
        Assert.isFalse(updatedInvoice.Invoice_Item_Created__c, 'Invoice item should not be created');
        Assert.isNull(updatedInvoice.Stripe_Payment_Link__c, 'Payment link should not be created');
        Assert.isTrue(updatedInvoice.Stripe_Sync_Error__c.contains('Mock invoice creation failure'),'Creation failure should be recorded');
    }

    /** Verifies an invoice-item error is recorded and prevents invoice finalization. */
    @isTest
    static void testInvoiceItemCreationFailure(){
        Test.setMock(HttpCalloutMock.class, new StripeInvoiceServiceCalloutMock('invoiceItem'));
        Training__c training = [SELECT Id FROM Training__c LIMIT 1];
        Contact con = [SELECT Id FROM Contact LIMIT 1];
        Invoice__c invoice = new Invoice__c(Contact__c = con.Id,Invoice_Amount__c = 750,Training__c = training.Id);

        Test.startTest();
        insert invoice;
        Test.stopTest();

        Invoice__c updatedInvoice = [SELECT Status__c, Stripe_Invoice_Id__c, Invoice_Item_Created__c,Stripe_Payment_Link__c, Stripe_Sync_Error__c FROM Invoice__c WHERE Id = :invoice.Id];
        Assert.areEqual('Sent', updatedInvoice.Status__c, 'Invoice should remain Sent');
        Assert.isNotNull(updatedInvoice.Stripe_Invoice_Id__c, 'Invoice ID should be set');
        Assert.isFalse(updatedInvoice.Invoice_Item_Created__c, 'Invoice item should not be created');
        Assert.isNull(updatedInvoice.Stripe_Payment_Link__c, 'Invoice should not be finalized');
        Assert.isTrue(updatedInvoice.Stripe_Sync_Error__c.contains('Mock invoice item failure'),'Invoice item failure should be recorded');
    }

    /** Verifies a finalization error is recorded without erasing earlier successful steps. */
    @isTest
    static void testInvoiceFinalizationFailure(){

        Test.setMock(HttpCalloutMock.class, new StripeInvoiceServiceCalloutMock('finalize'));
        Training__c training = [SELECT Id FROM Training__c LIMIT 1];
        Contact con = [SELECT Id FROM Contact LIMIT 1];
        Invoice__c invoice = new Invoice__c( Contact__c = con.Id, Invoice_Amount__c = 1250, Training__c = training.Id);

        Test.startTest();
        insert invoice;
        Test.stopTest();

        Invoice__c updatedInvoice = [SELECT Status__c, Stripe_Invoice_Id__c, Invoice_Item_Created__c,Stripe_Payment_Link__c, Stripe_Sync_Error__c FROM Invoice__c WHERE Id = :invoice.Id];
        Assert.areEqual('Sent', updatedInvoice.Status__c, 'Invoice should remain Sent');
        Assert.isNotNull(updatedInvoice.Stripe_Invoice_Id__c, 'Invoice ID should be set');
        Assert.isTrue(updatedInvoice.Invoice_Item_Created__c, 'Invoice item should be created');
        Assert.isNull(updatedInvoice.Stripe_Payment_Link__c, 'Payment link should not be set');
        Assert.isTrue(updatedInvoice.Stripe_Sync_Error__c.contains('Mock invoice finalization failure'),'Finalization failure should be recorded');
    }

    /** Verifies chained queueable jobs process a set larger than one 30-invoice batch. */
    @isTest
    static void testQueueableChainsAtThirtyInvoices(){
        Test.setMock(HttpCalloutMock.class, new StripeInvoiceServiceCalloutMock());
        Training__c training = [SELECT Id FROM Training__c LIMIT 1];
        Contact con = [SELECT Id FROM Contact LIMIT 1];
        List<Invoice__c> invoices = new List<Invoice__c>();
        for(Integer i = 0; i < 61; i++) {
            invoices.add(new Invoice__c( Contact__c = con.Id, Invoice_Amount__c = 100 + i, Training__c = training.Id));
        }

        Test.startTest();
        insert invoices;
        Test.stopTest();

        List<Invoice__c> updatedInvoices = [SELECT Stripe_Invoice_Id__c, Stripe_Payment_Link__c, Invoice_Item_Created__c FROM Invoice__c WHERE Id IN :invoices];
        Assert.areEqual(61, updatedInvoices.size(), 'All invoices should be processed');
        for(Invoice__c updatedInvoice : updatedInvoices) {
            Assert.isNotNull(updatedInvoice.Stripe_Invoice_Id__c, 'Chained invoice should have an invoice ID');
            Assert.isNotNull(updatedInvoice.Stripe_Payment_Link__c, 'Chained invoice should have a payment link');
            Assert.isTrue(updatedInvoice.Invoice_Item_Created__c, 'Chained invoice should have an invoice item');
        }
    }

    /** Verifies valid invoices process while invoices without Stripe customers remain unchanged. */
    @isTest
    static void testMixedSuccessAndMissingCustomerScenarios(){

        Test.setMock(HttpCalloutMock.class, new StripeInvoiceServiceCalloutMock());
        Training__c training = [SELECT Id FROM Training__c LIMIT 1];
        Contact validContact = [SELECT Id FROM Contact LIMIT 1];
        Contact contactWithoutCustomer = new Contact(LastName = 'Missing Stripe Customer');

        //searched that a lot Haha but it was great to use a static variable to bypass the trigger for the test case.
        ContactTriggerHandler.bypassTrigger = true;
        insert contactWithoutCustomer;
        ContactTriggerHandler.bypassTrigger = false;

        List<Invoice__c> invoices = new List<Invoice__c>();
        invoices.add(new Invoice__c(Contact__c = validContact.Id, Invoice_Amount__c = 100, Training__c = training.Id));
        invoices.add(new Invoice__c(Contact__c = contactWithoutCustomer.Id, Invoice_Amount__c = 200, Training__c = training.Id));

        Test.startTest();
        insert invoices;
        Test.stopTest();

        Invoice__c successfulInvoice = [SELECT Stripe_Invoice_Id__c, Invoice_Item_Created__c FROM Invoice__c WHERE Contact__c = :validContact.Id LIMIT 1];
        Invoice__c skippedInvoice = [SELECT Status__c, Stripe_Invoice_Id__c FROM Invoice__c WHERE Contact__c = :contactWithoutCustomer.Id LIMIT 1];
        Assert.isNotNull(successfulInvoice.Stripe_Invoice_Id__c, 'Valid invoice should be processed');
        Assert.isTrue(successfulInvoice.Invoice_Item_Created__c, 'Valid invoice should create an item');
        Assert.areEqual('New', skippedInvoice.Status__c, 'Invoice without customer should be skipped');
        Assert.isNull(skippedInvoice.Stripe_Invoice_Id__c, 'Skipped invoice should have no invoice ID');
    }
}