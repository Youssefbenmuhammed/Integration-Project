public with sharing class QueueablesExamples implements Queueable {
    private Set<Id> accountIds;
    
    public QueueablesExamples(Set<Id> accountIds) {
        this.accountIds = accountIds;
    }
    
    public void execute(QueueableContext context) { 
        List<Account> accounts = [
            SELECT Id, Description 
            FROM Account 
            WHERE Id IN :accountIds
        ];
        
        for(Account account : accounts) {
            account.Description = 'Updated by Queueable';
        }
        
        update accounts;
    }
}