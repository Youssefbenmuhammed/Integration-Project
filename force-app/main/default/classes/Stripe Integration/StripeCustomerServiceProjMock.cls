public with sharing class StripeCustomerServiceProjMock implements HttpCalloutMock {
    public HTTPResponse respond(HTTPRequest req) {
        HttpResponse res = new HttpResponse();
        res.setBody('{"id": "cus_test123"}');
        res.setStatusCode(200);
        return res;
    }
}