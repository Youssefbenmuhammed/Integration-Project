public class SalesCalculator {
    
    public Map<String, Decimal> calculateTotalSales(List<SalesRecord> records){
        
        Map<String, Decimal> salesPerPerson = new Map<String, Decimal>();
        
        if(records == null || records.isEmpty()){
            return salesPerPerson;    
        }
        
        for(SalesRecord record: records){
            if(record.salespersonName != null || record.saleAmount != null){
                if(salesPerPerson.containsKey(record.salespersonName)){
                    salesPerPerson.put(record.salespersonName, salesPerPerson.get(record.salespersonName) + record.saleAmount);
                } else {
                    salesPerPerson.put(record.salespersonName, record.saleAmount);
                }
            }
        }

        return salesPerPerson;
    }
}