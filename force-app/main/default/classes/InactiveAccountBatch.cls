public class InactiveAccountBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        
 		return Database.getQueryLocator([SELECT Id, Description FROM Account WHERE LastModifiedDate < LAST_N_DAYS:365]);       
    }
    
    public void execute(Database.BatchableContext context, List<Account> scope){
        if(scope != null && !scope.isEmpty()){
            for(Account acc : scope){
                acc.Description = 'Inactive - No activity for 1 year';
            }
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}