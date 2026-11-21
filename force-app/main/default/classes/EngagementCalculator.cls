public class EngagementCalculator {
    
    public Map<String, Decimal> calculateEngagementScore(List<InteractionRecord> records){
        
        Map<String, Decimal> engagementPerContact = new Map<String, Decimal>();
        
        if(records == null || records.isEmpty()){
            return engagementPerContact;    
        }
        
        for(InteractionRecord record: records){
            if(record.contactId != null || record.interactionScore != null){
                if(engagementPerContact.containsKey(record.contactId)){
                    engagementPerContact.put(record.contactId, engagementPerContact.get(record.contactId) + record.interactionScore);
                } else {
                    engagementPerContact.put(record.contactId, record.interactionScore);
                }
            }
        }

        return engagementPerContact;
    }

}