public class LeadQueueableJob implements Queueable{

    public void execute(QueueableContext context){
        insert new Lead(FirstName = 'Queueable', LastName= 'Lead', Company = 'Queueable Corp');
    }
}