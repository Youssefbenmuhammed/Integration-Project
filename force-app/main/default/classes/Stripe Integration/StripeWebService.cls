@RestResource(urlMapping='/invoices')
global without sharing class StripeWebService {
   
    @HttpPost
    global static void handleWebhook(){

        RestRequest request = RestContext.request;
        Logger.debug('Payload: ' + request.requestBody.toString());
        Map<String, Object> parsedRequest = (Map<String, Object>)JSON.deserializeUntyped(request.requestBody.toString());
        String eventType = (String)parsedRequest.get('type');
        Logger.debug('Event type: ' + eventType);
        if(eventType == 'invoice.paid'){
            Map<String, Object> data = (Map<String, Object>)parsedRequest.get('data');
            Map<String, Object> paymentInformation = (Map<String, Object>)data.get('object');
            Map<String,Object> paymentDateInformation = (Map<String, Object>)paymentInformation.get('status_transitions');
            Integer paidAt = (Integer)paymentDateInformation.get('paid_at');
            Datetime paymentDate = Datetime.newInstanceGmt(1970, 1, 1, 0, 0, 0).addSeconds(paidAt);
            String invoiceId = (String)paymentInformation.get('id');
            Invoice__c paidInvoice = [SELECT Id, Stripe_Invoice_Id__c, Status__c FROM Invoice__c WHERE Stripe_Invoice_Id__c = :invoiceId WITH SYSTEM_MODE LIMIT 1 ];
            
            if(paidInvoice.Status__c != 'Paid'){
                paidInvoice.Payment_Date__c = paymentDate;
                paidInvoice.Status__c = 'Paid';
                update as system paidInvoice;
            }
        }
        Logger.saveLog();
    }
}