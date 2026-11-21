public class BookingParser {
    
    
    public String getGuestEmail(String jsonString){
        Booking booking = (Booking)JSON.deserialize(jsonString, Booking.class);
        return booking?.guest?.email;
    }
    
    
    public String getRoomNumber(String jsonString){
        Booking booking = (Booking)JSON.deserialize(jsonString, Booking.class);
        return booking?.room?.roomNumber;
    }
    
    
    public class Booking{
        public String bookingId;
        public Guest guest;
        public Room room; 
    }
    
    
    public class Guest{
        public String guestName;
        public String email;
    }
    
    public class Room{
        public String roomNumber;
        public Integer floor;
    }
}