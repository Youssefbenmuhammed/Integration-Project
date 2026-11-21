public class AccountBuilder {

    public Account buildAccount(String jsonString){
        
        Map<String, Object> parser = (Map<String, Object>)JSON.deserializeUntyped(jsonString);
        
        Account acc = new Account();
        acc.Name = (String)parser.get('companyName');
        acc.Website = (String)parser.get('website');
        acc.AnnualRevenue = (Decimal)parser.get('revenue');
        acc.NumberOfEmployees = (Integer)parser.get('employees');
        return acc;
    }
}