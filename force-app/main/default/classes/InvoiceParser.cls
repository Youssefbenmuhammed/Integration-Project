public class InvoiceParser {

    
    public Boolean isPaid(String jsonString){
        Invoice invoice = (Invoice)JSON.deserialize(jsonString, Invoice.class);
        return invoice.paid;
    }
    
    
    
    
    public class Invoice{
        public String invoiceId;
        public Decimal total;
        public Boolean paid;
    }
}