public class InactiveAccountScheduler implements Schedulable{

    public void execute(SchedulableContext context){
        
        Id jobId = Database.executeBatch(new InactiveAccountBatch(), 200);
    }
}