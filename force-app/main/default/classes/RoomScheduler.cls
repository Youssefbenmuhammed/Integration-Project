public class RoomScheduler {
    
    public Map<String, Integer> findAvailableRooms(List<Map<String, Object>> rooms){
        
        Map<String, Integer> slotsToBook = new Map<String, Integer>();
        if(rooms == null || rooms.isEmpty()){
            return slotsToBook;
        }
        
        for(Map<String,Object> room : rooms){
            if(room != null && !room.isEmpty()){
                String roomName = (String)room.get('roomName');
                List<Map<String,Object>> bookings = (List<Map<String,Object>>)room.get('bookings');
                
                bookings.sort(new BookingComparator());
                
                slotsToBook.put(roomName, 0);
                for(Integer i = 0; i < bookings.size() - 1; i++){
                    
                    if(bookings[i] != null && !bookings[i].isEmpty() && bookings[i + 1] != null && !bookings[i + 1].isEmpty()){
                        Datetime startDate = (Datetime)bookings[i+1].get('startTime');
                        Datetime endDate = (Datetime)bookings[i].get('endTime');
                        
                        if(startDate > endDate){
                            slotsToBook.put(roomName, slotsToBook.get(roomName) + 1);
                        }
                    }
                }
            }
        }
        System.debug(slotsToBook);
        return slotsToBook;
    }

}