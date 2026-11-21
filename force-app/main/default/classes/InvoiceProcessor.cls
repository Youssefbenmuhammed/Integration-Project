public class InvoiceProcessor {

    public String getInvoiceId(String jsonString){
        
        Map<String, Object> jsonParser = (Map<String, Object>)JSON.deserializeUntyped(jsonString);
        return (String)jsonParser.get('invoiceId');
    }
    
    public Decimal getTotal(String jsonString){
        
        Map<String, Object> jsonParser = (Map<String, Object>)JSON.deserializeUntyped(jsonString);
        return (Decimal)jsonParser.get('total');
    }
    
    public Integer getLineItemCount(String jsonString){
        
        Map<String, Object> jsonParser = (Map<String, Object>)JSON.deserializeUntyped(jsonString);
        return ((List<Object>)jsonParser.get('lineItems')).size();
    }
}