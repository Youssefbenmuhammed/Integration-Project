public class OpportunityCloseDateBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        Date todayDate = Date.today();
        return Database.getQueryLocator([SELECT Id, Name, CloseDate FROM Opportunity WHERE CloseDate < :todayDate AND IsClosed = false]);
    }
    
    public void execute(Database.BatchableContext context, List<Opportunity> scope){
        if(scope != null && !scope.isEmpty()){
            for(Opportunity opp: scope){
                opp.Description = 'Past due - needs attention';
            }
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}