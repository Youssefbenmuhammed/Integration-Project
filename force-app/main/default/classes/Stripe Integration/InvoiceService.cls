public with sharing class InvoiceService {

    /** Queues Stripe invoice creation for newly inserted invoices that lack a Stripe invoice ID. */
    public static void enqueueInvoicesCreation(List<Invoice__c> newInvoices){
        Set<Id> invoiceIds = new Set<Id>();
        for(Invoice__c inv : newInvoices){
            if(inv.Stripe_Invoice_Id__c == null || String.isEmpty(inv.Stripe_Invoice_Id__c)){
                invoiceIds.add(inv.Id);
            }
        }
        AsyncOptions options = new AsyncOptions();
        options.MaximumQueueableStackDepth = 7;
        Id jobId = System.enqueueJob(new StripeInvoiceCreationQueueable(invoiceIds), options);
        System.debug(jobId);
    }
}