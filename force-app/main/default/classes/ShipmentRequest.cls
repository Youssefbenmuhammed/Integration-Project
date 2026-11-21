public class ShipmentRequest {

    public String shipmentId;
    public Warehouse destination;
    public Warehouse origin;
    
    
    public String createJson(String shipmentId, String originId, String originCity, String originZip, String destId, String destCity, String destZip){
        
        ShipmentRequest request = new ShipmentRequest();
        request.shipmentId = shipmentId;
        Warehouse originWarehouse = new Warehouse();
        originWarehouse.warehouseId = originId;
        Location originLocation = new Location();
        originLocation.city = originCity;
        originLocation.zip = originZip;
        
        originWarehouse.location = originLocation;
        
        Warehouse destWarehouse = new Warehouse();
        destWarehouse.warehouseId = destId;
        Location destLocation = new Location();
        destLocation.city = destCity;
        destLocation.zip = destZip;
        destWarehouse.location = destLocation;
        
        request.origin = originWarehouse;
        request.destination = destWarehouse;
        
        String jsonString = JSON.serialize(request);
        return jsonString;
        
    }
    
    
    
    
    
    public Class Warehouse{
        
        public String warehouseId;
        public Location location;
    }
    
    public class Location{
        
        public String city;
        public String zip;
    }
}