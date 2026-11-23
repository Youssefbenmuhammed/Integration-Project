public class PaymentLinkCalloutMock implements HttpCalloutMock {
    
    public static final String END_POINT = 'https://735ef563-176d-431c-85ce-2cc07056ef03.mock.pstmn.io/payments/link';
    public static final String MOCK_BODY = '{"payer": { "id": "18ad0417-9a09-4c06-bc7d-665d9ff60a7f", "link": "https://pry.me/p/1795338579"}}';
    
    public HttpResponse respond (HttpRequest request){
        
        Assert.areEqual(END_POINT, request.getEndpoint());
        Assert.areEqual('GET', request.getMethod());
        
        HttpResponse response = new HttpResponse();
        
        response.setBody(MOCK_BODY);
        response.setStatusCode(200);
        
        return response;
    }
}