public class OpportunityStatusBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        return Database.getQueryLocator([SELECT Id, Description from Opportunity where IsClosed = false]);
    }
    
    public void execute(Database.BatchableContext context, List<Opportunity> scope){
        if(scope != null && !scope.isEmpty()){
            setDescription(scope);
        }
        
        Database.SaveResult[] results = Database.update(scope, false);
        
        for(Integer i = 0; i < results.size(); i++){
            if(results[i].isSuccess()){
                System.debug('Opportunity was successfully updated: ' + scope[i].Id);
            } else {
                System.debug('Failed to update: ' + scope[i].Id + 'Error: ' + results[i].getErrors()[0].getMessage() + 'Status code: ' + results[i].getErrors()[0].getStatusCode());
            }
        }
    }
    
    public void finish(Database.BatchableContext context){
        
    }
    
    public void setDescription(List<Opportunity> opportunities){
        for(Opportunity opp : opportunities){
            opp.Description = 'Reviewed by Batch';
        }
    }
}