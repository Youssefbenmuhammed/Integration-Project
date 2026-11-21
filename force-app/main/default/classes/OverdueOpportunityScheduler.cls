public class OverdueOpportunityScheduler implements Schedulable{

    public void execute(SchedulableContext context){
        
        Id jobId = Database.executeBatch(new OverdueOpportunityBatch(), 100);
    }
}