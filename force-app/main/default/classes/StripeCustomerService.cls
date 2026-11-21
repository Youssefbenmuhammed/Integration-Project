public class StripeCustomerService {
    
    public HttpRequest buildCreateCustomerRequest(Contact contact){
        
        String encodedUrl = 'email=' + EncodingUtil.urlEncode(contact.email, 'UTF-8') + '&name=' + EncodingUtil.urlEncode(contact.FirstName + ' ' + contact.LastName, 'UTF-8');
        
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://api.stripe.com/v1/customers');
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setHeader('Authorization', 'Bearer rk_test_51Uczk2I5PEHSye2OSwz3e6xl4tSjVHUNWkww78WyV6jUmDjeFXZ6K4zAEFvHw1DKY9h6C34UmCzMIC7pi6w4CVhW00HXlZ4BF1');
        req.setBody(encodedUrl);
        return req;
    }
    
    public String createCustomer(Contact contact){
        
        String encodedUrl = 'email=' + EncodingUtil.urlEncode(contact.email, 'UTF-8') + '&name=' + EncodingUtil.urlEncode(contact.FirstName + ' ' + contact.LastName, 'UTF-8');
        
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://api.stripe.com/v1/customers');
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setHeader('Authorization', 'Bearer rk_test_51Uczk2I5PEHSye2OSwz3e6xl4tSjVHUNWkww78WyV6jUmDjeFXZ6K4zAEFvHw1DKY9h6C34UmCzMIC7pi6w4CVhW00HXlZ4BF1');
        req.setBody(encodedUrl);
        
        
        Http http = new Http();
        
        HttpResponse response = http.send(req);
        
        return response.getBody();        
    }
    
    public List<Contact> getCustomersByEmail(String email){
        
        String query = 'email:\'' + email + '\''; 
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://api.stripe.com/v1/customers/search?query=' + EncodingUtil.urlEncode(query, 'UTF-8'));
        req.setMethod('GET');
        req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        req.setHeader('Authorization', 'Bearer rk_test_51Uczk2I5PEHSye2OSwz3e6xl4tSjVHUNWkww78WyV6jUmDjeFXZ6K4zAEFvHw1DKY9h6C34UmCzMIC7pi6w4CVhW00HXlZ4BF1');
        
        Http http = new Http();
        
        HttpResponse response = http.send(req);
        
        List<Contact> customers = new List<Contact>();
        if(response.getStatusCode() == 200){
            
        Map<String, Object> res = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
        
        List<Object> data = (List<Object>)res.get('data');
        
        
        
        for(Object customerObj : data){
            
            Map<String, Object> customer = (Map<String, Object>)customerObj;
            
            Contact con = new Contact();
            
            con.Email = (String)customer.get('email');
            con.LastName = (String)customer.get('name');
            customers.add(con);
        }
        }
        
        return customers;
    }
    
}