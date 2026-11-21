public class ContactService {
    
    
    public static void enqueuePaymentLinkGeneration(Set<Id> contactIds){

        String jobId = System.enqueueJob(new PaymentLinkQueueable(contactIds));
        System.debug('Job ID: ' + jobId);
    }
    
    /*public Contact createContact(String jsonString){
        
        ContactInfo parser = (ContactInfo)JSON.deserialize(jsonString, ContactInfo.class);
        return new Contact(LastName = parser.fullName, Email = parser.email, MailingCity = parser.address.city);
    }

    public class ContactInfo{
        public String contactId;
        public String fullName;
       	public String email;
        public Address address;
    }
    
    public class Address{
        public String city;
        public String state;
    }*/
}