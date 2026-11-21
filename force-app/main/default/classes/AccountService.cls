public class AccountService {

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
    }
}