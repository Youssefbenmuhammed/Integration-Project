public class OverdueOpportunityBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        
 		return Database.getQueryLocator([select Id, Description, CloseDate from Opportunity where CloseDate < TODAY and IsClosed = false]);       
    }
    
    public void execute(Database.BatchableContext context, List<Opportunity> scope){
        if(scope != null && !scope.isEmpty()){
            for(Opportunity opp : scope){
                opp.Description = 'OVERDUE - Past close date';
            }
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}