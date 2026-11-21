public class TrainCapacityChecker {

    public Integer findSeat(Integer maxCapacity, List<TrainCarriage> carriages){
    	    
        if(maxCapacity == null || carriages == null || carriages.isEmpty()){
            return -1;
        }
        
        Integer maxCapacityPerCarriage = maxCapacity / carriages.size();
        
        for(TrainCarriage carr : carriages){
            if(carr != null && carr.passengerCount <= maxCapacityPerCarriage / 2){
                return carr.carriageIndex;
            }
        }
        return -1;
    }
}