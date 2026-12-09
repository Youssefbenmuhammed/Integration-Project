public with sharing class StripeCustomerServiceProj {

    /** Creates a Stripe customer through the configured named credential and returns its ID. */
    public String createStripeCustomer(String name, String email){

        String encodedBody = 'name=' + EncodingUtil.urlEncode(name, 'UTF-8') + '&email=' + EncodingUtil.urlEncode(email, 'UTF-8');
        HttpRequest request = new HttpRequest();
        request.setEndpoint('callout:StripeNamedCredentials/v1/customers');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        request.setBody(encodedBody);
        Http http = new Http();
        HttpResponse response = http.send(request);
        Map<String, Object> responseMap = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());

        String customerId = (String) responseMap.get('id');
        if(customerId == null){
            throw new StripeServiceException('Failed to retrieve Stripe customer Id, status: ' + response.getStatus() + ', Status code: ' + response.getStatusCode());
        }
        Logger.debug('Customer created successfully: ' + customerId + ' Full response: ' + response.getBody());
        return customerId;
    }
}