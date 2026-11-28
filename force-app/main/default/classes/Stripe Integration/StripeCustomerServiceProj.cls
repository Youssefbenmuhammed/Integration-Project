public with sharing class StripeCustomerServiceProj {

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
            Logger.ERROR('Failed to create Stripe customer. Response: ' + response.getBody());
            Logger.saveLog();
            return null;
        }
        Logger.debug('Customer created successfully: ' + customerId + ' Full response: ' + response.getBody());
        Logger.saveLog();
        return customerId;
    }
}