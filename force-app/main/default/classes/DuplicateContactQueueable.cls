public class DuplicateContactQueueable implements Queueable{
	Set<Id> accountIds;
    
    public DuplicateContactQueueable(Set<Id> accountIds){
        this.accountIds = accountIds;
    }
    
    public void execute(QueueableContext context){
        
        ContactService.updatePossibleDupContactDescription(accountIds);
    }
}