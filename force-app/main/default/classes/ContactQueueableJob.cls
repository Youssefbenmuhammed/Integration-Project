public class ContactQueueableJob implements Queueable{

    public void execute(QueueableContext context){
        insert new Contact(FirstName = 'Queueable', LastName = 'Contact');
    }
}