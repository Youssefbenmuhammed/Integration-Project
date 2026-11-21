public class LeadRatingBatch implements Database.Batchable<sObject> {

    public Database.QueryLocator start(Database.BatchableContext context){
        
        return Database.getQueryLocator([SELECT Id, NumberOfEmployees, Rating FROM Lead WHERE IsConverted = false AND NumberOfEmployees != null]);
    }
    
    public void execute(Database.BatchableContext context, List<Lead> scope){
        
        if(scope != null && !scope.isEmpty()){
            for(Lead record : scope){
                if(record.NumberOfEmployees > 1000){
                    record.Rating = 'Hot';
                } else if(record.NumberOfEmployees >= 100 && record.NumberOfEmployees <= 1000){
                    record.Rating = 'Warm';
                } else {
                    record.Rating = 'Cold';
                }
            }
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}