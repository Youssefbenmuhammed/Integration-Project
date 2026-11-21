public class AccountQueueableJob implements Queueable {

    public void execute(QueueableContext context){
        insert new Account(Name= 'Created By Queueable');
    }
}