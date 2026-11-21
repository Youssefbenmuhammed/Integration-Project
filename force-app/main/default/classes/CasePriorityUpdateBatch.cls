public class CasePriorityUpdateBatch implements Database.Batchable<sObject>{
    
    public Database.QueryLocator start(Database.BatchableContext context){
        
        return Database.getQueryLocator([select Id, Priority, Account.AnnualRevenue from Case where Status != 'Closed' and Account.AnnualRevenue != null]);
    }
    
    public void execute(Database.BatchableContext context, List<Case> scope){
        
        if(scope != null && !scope.isEmpty()){
            updatePriorities(scope);
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
    
    private void updatePriorities(List<Case> cases){
        
        for(Case caseRecord : cases){
            caseRecord.Priority = calculatePriority(caseRecord);
        }
    }
    
    private String calculatePriority(Case caseRecord){
        String tier;
        
        if (caseRecord.Account.AnnualRevenue > 1000000) {
            tier = 'High';
        } 
        else if (caseRecord.Account.AnnualRevenue > 100000) {
            tier = 'Medium';
        } 
        else {
            tier = 'Low';
        }
        return tier;
    }
}