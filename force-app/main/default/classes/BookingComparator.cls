public class BookingComparator implements Comparator<Map<String,Object>> {
	
    public Integer compare(Map<String,Object> booking1, Map<String,Object> booking2){
        
        Datetime booking1StartTime = (Datetime)booking1.get('startTime');
        Datetime booking2StartTime = (Datetime)booking2.get('startTime');
        
        if(booking1StartTime < booking2StartTime){
            return -1;
        } else if(booking1StartTime < booking2StartTime){
            return 1;
        }
        return 0;
    }
    
}