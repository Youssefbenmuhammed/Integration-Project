public class ContactCleanupBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        return Database.getQueryLocator([SELECT Id,Description FROM Contact]);
    }
    
    public void execute(Database.BatchableContext context, List<Contact> scope){
        if(scope != null && !scope.isEmpty()){
            for(Contact con : scope){
                if(con.Description == null){
                	con.Description = 'Cleaned';   
                }
            }
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}