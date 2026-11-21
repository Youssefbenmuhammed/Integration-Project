public class AccountAddressBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        
        return Database.getQueryLocator([SELECT Id, Description, BillingCity, BillingCountry from Account where BillingCity != null AND BillingCountry != null]);
    }
    
    public void execute(Database.BatchableContext context, List<Account> scope){
        
        if(scope != null && !scope.isEmpty()){
            updateDescriptions(scope);
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
    
    
    private void updateDescriptions(List<Account> accounts){
        
        for(Account acc : accounts){
            acc.Description = buildAddress(acc);
        }
    }
    
    private String buildAddress(Account accountRecord){
        return accountRecord.BillingCity + ', ' + accountRecord.BillingCountry;
    }
}