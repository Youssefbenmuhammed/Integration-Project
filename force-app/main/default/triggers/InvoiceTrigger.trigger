trigger InvoiceTrigger on Invoice__c (after insert) {

    switch on Trigger.operationtype{
        when AFTER_INSERT{
            InvoiceTriggerHandler.handleAfterInsert(Trigger.new, Trigger.newMap);
        }
    }
}