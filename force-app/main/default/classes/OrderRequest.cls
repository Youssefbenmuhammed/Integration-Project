public class OrderRequest {

    public String orderId;
    public Decimal total;
    public Item item;
    
    public String buildJson(String orderId, Decimal total, String productName, Integer quantity){
    	
        OrderRequest order = new OrderRequest();
        order.orderId = orderId;
        order.total = total;
        
        Item orderItem = new Item();
        orderItem.productName = productName;
        orderItem.quantity = quantity;
        order.item = orderItem;
        
        String jsonString = JSON.serialize(order); 
        return jsonString;
    }
    
    public class Item{
        
        public String productName;
        public Integer quantity;
    }
}