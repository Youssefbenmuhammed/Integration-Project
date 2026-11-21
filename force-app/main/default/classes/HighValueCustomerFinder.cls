public class HighValueCustomerFinder {

    public List<CustomerTotal> findHighValueCustomers(List<Transactions> transactions, Decimal threshold){
        
        List<CustomerTotal> customerList = new List<CustomerTotal>();
        Map<String, Decimal> totalTransactions = new Map<String, Decimal>();
        
        if(transactions == null || transactions.isEmpty() || threshold == null){
            return customerList;
        }
        
        
        for(Transactions trans : transactions){
            
            if(trans != null){
                if(totalTransactions.containsKey(trans.customerId)){
                    totalTransactions.put(trans.customerId, totalTransactions.get(trans.customerId) + trans.transactionAmount);
                } else {
                    totalTransactions.put(trans.customerId, trans.transactionAmount);
                }
            }
        }
        
        for(String customer : totalTransactions.keySet()){
            if(totalTransactions.get(customer) >= threshold){
                customerList.add(new CustomerTotal(customer, totalTransactions.get(customer)));
            }
        }
        
        return customerList;
    }
}