public class CustomerValueCalculator {
	
    Map<String, Decimal> lifetimeValueMap = new Map<String, Decimal>();
    
    public Map<String, Decimal> calculateLifetimeValue(List<PurchaseRecord> records){
        
        if(records == null || records.isEmpty()){
            return lifetimeValueMap;
        }
        
        for(PurchaseRecord record: records){
            
            if(lifetimeValueMap.containsKey(record.customerId)){
                lifetimeValueMap.put(record.customerId, lifetimeValueMap.get(record.customerId) + record.purchaseAmount);
            } else {
                lifetimeValueMap.put(record.customerId, record.purchaseAmount);
            }
        }
        return lifetimeValueMap;
    }
}