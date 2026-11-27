public class AccountService {

    public static Account getAccountById(String accountId){

        try{
            Logger.info('Fetching account: ' + accountId);
            Account acc = [SELECT Id, Name FROM Account WHERE Id = :accountId];
            Logger.info('Account found', acc);
            Logger.saveLog();
            return acc;
        } catch(Exception e){
            Logger.error('Failed to fetch account', e);
            Logger.saveLog();
            return null;
        }
    }
















    /*public void accountCheck(){
        Account[] accounts = [SELECT Id,Name FROM Account WHERE Name = 'NonExistentAccount12345'];
        try {
            String acc = accounts[0].Name;
        } catch (Exception e){
            ErrorLogger.logError(e, 'Trigger', 'Account Processor');
        }
        
    }

    public Account createAccount(String jsonString){
        
        AccountData parsedJson = (AccountData)JSON.deserialize(jsonString, AccountData.class);
        Account acc = new Account(Name = parsedJson.accountName, Website = parsedJson.website);
        return acc;
    }
    
    
    
    public class AccountData{
        public String accountId;
        public String accountName;
        public String website;
        public Integer revenue;
    }*/
}