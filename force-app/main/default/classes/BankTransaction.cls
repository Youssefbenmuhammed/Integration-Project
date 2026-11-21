public class BankTransaction {
    
	public String transactionId ='';
    public Date transactionDate;
    public Decimal amount;
    public String transactionType;
    public String relatedAccount;
    
    
    public Decimal calculateTransactionFee(){
        
        Decimal transactionFees= amount * 0.0025;
        System.debug(transactionFees);
        return transactionFees;
    }
    
    public String getTransactionDetails(){
        String transactionDetails = 'Your transaction Id is ' + transactionId + '\n' + 'Transaction Date ' + transactionDate + '\n' + 'Amount ' + amount + 'Transaction type ' + transactionType + '\n' + 'Related Account ' + relatedAccount + '.';
    	return transactionDetails;
    }
}