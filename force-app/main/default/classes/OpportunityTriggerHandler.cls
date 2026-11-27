public with sharing class OpportunityTriggerHandler {

    // Creates a follow-up Task when an Opportunity moves INTO Closed Won.
    public static void createFollowUpTasks(List<Opportunity> newOpps, Map<Id, Opportunity> oldMap) {
        List<Task> tasks = new List<Task>();

        for (Opportunity opp : newOpps) {
            Opportunity oldOpp = oldMap.get(opp.Id);
            if (opp.StageName == 'Closed Won' && oldOpp.StageName != 'Closed Won') {
                tasks.add(new Task(
                    Subject = 'Send thank-you note',
                    WhatId = opp.Id,
                    OwnerId = opp.OwnerId,
                    ActivityDate = Date.today().addDays(3)
                ));
            }
        }

        if (!tasks.isEmpty()) {
            insert tasks;
        }
    }
}