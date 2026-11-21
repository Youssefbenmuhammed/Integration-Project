public class EventParticipationTracker {
	
    
    public Map<String, Integer> trackParticipation(List<EventRecord> records){
        
        Map<String, Integer> eventAttendes = new Map<String, Integer>();
        
        if(records == null || records.isEmpty()){
            return eventAttendes;    
        }
        
        for(EventRecord record: records){
            if(record.eventName != null || record.numParticipants != null){
                if(eventAttendes.containsKey(record.eventName)){
                    eventAttendes.put(record.eventName, eventAttendes.get(record.eventName) + record.numParticipants);
                } else {
                    eventAttendes.put(record.eventName, record.numParticipants);
                }
            }
        }

        return eventAttendes;
    }
}