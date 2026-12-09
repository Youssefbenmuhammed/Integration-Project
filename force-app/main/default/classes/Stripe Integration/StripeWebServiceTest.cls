@isTest
// Exercises the Stripe invoice webhook with signed requests and verifies its effects on invoices.
private class StripeWebServiceTest {

    @TestSetup
    /** Creates the invoice, related records, and org-level webhook secret shared by these tests. */
    static void setupData() {
        // Shared records provide the invoice, customer, and org-level secret used by each test.
        Contact testContact = new Contact(FirstName = 'Test', LastName = 'User', Email = 'test.user@example.com', Stripe_Customer_Id__c = 'cus_testcustomer');
        Training__c testTraining = new Training__c(Name = 'Test Training');
        insert testTraining;
        ContactTriggerHandler.bypassTrigger = true;
        insert testContact;
        contactTriggerHandler.bypassTrigger = false;
        insert new Invoice__c(Contact__c = testContact.Id, Stripe_Invoice_Id__c = 'in_1',Status__c = 'Sent', Invoice_Amount__c = 100.00, Training__c = testTraining.Id);
        insert new Stripe_Webhook_Settings__c(SetupOwnerId = UserInfo.getOrganizationId(),Signature_Secret__c = 'whsec_testsecret');
    }

    @isTest
    /** Verifies a valid invoice.paid webhook updates invoice status and payment date. */
    static void testStripeWebService() {

        // Sign the exact request body with a current timestamp so webhook signature validation succeeds.
        Long timestamp = System.now().getTime() / 1000;
        String timestampString = String.valueOf(timestamp);
        String payload = '{"id": "evt_1", "type": "invoice.paid", "data": {"object": {"id": "in_1", "status_transitions": {"paid_at": 1620000000}}}}';
        Stripe_Webhook_Settings__c webhookSettings = [SELECT Signature_Secret__c FROM Stripe_Webhook_Settings__c LIMIT 1];
        String secret = webhookSettings.Signature_Secret__c;
        String payloadToSign = timestampString + '.' + payload;
        Blob payloadBlob = Crypto.generateMac('hmacSHA256', Blob.valueOf(payloadToSign), Blob.valueOf(secret));
        String payloadHex = EncodingUtil.convertToHex(payloadBlob);
        RestRequest req = new RestRequest();
        req.httpMethod = 'POST';
        req.requestURI = 'services/apexrest/invoices';
        req.requestBody = Blob.valueOf(payload);
        req.addHeader('Stripe-Signature', 't=' + timestamp + ',v1=' + payloadHex);
        RestContext.request = req;
        RestContext.response = new RestResponse();
        Test.startTest();
        StripeWebService.handleWebhook();
        Test.stopTest();

        Invoice__c updatedInvoice = [SELECT Status__c, Payment_Date__c FROM Invoice__c WHERE Stripe_Invoice_Id__c = 'in_1' LIMIT 1];
        Datetime expectedPaymentDate = Datetime.newInstanceGmt(1970, 1, 1, 0, 0, 0).addSeconds(1620000000);
        Assert.areEqual('Paid', updatedInvoice.Status__c, 'Invoice status should be updated to Paid');
        Assert.areEqual(expectedPaymentDate, updatedInvoice.Payment_Date__c, 'Payment date should be updated correctly');
    }

    @isTest
    /** Verifies a signed event for an unknown Stripe invoice does not update the seeded invoice. */
    static void testStripeWebServiceInvalidInvoiceId() {

        Long timestamp = System.now().getTime() / 1000;
        String timestampString = String.valueOf(timestamp);
        String payload = '{"id": "evt_1", "type": "invoice.paid", "data": {"object": {"id": "in_5", "status_transitions": {"paid_at": 1620000000}}}}';
        Stripe_Webhook_Settings__c webhookSettings = [SELECT Signature_Secret__c FROM Stripe_Webhook_Settings__c LIMIT 1];
        String secret = webhookSettings.Signature_Secret__c;
        String payloadToSign = timestampString + '.' + payload;
        Blob payloadBlob = Crypto.generateMac('hmacSHA256', Blob.valueOf(payloadToSign), Blob.valueOf(secret));
        String payloadHex = EncodingUtil.convertToHex(payloadBlob);
        RestRequest req = new RestRequest();
        req.httpMethod = 'POST';
        req.requestURI = 'services/apexrest/invoices';
        req.requestBody = Blob.valueOf(payload);
        req.addHeader('Stripe-Signature', 't=' + timestamp + ',v1=' + payloadHex);
        RestContext.request = req;
        RestContext.response = new RestResponse();
        Test.startTest();
        StripeWebService.handleWebhook();
        Test.stopTest();

        Invoice__c invoice = [SELECT Status__c, Payment_Date__c FROM Invoice__c WHERE Stripe_Invoice_Id__c = 'in_1' LIMIT 1];
        Assert.areEqual('Sent', invoice.Status__c, 'Invoice status should remain as Sent');
        Assert.isNull(invoice.Payment_Date__c, 'Payment date should remain null');
        Assert.areEqual(400, RestContext.response.statusCode, 'Response status code should be 400 for invalid invoice ID');
        Assert.isTrue(RestContext.response.responseBody.toString().contains('No invoice found with Stripe'), 'Response body should contain error message');
    }

