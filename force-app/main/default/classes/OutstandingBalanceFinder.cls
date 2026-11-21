public class OutstandingBalanceFinder {

    public List<CustomerBalance> findCustomersWithOutstandingBalances(List<Transactions> records){
        
        Map<String, CustomerBalance> balances = new Map<String, CustomerBalance>();
        
        if(records == null || records.isEmpty()){
            return balances.values();
        }
        
        for(Transactions record: records){
            String id = record.customerId;
            Decimal amount = record.transactionAmount;
            
            if(balances.containsKey(id)){
                balances.put(id, new CustomerBalance(id,balances.get(id).outstandingBalance + amount));
            } else {
                balances.put(id, new CustomerBalance(id, amount));
            }
        }
        return balances.values();
    }
}