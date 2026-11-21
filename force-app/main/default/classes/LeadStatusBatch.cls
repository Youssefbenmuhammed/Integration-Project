public class LeadStatusBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        return Database.getQueryLocator([SELECT Id, Status, Description FROM Lead WHERE IsConverted = false]);
    }
    
    public void execute(Database.BatchableContext context, List<Lead> scope){
        if(scope != null && !scope.isEmpty()){
            for(Lead record : scope){
                if(record.Status == 'Open - Not Contacted'){
                    record.Description = 'New lead - needs attention';
                } else if(record.Status == 'Working - Contacted'){
                    record.Description = 'In progress';
                } else {
                    record.Description = 'Ready for conversion';
                }
            }
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}