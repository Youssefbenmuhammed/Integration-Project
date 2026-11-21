public class OrderIntegrationService {
    
    public HttpRequest buildOrderRequest(String orderId, String productId, Integer quantity, Decimal price, String street, String city, String country){
        OrderRequest order = new OrderRequest();
        order.orderId = orderId;
        
        ShippingAddress address = new ShippingAddress();
        address.street = street;
        address.city = city;
        address.country = country;
        
        OrderItem orderItems = new OrderItem();
        orderItems.productId = productId;
        orderItems.quantity = quantity;
        orderItems.price = price;
        
        order.item = orderItems;
        order.shipping = address;
        
        String jsonString = JSON.serialize(order);
        HttpRequest req = new HttpRequest();
        req.setMethod('POST');
        req.setBody(jsonString);
        return req;
    }
    
    public String extractConfirmation(String jsonResponse){
        
        OrderResponse response = (OrderResponse)JSON.deserialize(jsonResponse, OrderResponse.class);
        return response.confirmationId;
    }
    
    public class OrderRequest {
        public String orderId;
        public OrderItem item;
        public ShippingAddress shipping;
    }
    
    public class ShippingAddress {
        public String street;
        public String city;
        public String country;
    }
    
    public class OrderItem {
        public String productId;
        public Integer quantity;
        public Decimal price;
    }
    
    
    public class OrderResponse {
        public String confirmationId;
        public String estimatedDelivery;
        public Decimal totalPrice;
    }
}