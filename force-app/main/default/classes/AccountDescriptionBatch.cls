public class AccountDescriptionBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        
        return Database.getQueryLocator([SELECT Id, Description FROM Account]);
    }
    
    public void execute(Database.BatchableContext context, List<Account> scope){
        
        if(scope != null && !scope.isEmpty()){
            for(Account acc : scope){
                acc.Description = 'Processed';
            }
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        	
    }
}