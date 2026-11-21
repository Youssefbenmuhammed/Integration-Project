public class ContactTitleUpdateBatch implements Database.Batchable<sObject>{

    public Database.QueryLocator start(Database.BatchableContext context){
        
 		return Database.getQueryLocator([select Id, Title, Account.Industry from Contact where Account.Industry = 'Technology' and Title != null]);
    }
    
    public void execute(Database.BatchableContext context, List<Contact> scope){
        if(scope != null && !scope.isEmpty()){
            for(Contact con : scope){
                if(!con.Title.startsWith('Tech - ')){
                    con.Title = 'Tech - ' + con.Title;
                }
            }
        }
        update scope;
    }
    
    public void finish(Database.BatchableContext context){
        
    }
}