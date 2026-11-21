public class LeadScoringSummaryBatch implements Database.Batchable<sObject>{
    
    public Database.QueryLocator start(Database.BatchableContext context){
        
        return Database.getQueryLocator([select Id, Name, NumberOfEmployees, AnnualRevenue, Industry, Description from Lead where IsConverted = false]);
    }
    
    public void execute(Database.BatchableContext context, List<Lead> scope){
        
        if(scope != null && !scope.isEmpty()){
            processLeads(scope);
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
    
    private void processLeads(List<Lead> leads){
        
        for(Lead leadRecord : leads){
            leadRecord.Description = buildScoreSummary(leadRecord);
        }
    }
    
    private Integer calculateScore(Lead leadRecord){
        
        Integer score = 0;
        if(leadRecord.NumberOfEmployees > 500){
            score += 30;
        } else if(leadRecord.NumberOfEmployees > 100){
            score += 20;
        } else {
            score += 10;
        }
        if(leadRecord.AnnualRevenue > 1000000){
            score += 25;
        } else if(leadRecord.AnnualRevenue > 100000){
            score += 15;
        } else {
            score += 5;
        }
        return score;
    }
    
    private String buildScoreSummary(Lead leadRecord){
        return 'Score: ' + calculateScore(leadRecord) + ' | Industry: ' + leadRecord.Industry + ' | Employees: ' + leadRecord.NumberOfEmployees;
    }
}