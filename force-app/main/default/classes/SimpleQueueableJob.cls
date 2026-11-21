public class SimpleQueueableJob implements Queueable {
	
    public void execute(QueueableContext context){
        System.debug('Enqueue Job');
    }
}