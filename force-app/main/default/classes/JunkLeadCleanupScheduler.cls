public class JunkLeadCleanupScheduler implements Schedulable{

    public void execute(SchedulableContext context){
        
        Id jobId = Database.executeBatch(new JunkLeadCleanupBatch(), 200);
    }
}