    @isTest
    /** Verifies a signature timestamp older than the accepted tolerance is rejected. */
    static void testStripeWebServiceDelayedTimestamp() {

        Long timestamp = (System.now().getTime() / 1000) - 500;
        String timestampString = String.valueOf(timestamp);
        String payload = '{"id": "evt_1", "type": "invoice.paid", "data": {"object": {"id": "in_1", "status_transitions": {"paid_at": 1620000000}}}}';
        Stripe_Webhook_Settings__c webhookSettings = [SELECT Signature_Secret__c FROM Stripe_Webhook_Settings__c LIMIT 1];
        String secret = webhookSettings.Signature_Secret__c;
        String payloadToSign = timestampString + '.' + payload;
        Blob payloadBlob = Crypto.generateMac('hmacSHA256', Blob.valueOf(payloadToSign), Blob.valueOf(secret));
        String payloadHex = EncodingUtil.convertToHex(payloadBlob);
        RestRequest req = new RestRequest();
        req.httpMethod = 'POST';
        req.requestURI = 'services/apexrest/invoices';
        req.requestBody = Blob.valueOf(payload);
        req.addHeader('Stripe-Signature', 't=' + timestamp + ',v1=' + payloadHex);
        RestContext.request = req;
        RestContext.response = new RestResponse();
        Test.startTest();
        StripeWebService.handleWebhook();
        Test.stopTest();

        Invoice__c invoice = [SELECT Status__c, Payment_Date__c FROM Invoice__c WHERE Stripe_Invoice_Id__c = 'in_1' LIMIT 1];
        Assert.areEqual('Sent', invoice.Status__c, 'Invoice status should remain as Sent');
        Assert.isNull(invoice.Payment_Date__c, 'Payment date should remain null');
        Assert.areEqual(400, RestContext.response.statusCode, 'Response status code should be 400 for invalid timestamp');
        Assert.isTrue(RestContext.response.responseBody.toString().contains('Invalid Stripe webhook signature'), 'Response body should contain error message');
    }

    /** Verifies a signature timestamp beyond the accepted future tolerance is rejected. */
    static void testStripeWebServiceClockDifferenceTimestamp() {

        Long timestamp = (System.now().getTime() / 1000) + 500;
        String timestampString = String.valueOf(timestamp);
        String payload = '{"id": "evt_1", "type": "invoice.paid", "data": {"object": {"id": "in_1", "status_transitions": {"paid_at": 1620000000}}}}';
        Stripe_Webhook_Settings__c webhookSettings = [SELECT Signature_Secret__c FROM Stripe_Webhook_Settings__c LIMIT 1];
        String secret = webhookSettings.Signature_Secret__c;
        String payloadToSign = timestampString + '.' + payload;
        Blob payloadBlob = Crypto.generateMac('hmacSHA256', Blob.valueOf(payloadToSign), Blob.valueOf(secret));
        String payloadHex = EncodingUtil.convertToHex(payloadBlob);
        RestRequest req = new RestRequest();
        req.httpMethod = 'POST';
        req.requestURI = 'services/apexrest/invoices';
        req.requestBody = Blob.valueOf(payload);
        req.addHeader('Stripe-Signature', 't=' + timestamp + ',v1=' + payloadHex);
        RestContext.request = req;
        RestContext.response = new RestResponse();
        
        Test.startTest();
        StripeWebService.handleWebhook();
        Test.stopTest();

        Invoice__c invoice = [SELECT Status__c, Payment_Date__c FROM Invoice__c WHERE Stripe_Invoice_Id__c = 'in_1' LIMIT 1];
        Assert.areEqual('Sent', invoice.Status__c, 'Invoice status should remain as Sent');
        Assert.isNull(invoice.Payment_Date__c, 'Payment date should remain null');
        Assert.areEqual(400, RestContext.response.statusCode, 'Response status code should be 400 for invalid timestamp');
        Assert.isTrue(RestContext.response.responseBody.toString().contains('Invalid Stripe webhook signature'), 'Response body should contain error message');
    }
}