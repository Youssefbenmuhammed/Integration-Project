public class CaseEscalationScheduler implements Schedulable{

    public void execute(SchedulableContext context){
        
        Id jobId = Database.executeBatch(new CaseEscalationBatch(), 50);
    }
}