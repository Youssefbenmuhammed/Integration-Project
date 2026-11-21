public class OpportunityDiscountBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        return Database.getQueryLocator([SELECT Id, Amount, Description from Opportunity where Amount != null and IsClosed = false]);
    }
    
    public void execute(Database.BatchableContext context,List<Opportunity> scope){
        if(scope != null && !scope.isEmpty()){
            applyDiscounts(scope);
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
    
    
    private void applyDiscounts(List<Opportunity> opportunities){
        for(Opportunity opp : opportunities){
            opp.Description = getDiscountText(opp);
        }
    }
    
    private String getDiscountText(Opportunity opp){
        if(opp.Amount > 50000){
            return 'Discount: 20%';
        } else if (opp.Amount > 20000){
            return 'Discount: 10%';
        } else if(opp.Amount > 10000){
            return 'Discount: 5%';
        } else {
            return 'No discount';
        }
    }
}