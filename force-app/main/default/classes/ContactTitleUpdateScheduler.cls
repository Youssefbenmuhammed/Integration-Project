public class ContactTitleUpdateScheduler implements Schedulable{

    public void execute(SchedulableContext context){
        
        Id jobId = Database.executeBatch(new ContactTitleUpdateBatch());
    }
}