public class InvoiceApiService {
    
    
    public HttpRequest createInvoiceRequest(String invoiceNumber, String customerName, String email, String description, Decimal amount){
        
        InvoiceRequest invRequest = new InvoiceRequest();
        invRequest.invoiceNumber = invoiceNumber;
        
        LineItem item = new LineItem();
        item.description = description;
        item.amount = amount;
        
        BillingInfo bill = new BillingInfo();
        bill.customerName = customerName;
        bill.email = email;
        
        invRequest.billing= bill;
        invRequest.lineItem = item;
        
        String jsonString = JSON.serialize(invRequest);
        
        HttpRequest req = new HttpRequest();
        req.setMethod('POST');
        req.setBody(jsonString);
        
        return req;
    }
    
    
    public String getPaymentUrl(String response){
        
        InvoiceResponse res = (InvoiceResponse)JSON.deserialize(response, InvoiceResponse.class);
        return res.paymentLink.url;
    }

    // Request classes

    public class LineItem {
        public String description;
        public Decimal amount;
    }

    public class BillingInfo {
        public String customerName;
        public String email;
    }

    public class InvoiceRequest {
        public String invoiceNumber;
        public BillingInfo billing;
        public LineItem lineItem;
    }

    // Response classes

    public class PaymentLink {
        public String url;
        public String expiresAt;
    }

    public class InvoiceResponse {
        public String invoiceId;
        public Decimal total;
        public PaymentLink paymentLink;
    }

}