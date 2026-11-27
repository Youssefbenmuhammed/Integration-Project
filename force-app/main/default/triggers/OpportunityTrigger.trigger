trigger OpportunityTrigger on Opportunity (after update) {
    
    if (Trigger.isAfter && Trigger.isUpdate) {
        OpportunityTriggerHandler.createFollowUpTasks(Trigger.new, Trigger.oldMap);
    }
}