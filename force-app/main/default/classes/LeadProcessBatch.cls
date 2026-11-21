public class LeadProcessBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        
        return Database.getQueryLocator([SELECT Id, Name, Status, Description FROM Lead WHERE IsConverted = false]);
    }
    
    public void execute(Database.BatchableContext context, List<Lead> scope){
        
        if(scope != null && !scope.isEmpty()){
            for(Lead rec : scope){
                rec.Description = 'Processed by batch';
            }
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}