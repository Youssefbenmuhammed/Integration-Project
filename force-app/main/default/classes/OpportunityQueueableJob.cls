public class OpportunityQueueableJob implements Queueable {

    public void execute(QueueableContext context){
		
        Account acc = new Account(Name= 'Queueable Account');
        insert acc;
        insert new Opportunity(Name= 'Queueable Opportunity', StageName = 'Prospecting', CloseDate = Date.today().addDays(30), AccountId = acc.Id);
    }
}