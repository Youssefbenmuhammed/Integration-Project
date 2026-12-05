public with sharing class StripeInvoiceCreationQueueable implements Queueable, Database.AllowsCallouts{
    
    private Set<Id> invoiceIds;
    private static final Integer CHUNK_SIZE = 30;
    
    public StripeInvoiceCreationQueueable(Set<Id> invoiceIds){
        this.invoiceIds = invoiceIds;
    }
    
    public void execute(QueueableContext context) {
        Logger.debug('Depth: ' + AsyncInfo.getCurrentQueueableStackDepth() + ' / Max: ' + AsyncInfo.getMaximumQueueableStackDepth());
        Set<Id> invoicesToProcess = new Set<Id>();
        Set<Id> remainingInvoices = new Set<Id>();
        for(Id invoiceId : invoiceIds){
            if(invoicesToProcess.size() < 30){
                invoicesToProcess.add(invoiceId);
            } else {
                remainingInvoices.add(invoiceId);
            }
        }
        List<Invoice__c> invoices = queryInvoices(invoicesToProcess);
        invokeInvoiceCreation(invoices);
        invokeInvoiceItemCreation(invoices);
        InvokefinalizeInvoices(invoices);
        updateInvoices(invoices);
        if (!remainingInvoices.isEmpty()) {
            System.enqueueJob(new StripeInvoiceCreationQueueable(remainingInvoices));
        }
        Logger.saveLog();
    }
    
    private List<Invoice__c> queryInvoices(Set<Id> invoicesToProcess){
        return [SELECT Id, Contact__c, Contact__r.Stripe_Customer_Id__c, Invoice_Amount__c, Invoice_Item_Created__c FROM Invoice__c WHERE Id IN :invoicesToProcess AND Contact__r.Stripe_Customer_Id__c != null];
    }
    
    private void invokeInvoiceCreation(List<Invoice__c> invoices){
        StripeInvoiceService invoiceCreation = new StripeInvoiceService();
        
        for(Invoice__c inv : invoices){
            try{
                String invoiceId = invoiceCreation.createStripeInvoice(inv.Contact__r.Stripe_Customer_Id__c);
                inv.Stripe_Invoice_Id__c = invoiceId;
                inv.Status__c = 'Sent';
            } catch(StripeServiceException e){
                inv.Status__c = 'Failed';
                inv.Stripe_Sync_Error__c = e.getMessage();
            }
        }
    }
    
    private void invokeInvoiceItemCreation(List<Invoice__c> invoices){
        StripeInvoiceService invoiceItemCreation = new StripeInvoiceService();
        
        for(Invoice__c inv : invoices){
            if(inv.Status__c == 'Sent' && inv.Stripe_Invoice_Id__c != null){
                try{
                    String invoiceItemId = invoiceItemCreation.createStripeInvoiceItem(inv.Contact__r.Stripe_Customer_Id__c, inv.Stripe_Invoice_Id__c, inv.Invoice_Amount__c);
                    inv.Invoice_Item_Created__c = true;
                } catch(StripeServiceException e){
                    inv.Stripe_Sync_Error__c = e.getMessage();
                    Logger.Error('Failed to retrieve/create Stripe invoice item', e);
                }
            }
        }
    }
    
    private void InvokefinalizeInvoices(List<Invoice__c> invoices){
        StripeInvoiceService finalization = new StripeInvoiceService();
        
        for(Invoice__c inv : invoices){
            if(inv.Status__c == 'Sent' && inv.Stripe_Invoice_Id__c != null && inv.Invoice_Item_Created__c == true){
                try{
                    String paymentLinkUrl = finalization.finalizeInvoice(inv.Stripe_Invoice_Id__c);
                    inv.Stripe_Payment_Link__c = paymentLinkUrl;
                } catch(StripeServiceException e){
                    inv.Stripe_Sync_Error__c = e.getMessage();
                    Logger.Error('Failed to retrieve/finalize Stripe Invoice finalization', e);
                }
            }
        }
    }
    
    private void updateInvoices(List<Invoice__c> invoices){
        Database.SaveResult[] results = Database.update(invoices, false);
        for(Integer i = 0; i < results.size(); i++){
            if(!results[i].isSuccess()){
                Logger.Error('Failed to update invoice with Id: ' + invoices[i].Id + ', Error: ' + results[i].getErrors()[0].getMessage());
            }
        }
    }
    
}
