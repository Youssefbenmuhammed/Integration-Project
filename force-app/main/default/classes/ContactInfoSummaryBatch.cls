public class ContactInfoSummaryBatch implements Database.Batchable<sObject>{
    
    public Database.QueryLocator start(Database.BatchableContext context){
        
        return Database.getQueryLocator([select Id, FirstName, LastName, Title, Description, Account.Name, Account.Industry from Contact where AccountId != null]);
    }
    
    public void execute(Database.BatchableContext context, List<Contact> scope){
        
        if(scope != null && !scope.isEmpty()){
            updateSummaries(scope);
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
    
    private void updateSummaries(List<Contact> contacts){
        
        for(Contact con : contacts){
            con.Description = buildSummary(con);
        }
    }
    
    private String buildSummary(Contact contact){
        
        if(contact.Title != null){
            return contact.FirstName + ' ' + contact.LastName + ' - ' + contact.Title + ' at ' + contact.Account.Name + ' (' + contact.Account.Industry + ')';
        } else {
            return contact.FirstName + ' ' + contact.LastName + ' - ' + 'Employee' + ' at ' + contact.Account.Name + ' (' + contact.Account.Industry + ')';
        }
        
    }
}