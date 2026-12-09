public class ContactService {
    
    /** Queues asynchronous creation of Stripe customers for the supplied contacts. */
    public static void enqueueStripeCustomerCreation(Set<Id> contactIds){
        /*got the setting asyncoptions info from claude because testing kept failing :)
        AsyncOptions options = new AsyncOptions();
        options.MaximumQueueableStackDepth = 3;*/
        
        String jobId = System.enqueueJob(new StripeQueueable(contactIds));
        Logger.debug('Job ID: ' + jobId);
        Logger.saveLog();
    }
    
    /*public static void enqueuePaymentLinkGeneration(Set<Id> contactIds){
        AsyncOptions options = new AsyncOptions();
        options.MaximumQueueableStackDepth = 3;
        
        String jobId = System.enqueueJob(new PaymentLinkQueueable(contactIds), options);
        System.debug('Job ID: ' + jobId);
    }

    public static void updatePossibleDupContactDescription(Set<Id> ids){
        
    }
    
   public Contact createContact(String jsonString){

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