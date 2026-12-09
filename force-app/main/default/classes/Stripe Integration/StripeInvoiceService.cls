public with sharing class StripeInvoiceService {
    
    
    /** Creates a Stripe invoice for a customer and returns the Stripe invoice ID. */
    public String createStripeInvoice(String customerId){
        
        String encodedBody = 'customer=' + EncodingUtil.urlEncode(customerId, 'UTF-8');
        HttpRequest request = new HttpRequest();
        request.setEndpoint('callout:StripeNamedCredentials/v1/invoices');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        request.setBody(encodedBody);
        Http http = new Http();
        HttpResponse response = http.send(request);
        if(response.getStatusCode() < 200 || response.getStatusCode() >= 300) {
            throw new StripeServiceException('Stripe API error: ' + response.getBody());
        }
        Map<String, Object> responseMap = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
        
        String invoiceId = (String) responseMap.get('id');
        
        if(invoiceId == null){
            throw new StripeServiceException('Failed to retrieve/create Stripe invoice, status: ' + response.getStatus() + ', Status code: ' + response.getStatusCode());
        }
        Logger.debug('Invoice created successfully: ' + invoiceId + ' Response: ' + response.getBody());
        return invoiceId;
    }
    
    /** Adds an amount, converted to minor currency units, as an item on a Stripe invoice. */
    public String createStripeInvoiceItem(String customerId, String invoiceId, Decimal invoiceAmount){
        
        String stripeCurrency = 'aed';
        invoiceAmount = (invoiceAmount * 100).intValue();
        String encodedBody = 'customer=' + EncodingUtil.urlEncode(customerId, 'UTF-8') + '&invoice=' + EncodingUtil.urlEncode(invoiceId, 'UTF-8')
                            + '&amount=' + EncodingUtil.urlEncode(String.valueOf(invoiceAmount), 'UTF-8') + '&currency=' + EncodingUtil.urlEncode(stripeCurrency, 'UTF-8');
        HttpRequest request = new HttpRequest();
        request.setEndpoint('callout:StripeNamedCredentials/v1/invoiceitems');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        request.setBody(encodedBody);
        Http http = new Http();
        HttpResponse response = http.send(request);
        if(response.getStatusCode() < 200 || response.getStatusCode() >= 300) {
            throw new StripeServiceException('Stripe API error: ' + response.getBody());
        }
        Map<String, Object> responseMap = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
        
        String invoiceItemId = (String) responseMap.get('id');
        
        if(invoiceItemId == null){
            throw new StripeServiceException('Failed to retrieve/create Stripe invoice item, status: ' + response.getStatus() + ', Status code: ' + response.getStatusCode());
        }
        Logger.debug('Invoice item created successfully: ' + invoiceId + ' Response: ' + response.getBody());
        return invoiceItemId;
    }
    
    /** Finalizes a Stripe invoice and returns its hosted payment URL. */
    public String finalizeInvoice(String invoiceId){
        
        HttpRequest request = new HttpRequest();
        request.setEndpoint('callout:StripeNamedCredentials/v1/invoices/' + EncodingUtil.urlEncode(invoiceId, 'UTF-8') + '/finalize');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        Http http = new Http();
        HttpResponse response = http.send(request);
        if(response.getStatusCode() < 200 || response.getStatusCode() >= 300) {
            throw new StripeServiceException('Stripe API error: ' + response.getBody());
        }
        Map<String, Object> responseMap = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
        
        String paymentLink = (String) responseMap.get('hosted_invoice_url');
        
        if(paymentLink == null){
            throw new StripeServiceException('Failed to retrieve/finalize Stripe Invoice finalization, status: ' + response.getStatus() + ', Status code: ' + response.getStatusCode());
        }
        Logger.debug('Invoice finalized successfully: ' + invoiceId + ' Response: ' + response.getBody());
        return paymentLink;
    }
}