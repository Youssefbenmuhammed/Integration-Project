public with sharing class StripeInvoiceServiceCalloutMock implements HttpCalloutMock{

    public Integer counter = 0;
    private String failureStage;

    /** Configures successful mock responses for each supported Stripe callout. */
    public StripeInvoiceServiceCalloutMock() {
        this.failureStage = null;
    }

    /** Configures one invoice workflow stage to return a simulated failure. */
    public StripeInvoiceServiceCalloutMock(String failureStage) {
        this.failureStage = failureStage;
    }

    /** Returns a response matching the requested Stripe endpoint and configured failure stage. */
    public HttpResponse respond(HttpRequest request){
        counter++;
        HttpResponse response = new HttpResponse();
        response.setStatusCode(200);
        String endpoint = request.getEndpoint();

        if(endpoint.contains('/finalize')) {
            if(failureStage == 'finalize') {
                response.setStatusCode(400);
                response.setBody('{"error":{"message":"Mock invoice finalization failure"}}');
                return response;
            }
            response.setBody('{"hosted_invoice_url":"https://example.com/invoices/mock-invoice' + counter + '"}');
        } else if(endpoint.contains('/invoiceitems')) {
            if(failureStage == 'invoiceItem') {
                response.setStatusCode(400);
                response.setBody('{"error":{"message":"Mock invoice item failure"}}');
                return response;
            }
            response.setBody('{"id":"ii_mock123' + counter + '"}');
        } else if(endpoint.contains('/invoices')) {
            if(failureStage == 'invoice') {
                response.setStatusCode(400);
                response.setBody('{"error":{"message":"Mock invoice creation failure"}}');
                return response;
            }
            response.setBody('{"id":"in_mock123' + counter + '"}');
        } else {
            response.setStatusCode(404);
            response.setBody('{"error":{"message":"Unexpected Stripe endpoint"}}');
        }

        return response;
    }
}