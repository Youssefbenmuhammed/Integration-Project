public class ShippingIntegrationService {
    
    public HttpRequest createShipmentRequest(String shipmentId, String originStreet, String originCity, String originZip, String originCountry, String destStreet
                                             , String destCity, String destZip, String destCountry, Decimal weight, String dimensions){
                                                 
                                                ShipmentRequest shipment = new ShipmentRequest();
                                                shipment.shipmentId = shipmentId;
                                                 Address shipmentOrigin = new Address();
                                                 shipmentOrigin.street = originStreet;
                                                 shipmentOrigin.city = originCity;
                                                 shipmentOrigin.zip = originZip;
                                                 shipmentOrigin.country = originCountry;
                                                 Address shipmentDestination = new Address();
                                                 shipmentDestination.street = destStreet;
                                                 shipmentDestination.city = destCity;
                                                 shipmentDestination.zip = destZip;
                                                 shipmentDestination.country= destCountry;
                                                 PackageInfo shipPackage = new PackageInfo();
                                                 shipPackage.weight = weight;
                                                 shipPackage.dimensions = dimensions;
                                                 shipment.origin = shipmentOrigin;
                                                 shipment.destination = shipmentDestination;
                                                 shipment.shipmentPackage = shipPackage;
                                                 String jsonString = JSON.serialize(shipment);
                                                 HttpRequest req = new HttpRequest();
                                                 req.setMethod('POST');
                                                 req.setBody(jsonString);
                                                 return req;

        
    }
    
    public String getTrackingNumber(String response){
        
        ShipmentResponse res = (ShipmentResponse)JSON.deserialize(response, ShipmentResponse.class);
        return res.tracking.trackingNumber;
        
    }

    // Request Classes

    public class Address {
        public String street;
        public String city;
        public String zip;
        public String country;
    }

    public class PackageInfo {
        public Decimal weight;
        public String dimensions;
    }

    public class ShipmentRequest {
        public String shipmentId;
        public Address origin;
        public Address destination;
        public PackageInfo shipmentPackage;
    }

    // Response Classes

    public class TrackingInfo {
        public String trackingNumber;
        public String carrier;
    }

    public class ShipmentResponse {
        public String shipmentId;
        public String status;
        public TrackingInfo tracking;
        public Decimal estimatedCost;
    }

}