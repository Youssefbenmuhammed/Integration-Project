public class RevenueCalculator {
	
    public Map<String, Decimal> calculateAnnualRevenue(List<TransactionRecord> records){
        
        Map<String, Decimal> annualRevenueMap = new Map<String,Decimal>();
        
        if(records == null || records.isEmpty()){
            return annualRevenueMap;
        }
        
        for(TransactionRecord record: records){
            String accId = record.accountId;
            Decimal amount = record.amount;
            
            if(annualRevenueMap.containsKey(accId)){
                annualRevenueMap.put(accId, annualRevenueMap.get(accId) + amount);
            } else {
                annualRevenueMap.put(accId, amount);
            }
        }
        return annualRevenueMap;
    }
}