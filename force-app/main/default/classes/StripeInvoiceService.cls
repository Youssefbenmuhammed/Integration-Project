public class StripeInvoiceService {
    
    public HttpRequest buildCreateInvoiceRequest(String customerId, String description){
        
        String encodedBody = 'customer=' + EncodingUtil.urlEncode(customerId, 'UTF-8') + '&description=' + EncodingUtil.urlEncode(description, 'UTF-8');
        
        HttpRequest req = new HttpRequest();
        req.setMethod('POST');
        req.setEndpoint('https://api.stripe.com/v1/invoices');
        req.setHeader('Contect-Type', 'application/x-www-form-urlencoded');
        req.setHeader('Authorization', 'Bearer sk_test_51Uczk2I5PEHSye2Ooc6EDSnhjOeGZ8cXOSOSQtKxJK5XeciQTJYnl8YUoLJxaeyP4CNSpCdaZS3IYPZbuvrdvVul00G9RCMRR0');
        req.setBody(encodedBody);
        return req;
    }
    
    public String createInvoice(String customerId, String description){
        
        String encodedBody = 'customer=' + EncodingUtil.urlEncode(customerId, 'UTF-8') + '&description=' + EncodingUtil.urlEncode(description, 'UTF-8');
        
        HttpRequest req = new HttpRequest();
        req.setMethod('POST');
        req.setEndpoint('https://api.stripe.com/v1/invoices');
        req.setHeader('Contect-Type', 'application/x-www-form-urlencoded');
        req.setHeader('Authorization', 'Bearer sk_test_51Uczk2I5PEHSye2Ooc6EDSnhjOeGZ8cXOSOSQtKxJK5XeciQTJYnl8YUoLJxaeyP4CNSpCdaZS3IYPZbuvrdvVul00G9RCMRR0');
        req.setBody(encodedBody);
        
        Http http = new Http();
        HttpResponse res = http.send(req);
        
        return res.getBody();
    }
    
    public List<Map<String, Object>> getInvoicesByCustomer(String customerId){
        
        
        HttpRequest req = new HttpRequest();
        req.setMethod('GET');
        req.setEndpoint('https://api.stripe.com/v1/invoices?customer=' + EncodingUtil.urlEncode(customerId, 'UTF-8'));
        req.setHeader('Contect-Type', 'application/x-www-form-urlencoded');
        req.setHeader('Authorization', 'Bearer sk_test_51Uczk2I5PEHSye2Ooc6EDSnhjOeGZ8cXOSOSQtKxJK5XeciQTJYnl8YUoLJxaeyP4CNSpCdaZS3IYPZbuvrdvVul00G9RCMRR0');
        
        
        Http http = new Http();
        HttpResponse res = http.send(req);
        Map<String, Object> resMap = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());

        List<Object> data =(List<Object>)resMap.get('data');
        
        List<Map<String, Object>> invoices = new List<Map<String, Object>>();
        
        for (Object item : data) {
            Map<String, Object> itemMap = (Map<String, Object>) item;
            invoices.add(itemMap);
        }
        
        return invoices;
    }
}