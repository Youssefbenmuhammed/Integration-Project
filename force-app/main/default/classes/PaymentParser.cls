public class PaymentParser {

    public Decimal getAmount(String jsonString){
        
        Payment payment = (Payment)JSON.deserialize(jsonString, Payment.class);
        return payment.amount;
    }
    
    
    
    public class Payment{
        
        public String paymentId;
        public Decimal amount;
        public String currencyCode;
    }
}