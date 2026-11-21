public class Customer {

    public String customerId;
    public String name;
    public String contactInfo;
    public BankAccount primaryAccount;
    public BankAccount secondaryAccount;
    
    public Decimal calculateTotalBalance(){
        Decimal totalBalance = primaryAccount.balance + secondaryAccount.balance;
        return totalBalance;
    }
    
    public void setPrimaryAccount(BankAccount primary){
        primaryAccount = primary;
    }
    
    public void setSecondaryAccount(BankAccount secondary){
        secondaryAccount = secondary;
    }
    
    public String getCustomerSummary(){
        String str = 'Customer Id ' + customerId + '\n' + 'Name ' + name + '\n' + 'Total Balance ' + calculateTotalBalance() + '\n' + 'Contact Info ' + contactInfo + '\n' + 'Primary Account ' + primaryAccount + '\n' + 'Secondary Account ' + secondaryAccount + '.';
    	return str;
    }
}