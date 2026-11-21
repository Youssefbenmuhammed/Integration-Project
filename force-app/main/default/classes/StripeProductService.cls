public class StripeProductService {

    public HttpRequest buildCreateProductRequest(Product2 product){
        
        String productEncoded = 'name=' + EncodingUtil.urlEncode(product.Name, 'UTF-8') + '&description=' + EncodingUtil.urlEncode(product.Description, 'UTF-8');
        
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://api.stripe.com/v1/products');
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setHeader('Authorization', 'Bearer sk_test_51Uczk2I5PEHSye2Ooc6EDSnhjOeGZ8cXOSOSQtKxJK5XeciQTJYnl8YUoLJxaeyP4CNSpCdaZS3IYPZbuvrdvVul00G9RCMRR0');
        req.setBody(productEncoded);
        return req;
    }
    
    public String createProduct(Product2 product){
        
        String productEncoded = 'name=' + EncodingUtil.urlEncode(product.Name, 'UTF-8') + '&description=' + EncodingUtil.urlEncode(product.Description, 'UTF-8');
        
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://api.stripe.com/v1/products');
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setHeader('Authorization', 'Bearer sk_test_51Uczk2I5PEHSye2Ooc6EDSnhjOeGZ8cXOSOSQtKxJK5XeciQTJYnl8YUoLJxaeyP4CNSpCdaZS3IYPZbuvrdvVul00G9RCMRR0');
        req.setBody(productEncoded);
        
        Http http = new Http();
        HttpResponse res = http.send(req);
        
        return res.getBody();
    }
    
    
    public List<Product2> getProductsByName(String name){
        
        String query = 'name~\'' + name + '\'';
        
        HttpRequest req = new HttpRequest();
        req.setMethod('GET');
        req.setEndpoint('https://api.stripe.com/v1/products/search?query='+ EncodingUtil.urlEncode(query, 'UTF-8'));
        req.setHeader('Authorization', 'Bearer sk_test_51Uczk2I5PEHSye2Ooc6EDSnhjOeGZ8cXOSOSQtKxJK5XeciQTJYnl8YUoLJxaeyP4CNSpCdaZS3IYPZbuvrdvVul00G9RCMRR0');
        
        Http http = new Http();
        
        HttpResponse res = http.send(req);
        
        List<Product2> products = new List<Product2>();
        
        if(res.getStatusCode() == 200){
        	Map<String, Object> resMap = (Map<String, Object>)JSON.deserializeUntyped(res.getBody());
            List<Object> data = (List<Object>)resMap.get('data');

            for(Object prod : data){
                Map<String, Object> product = (Map<String, Object>)prod;
                Product2 prod2 = new Product2();
                prod2.Name = (String)product.get('name');
                prod2.Description = (String)product.get('description');
                products.add(prod2);
            }
        }
        return products;
    }
    
    
}