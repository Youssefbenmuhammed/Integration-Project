@RestResource(urlMapping='/invoices')
/** Receives Stripe invoice webhooks and applies supported payment updates to Salesforce invoices. */
global without sharing class StripeWebService {
   
    /** Allowed age difference between the webhook signature timestamp and the current time. */
    private static final Integer TOLERANCE_SECONDS = 300;


    /** Validates the webhook signature and marks the matching invoice paid for invoice.paid events. */
    @HttpPost
    global static void handleWebhook(){

        RestRequest request = RestContext.request;
        Logger.debug('Payload: ' + request.requestBody.toString());
        if(!isValid(request)){
            RestContext.response.statusCode = 400;
            RestContext.response.responseBody = Blob.valueOf('Invalid Stripe webhook signature');
            Logger.Error('Invalid Stripe webhook signature');
            return;
        }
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
            try{
                Invoice__c paidInvoice = [SELECT Id, Stripe_Invoice_Id__c, Status__c FROM Invoice__c WHERE Stripe_Invoice_Id__c = :invoiceId WITH SYSTEM_MODE LIMIT 1 ];
                if(paidInvoice.Status__c != 'Paid'){
                    paidInvoice.Payment_Date__c = paymentDate;
                    paidInvoice.Status__c = 'Paid';
                    update as system paidInvoice;
                }
            } catch(Exception e){
                RestContext.response.statusCode = 400;
                RestContext.response.responseBody = Blob.valueOf('No invoice found with Stripe Invoice Id: ' + invoiceId);
                Logger.Error('Failed to query/update invoice: ' + invoiceId + ' Error: ' + e.getMessage());
            }
        }
        Logger.saveLog();
    }


    /** Checks the Stripe-Signature timestamp and HMAC against the configured org webhook secret. */
        private static Boolean isValid(RestRequest request){
            String stripeSignature = request.headers.get('Stripe-Signature');
            Stripe_Webhook_Settings__c secretObject = Stripe_Webhook_Settings__c.getOrgDefaults();
            String secret = secretObject.Signature_Secret__c;

            Long timestamp;
            List<String> signatureVersions = new List<String>();
            for(String part : stripeSignature.split(',')){
                if(part.startsWith('t=')){
                    timestamp = Long.valueOf(part.substring(2));
                } else if(part.startsWith('v1=')){
                    signatureVersions.add(part.substring(3));
                }
            }
        Long currentTime = Datetime.now().getTime() / 1000;
        Long acceptedSignaturePastTime = currentTime - TOLERANCE_SECONDS;
        Long acceptedSignatureFutureTime = currentTime + TOLERANCE_SECONDS;
        if(timestamp < acceptedSignaturePastTime || timestamp > acceptedSignatureFutureTime){
            return false;
        }
        String payload = request.requestBody.toString();
        String timestampString = String.valueOf(timestamp);
        String payloadToSign = timestampString + '.' + payload;
        Blob payloadBlob = Crypto.generateMac('hmacSHA256', Blob.valueOf(payloadToSign), Blob.valueOf(secret));
        String payloadHex = EncodingUtil.convertToHex(payloadBlob);
        for(String signature : signatureVersions){
            if(payloadHex == signature){
                return true;
            }
        }
        return false;
    } 
}