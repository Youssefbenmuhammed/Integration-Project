public class InterestCalculator {
	
    public Decimal calculateSavingsInterest(BankAccount bankAcc, Decimal annualRate, Decimal months){
        Decimal savingInterest = 0;
        if(bankAcc.accountType == 'Savings'){
        savingInterest = bankAcc.balance * annualRate;
            return savingInterest;
        }
        return savingInterest;
    }
    
    public Decimal calculateCheckingInterest(BankAccount bankAcc, Decimal annualRate, Decimal months){
        Decimal checkInterest = 0;
        if(bankAcc.accountType == 'Checking'){
            checkInterest = bankAcc.balance * annualRate;
        return checkInterest;
        }
        return checkInterest;
    }
    
    public Decimal calculateTotalInterestEarned(BankAccount bankAcc1, BankAccount bankAcc2, Decimal savingAnnualRate, Decimal checkingAnnualRate, Decimal months){
        Decimal totalInterest = 0;
        if(bankAcc1.accountType == 'Savings'){
            totalInterest += calculateSavingsInterest(bankAcc1, savingAnnualRate, months);
        } else{
            totalInterest += calculateCheckingInterest(bankAcc1, checkingAnnualRate, months);
        }
        if(bankAcc2.accountType == 'Savings'){
        	totalInterest += calculateSavingsInterest(bankAcc2, savingAnnualRate, months);
        } else{
            totalInterest += calculateCheckingInterest(bankAcc2, checkingAnnualRate, months);
        }
        return totalInterest;
    }
}