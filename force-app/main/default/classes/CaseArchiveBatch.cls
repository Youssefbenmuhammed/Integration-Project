public class CaseArchiveBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        return Database.getQueryLocator([SELECT Id, Description FROM Case WHERE Status = 'Closed']);
    }
    
    public void execute(Database.BatchableContext context, List<Case> scope){
        if(scope != null && !scope.isEmpty()){
            for(Case caseRecord : scope){
                caseRecord.Description = 'Archived';
            }
        }
        Database.SaveResult[] results = Database.update(scope, false);
        
        for(Integer i = 0; i < results.size(); i++){
            if(results[i].isSuccess()){
                System.debug('Case updated: ' + scope[i].Id);
            } else {
                System.debug('Case update failed: ' + scope[i].Id + ', Error: ' + results[i].getErrors()[0].getMessage() + ', Status code: ' + results[i].getErrors()[0].getStatusCode());
            }
        }
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}