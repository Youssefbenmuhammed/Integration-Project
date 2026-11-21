public class BookingRequest {

    public String bookingId;
    public Guest guest;
    public Room room;
    
    
    public String toJsonString(String bookingId, String guestName, String email, String roomType, Integer nights){
        
        BookingRequest request = new BookingRequest();
        request.bookingId = bookingId;
        Guest requestGuest = new Guest();
        requestGuest.guestName = guestName;
        requestGuest.email = email;
        Room requestRoom = new Room();
        requestRoom.roomType = roomType;
        requestRoom.nights = nights;
        request.guest = requestGuest;
        request.room = requestRoom;
        
        String jsonString = JSON.serialize(request);
        return jsonString;
    }
    
    
    
    public class Room{
        
        public String roomType;
        public Integer nights;
    }
    
    public Class Guest{
        public String guestName;
        public String email;
    }
}