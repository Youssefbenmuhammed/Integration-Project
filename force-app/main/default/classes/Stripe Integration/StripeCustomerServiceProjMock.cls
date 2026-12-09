public with sharing class StripeCustomerServiceProjMock implements HttpCalloutMock {
    private Integer n = 0;

    /** Returns a successful mock response with a distinct customer ID for each call. */
    public HTTPResponse respond(HTTPRequest req) {
        HttpResponse res = new HttpResponse();
        res.setBody('{"id": "cus_test123'+ n + '"}');
        res.setStatusCode(200);
        n++;
        return res;
    }
}