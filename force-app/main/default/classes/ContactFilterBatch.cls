public class ContactFilterBatch implements Database.Batchable<sObject>{
	
    public Database.QueryLocator start(Database.BatchableContext context){
        
        return Database.getQueryLocator([SELECT Id, FirstName, LastName, Email FROM Contact]);
    }
    
    public void execute(Database.BatchableContext context, List<Contact> scope){
        
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}