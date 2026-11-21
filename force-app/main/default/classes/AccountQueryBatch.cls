public class AccountQueryBatch implements Database.Batchable<sObject> {

    public Database.QueryLocator start(Database.BatchableContext context){
        
        return Database.getQueryLocator([SELECT Id, Name FROM Account]);
    }
    
    public void execute(Database.BatchableContext context, List<Account> scope){
        
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}