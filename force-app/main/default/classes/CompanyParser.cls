public class CompanyParser {

    public Company parseCompany(String jsonString){
        
        Company company = (Company)JSON.deserialize(jsonString, Company.class);
        return company;
    }
    
    
    
    
    
    
    public class Company{
        public String companyId;
        public String companyName;
        public Location headquarters;
    }
    
    public class Location{
        
        public String city;
        public String state;
    }
}