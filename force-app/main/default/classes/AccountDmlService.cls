public with sharing class AccountDmlService {
    
    public class AccountDmlServiceException extends Exception {}

    public static List<Account> createAccounts(List<String> accountNames){

        if(accountNames == null || accountNames.isEmpty()){
            throw new AccountDmlServiceException('Account names list cannot be null or empty.');
        }

        List<Account> accountsToInsert = new List<Account>();
        for(String name : accountNames){   
            if(String.isBlank(name)){
                throw new AccountDmlServiceException('Account name cannot be null or empty.');
            }
            accountsToInsert.add(new Account(Name = name));
        }

        insert accountsToInsert;
        return accountsToInsert;
    }

    public static void markAsCustomer(Set<Id> accountIds){
        if(accountIds == null || accountIds.isEmpty()){
            throw new AccountDmlServiceException('Account Ids set cannot be null or empty.');
        }

        List<Account> accountsToUpdate = [SELECT Id, Type FROM Account WHERE Id IN :accountIds];
        if(accountsToUpdate.isEmpty()){
            throw new AccountDmlServiceException('No accounts found for the provided Ids.');
        }
        for(Account acc : accountsToUpdate){
            acc.Type = 'Customer - Direct';
        }

        update accountsToUpdate;
    }
}