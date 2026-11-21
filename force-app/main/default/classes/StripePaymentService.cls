public class StripePaymentService {

    
    public HttpRequest createPaymentRequest(String name, String email, Decimal amount, String currencyCode){
        
        CustomerInfo custInfo = new CustomerInfo();
        custInfo.name = name;
        custInfo.email = email;
        PaymentDetails details = new PaymentDetails();
        details.amount = amount;
        details.currencyCode = currencyCode;
        PaymentRequest paymentReq = new PaymentRequest();
        paymentReq.customer = custInfo;
        paymentReq.payment = details;
        
        String jsonString = JSON.serialize(paymentReq);
        
        HttpRequest req = new HttpRequest();
        req.setMethod('POST');
        req.setBody(jsonString);
        return req;
        
    }
    
    public String parsePaymentResponse(String jsonResponse){
        
        
        Map<String, Object> resMap = (Map<String, Object>)JSON.deserializeUntyped(jsonResponse);
        
        return (String)resMap.get('paymentId');
    }
    
    
    
    
    public class PaymentRequest{
        
        public CustomerInfo customer;
        public PaymentDetails payment;
    }
    
    public class CustomerInfo{
        public String name;
        public String email;
    }
    
    public class PaymentDetails{
        public String currencyCode;
        public Decimal amount;
    }
}