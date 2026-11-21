public class ContactMailingBatch implements Database.Batchable<sObject> {

    public Database.QueryLocator start(Database.BatchableContext context){
        
        return Database.getQueryLocator([SELECT Id, MailingCity, Account.BillingCity from Contact WHERE Account.BillingCity != null]);
    }
    
    public void execute(Database.BatchableContext context, List<Contact> scope){
        if(scope != null && !scope.isEmpty()){
            for(Contact con : scope){
                con.MailingCity = con.Account.BillingCity;
            }
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}