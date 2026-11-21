public class CustomerSyncService {

    public HttpRequest createSyncRequest(String externalId, String firstName, String lastName, String email, String companyName, String industry){
        
        SyncRequest request = new SyncRequest();
        request.externalId = externalId;
        ContactInfo conInfo = new ContactInfo();
        conInfo.firstName =firstName;
        conInfo.lastName = lastName;
        conInfo.email = email;
        
        CompanyInfo comp = new CompanyInfo();
        comp.companyName = companyName;
        comp.industry = industry;
        request.contact = conInfo;
        request.company = comp;
        
        String jsonString = JSON.serialize(request);
        HttpRequest req = new HttpRequest();
        req.setMethod('POST');
        req.setBody(jsonString);
        return req;
    }

    public Boolean isSyncSuccessful(String response){
        
        SyncResponse res= (SyncResponse)JSON.deserialize(response, SyncResponse.class);
        return res.status == 'completed';
    }    
    public class SyncRequest{
        
        public String externalId;
        public ContactInfo contact;
        public CompanyInfo company;
    }
    
    public class ContactInfo{
        
        public String firstName;
        public String lastName;
        public String email;
    }
    
    public class CompanyInfo{
        
        public String companyName;
        public String industry;
    }
    
    public class SyncResponse {
    public String syncId;
    public String status;
    public String syncedAt;
}
}