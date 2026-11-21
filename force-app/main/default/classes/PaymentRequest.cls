public class PaymentRequest {

    public String paymentId;
    public CardInfo card;
    public Amount amount;
    
    public String serialize(String paymentId, String cardType, String lastFour, Decimal value, String currencyCode){
        
        PaymentRequest payment = new PaymentRequest();
        payment.paymentId = paymentId;
        CardInfo info = new CardInfo();
        info.cardType = cardType;
        info.lastFour = lastFour;
        Amount paymentAmount = new Amount();
        paymentAmount.currencyCode = currencyCode;
        paymentAmount.value = value;
        
        payment.card = info;
        payment.amount = paymentAmount;
        
        String jsonString = JSON.serialize(payment);
        return jsonString;
    }
    
    
    public class CardInfo{
        
        public String cardType;
        public String lastFour;
    }
    
    public class Amount{
        
        public Decimal value;
        public String currencyCode;
    }
}