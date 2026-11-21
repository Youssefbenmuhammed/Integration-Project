public class SimpleBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        
        return Database.getQueryLocator([SELECT Id FROM Account LIMIT 1]);
    }
    
    public void execute(Database.BatchableContext context, List<Account> scope){
        
        
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}