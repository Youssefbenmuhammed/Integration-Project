public with sharing class InvoiceTriggerHandler {

    public static void handleAfterInsert(List<Invoice__c> newRecords, Map<Id, Invoice__c> newRecordsMap){
        InvoiceService.enqueueInvoicesCreation(newRecords);
    }
}