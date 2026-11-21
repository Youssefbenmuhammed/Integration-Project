public class CaseResolutionCalculator {
    
    public Map<String, Decimal> calculateAverageResolutionTime(List<CaseRecord> records){
        
        
        Map<String, Decimal> averageResoultionTime = new Map<String, Decimal>();
        Map<String, Integer> casesPerAgent = new Map<String, Integer>();
        
        if(records == null || records.isEmpty()){
            return averageResoultionTime;    
        }
        
       for(CaseRecord record: records){
            if(record.agentId != null || record.resolutionTime != null){
                if(casesPerAgent.containsKey(record.agentId)){
                    casesPerAgent.put(record.agentId, casesPerAgent.get(record.agentId) + 1);
                } else {
                    casesPerAgent.put(record.agentId, 1);
                }
            }
        }
        for(CaseRecord record: records){
            if(record.agentId != null || record.resolutionTime != null){
                if(averageResoultionTime.containsKey(record.agentId)){
                    averageResoultionTime.put(record.agentId, averageResoultionTime.get(record.agentId) + (record.resolutionTime / casesPerAgent.get(record.agentId)));
                } else {
                    averageResoultionTime.put(record.agentId, record.resolutionTime / casesPerAgent.get(record.agentId));
                }
            }
        }
        System.debug(averageResoultionTime.keySet());
        System.debug(averageResoultionTime.values());
        return averageResoultionTime;
    }
}