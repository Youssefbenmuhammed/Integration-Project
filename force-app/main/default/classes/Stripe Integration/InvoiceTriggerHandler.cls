public with sharing class InvoiceTriggerHandler {

    /** Delegates newly inserted invoices to the asynchronous Stripe invoice workflow. */
    public static void handleAfterInsert(List<Invoice__c> newRecords, Map<Id, Invoice__c> newRecordsMap){
        InvoiceService.enqueueInvoicesCreation(newRecords);
    }
}