public class CaseEscalationBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        
 		return Database.getQueryLocator([select Id, IsEscalated, Subject from Case where Priority = 'High' and Status != 'Closed' and CreatedDate < LAST_N_DAYS:7]);
    }
    
    public void execute(Database.BatchableContext context, List<Case> scope){
        if(scope != null && !scope.isEmpty()){
            for(Case caseRecord : scope){
                caseRecord.Subject += ' [AUTO-ESCALATED]';
                caseRecord.IsEscalated = true;
            }
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}