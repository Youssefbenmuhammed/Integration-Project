public class TaskQueueableJob implements Queueable{

    public void execute(QueueableContext context){
        insert new Task(Subject = 'Created By Queueable', Priority= 'High');
    }
}