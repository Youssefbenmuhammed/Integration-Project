public class MonthlySalesReport {
    
    public Map<String, Decimal> generateReport(List<SalesRecord> salesRecords){
        
        Map<String, Decimal> salesPerMonth = new Map<String, Decimal>();
        
        if(salesRecords == null || salesRecords.isEmpty()){
            return salesPerMonth;    
        }
        
        for(SalesRecord record: salesRecords){
            
            if(record.saleDate != null || record.saleAmount != null){
                Datetime dtSaleDate = Datetime.newInstance(record.saleDate, Time.newInstance(0,0,0,0));
                String yearMonth = dtSaleDate.format('YYYY-MM');
                if(salesPerMonth.containsKey(yearMonth)){
                    salesPerMonth.put(yearMonth, salesPerMonth.get(yearMonth) + record.saleAmount);
                } else {
                    salesPerMonth.put(yearMonth, record.saleAmount);
                }
            }
        }
        System.debug(salesPerMonth.keySet());
        System.debug(salesPerMonth.values());
        return salesPerMonth;
    }
}