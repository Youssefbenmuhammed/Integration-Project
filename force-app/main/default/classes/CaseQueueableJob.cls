public class CaseQueueableJob implements Queueable{

    public void execute(QueueableContext context){
        insert new Case(Subject = 'Queueable Case', Status = 'New');
    }
}