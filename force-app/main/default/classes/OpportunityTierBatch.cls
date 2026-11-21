public class OpportunityTierBatch implements Database.Batchable<sObject>{
    
    public Database.QueryLocator start(Database.BatchableContext context){
        
        return Database.getQueryLocator([select Id, Amount, Description from Opportunity where Amount != null and IsClosed = false]);
    }
    
    public void execute(Database.BatchableContext context, List<Opportunity> scope){
        
        if(scope != null && !scope.isEmpty()){
            assignTiers(scope);
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
    
    private void assignTiers(List<Opportunity> opportunities){
        for(Opportunity opp : opportunities){
            opp.Description = getTier(opp);
        }
    }
    
    private String getTier(Opportunity opp){
        String tier;
        
        if (opp.Amount > 100000) {
            tier = 'Tier 1 - Enterprise';
        } 
        else if (opp.Amount > 25000) {
            tier = 'Tier 2 - Business';
        } 
        else {
            tier = 'Tier 3 - Standard';
        }
        return tier;
    }
}