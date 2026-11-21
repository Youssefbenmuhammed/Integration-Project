public class StripePriceService {

    
    public HttpRequest buildCreatePriceRequest(String productId, Integer unitAmount, String currencyCode){
        
        String encodedBody = 'product=' + EncodingUtil.urlEncode(productId, 'UTF-8')  + '&unit_amount=' + EncodingUtil.urlEncode(String.valueOf(unitAmount), 'UTF-8') + '&currency=' + EncodingUtil.urlEncode(currencyCode, 'UTF-8');
        
        HttpRequest req = new HttpRequest();
        req.setMethod('POST');
        req.setEndpoint('https://api.stripe.com/v1/prices');
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setHeader('Authorization', 'Bearer sk_test_51Uczk2I5PEHSye2Ooc6EDSnhjOeGZ8cXOSOSQtKxJK5XeciQTJYnl8YUoLJxaeyP4CNSpCdaZS3IYPZbuvrdvVul00G9RCMRR0');
        req.setBody(encodedBody);
        
        return req;
    }
    
    public String createPrice(String productId, Integer unitAmount, String currencyCode){
        
        String encodedBody = 'product=' + EncodingUtil.urlEncode(productId, 'UTF-8')  + '&unit_amount=' + EncodingUtil.urlEncode(String.valueOf(unitAmount), 'UTF-8') + '&currency=' + EncodingUtil.urlEncode(currencyCode, 'UTF-8');
        
        HttpRequest req = new HttpRequest();
        req.setMethod('POST');
        req.setEndpoint('https://api.stripe.com/v1/prices');
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setHeader('Authorization', 'Bearer sk_test_51Uczk2I5PEHSye2Ooc6EDSnhjOeGZ8cXOSOSQtKxJK5XeciQTJYnl8YUoLJxaeyP4CNSpCdaZS3IYPZbuvrdvVul00G9RCMRR0');
        req.setBody(encodedBody);
        
        Http http = new Http();
        HttpResponse res = http.send(req);
        System.debug(res.getStatusCode());
		System.debug(res.getBody());
        
        return res.getBody();
    }
    
    
    public List<Map<String, Object>> getPricesByProduct(String productId){
        
        HttpRequest req = new HttpRequest();
        req.setMethod('GET');
        req.setEndpoint('https://api.stripe.com/v1/prices?product=' + EncodingUtil.urlEncode(productId, 'UTF-8'));
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setHeader('Authorization', 'Bearer sk_test_51Uczk2I5PEHSye2Ooc6EDSnhjOeGZ8cXOSOSQtKxJK5XeciQTJYnl8YUoLJxaeyP4CNSpCdaZS3IYPZbuvrdvVul00G9RCMRR0');
        
        Http http = new Http();
        HttpResponse res = http.send(req);
        
        Map<String, Object> resMap = (Map<String, Object>)JSON.deserializeUntyped(res.getBody());
        List<Object> data = (List<Object>)resMap.get('data');
        
        List<Map<String, Object>> pricesMap = new List<Map<String, Object>>();
        
        for(Object price : data){
            Map<String, Object> priceMap = (Map<String, Object>)price;
            pricesMap.add(priceMap);
        }
        
        return pricesMap;
    }
}