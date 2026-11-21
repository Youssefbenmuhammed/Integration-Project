public class ShipmentParser {

    public String getDestinationCity(String jsonString){
        
        Shipment parser = (Shipment)JSON.deserialize(jsonString, Shipment.class);
        return parser?.destination?.location?.city;
    }
    
    
    public class Shipment{
    	
        public String shipmentId;
        public Warehouse origin;
        public Warehouse destination;
    }
    
    public class Warehouse{
        
        public String warehouse;
        public Location location;
    }
    
    public class Location{
        
        public String city;
        public String zip;
    }
        }