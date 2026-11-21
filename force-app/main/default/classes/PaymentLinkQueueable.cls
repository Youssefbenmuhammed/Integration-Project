public with sharing class PaymentLinkQueueable implements Queueable, Database.AllowsCallouts {

private List<Id> contactIds;
private static final Integer CHUNK_SIZE = 100;

public PaymentLinkQueueable(Set<Id> contactIds) {
    this.contactIds = new List<Id>(contactIds);
}

public void execute(QueueableContext context) {
    processContactsInChunks();
}

public void processContactsInChunks(){

    Set<Id> chunk = new Set<Id>();
    Set<Id> remainingContactIds = new Set<Id>();

    for(Integer i = 0; i < contactIds.size() ; i++){
        if(i < CHUNK_SIZE){
            chunk.add(contactIds[i]);
        } else {
            remainingContactIds.add(contactIds[i]);
        }
    }
    contactIds = new List<Id>(chunk);
    generateLinkAndUpdateContacts();
    if(!remainingContactIds.isEmpty()){
        System.enqueueJob(new PaymentLinkQueueable(remainingContactIds));
    }
    
}


public void generateLinkAndUpdateContacts() {
    List<Contact> contactsToUpdate = [SELECT Id, Description FROM Contact WHERE Id IN :contactIds];

    for (Contact contact : contactsToUpdate) {
        PaymentLinkCallout linkCallout = new PaymentLinkCallout();
        String paymentLink = linkCallout.generateLink(contact);
        contact.Description = 'Payment Link: ' + paymentLink;
    }

    update contactsToUpdate;
}
}
