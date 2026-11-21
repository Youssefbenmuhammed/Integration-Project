public class JunkLeadCleanupBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        
 		return Database.getQueryLocator([SELECT Id FROM Lead WHERE Email = null AND CreatedDate < LAST_N_DAYS:365 AND Status = 'Open - Not Contracted']);       
    }
    
    public void execute(Database.BatchableContext context, List<Lead> scope){
        if(scope != null && !scope.isEmpty()){
        	delete scope;   
        }
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}