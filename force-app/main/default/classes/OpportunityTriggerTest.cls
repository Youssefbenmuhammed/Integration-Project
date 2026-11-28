@isTest
private with sharing class OpportunityTriggerTest {

    @isTest
    static void testOpportunityTrigger_Positive(){

        TestDataFactory.createOpportunities(100);

        List<Opportunity> oppList = [SELECT Id, StageName, CloseDate FROM Opportunity];
        Set<Id> oppIds = new Set<Id>();
        for(Opportunity opp : oppList){
            opp.StageName = 'Closed Won';
            oppIds.add(opp.Id);
        }

        Test.startTest();
        update oppList;
        Test.stopTest();
        List<Task> tasks = [SELECT Id, WhatId FROM Task WHERE WhatId IN :oppIds];
        List<Opportunity> updatedOpportunities = [SELECT Id, StageName FROM Opportunity WHERE StageName = 'Closed Won'];

        Assert.areEqual(100, updatedOpportunities.size(), 'One Hundered Opportunity should\'ve been updated');
        Assert.areEqual(100, tasks.size(), 'Created tasks count should be equal to updated Opportunities');
    }

    @isTest
    static void testOpportunityTrigger_AlreadyClosedWon(){

        TestDataFactory.createOpportunities(100);
        List<Opportunity> closedWonOpps = TestDataFactory.createOpportunitiesAsClosedWon(50);

        List<Opportunity> oppList = [SELECT Id, StageName, CloseDate FROM Opportunity];
        Set<Id> currentClosedWonOppIds = new Map<Id, Opportunity>([SELECT Id FROM Opportunity WHERE Id IN :closedWonOpps]).keySet();
        Set<Id> oppIds = new Set<Id>();

        for(Opportunity opp : oppList){
            opp.StageName = 'Closed Won';
            oppIds.add(opp.Id);
        }

        Test.startTest();
        update oppList;
        Test.stopTest();

        Set<Id> whatIdSet = new Set<Id>();
        List<Task> tasks = [SELECT Id, WhatId FROM Task WHERE WhatId IN :oppIds];

        List<Task> emptyTaskList = [SELECT Id, WhatId FROM Task WHERE WhatId IN :currentClosedWonOppIds];

        Assert.areEqual(100, tasks.size(), 'Created tasks count should be equal to updated Opportunities');
        Assert.isTrue(emptyTaskList.isEmpty(), 'No task should be created for the related Opportunities');
        Assert.areEqual(50, currentClosedWonOppIds.size(), 'Closed won opportunities should be 50');
    }

    @isTest
    static void testOpportunityTrigger_UpdateToClosedLost(){

        TestDataFactory.createOpportunities(100);

        List<Opportunity> oppList = [SELECT Id, StageName, CloseDate FROM Opportunity];
        Set<Id> oppIds = new Set<Id>();

        Integer count = 0;
        for(Opportunity opp : oppList){
            if(count < 60){
                opp.StageName = 'Closed Won';
            } else {
                opp.StageName = 'Closed Lost';
            }
            oppIds.add(opp.Id);
            count++;
        }

        Test.startTest();
        update oppList;
        Test.stopTest();

        List<Task> tasks = [SELECT Id, WhatId FROM Task WHERE WhatId IN :oppIds];

        Set<Id> closedLostOpps = new Map<Id, Opportunity>([SELECT Id FROM Opportunity WHERE StageName = 'Closed Lost']).keySet();
        List<Task> emptyTaskList = [SELECT Id, WhatId FROM Task WHERE WhatId IN :closedLostOpps];

        Assert.areEqual(60, tasks.size(), 'Created tasks count should be equal to updated Opportunities');
        Assert.isTrue(emptyTaskList.isEmpty(), 'No task should be created for the related Opportunities');
        Assert.areEqual(40, closedLostOpps.size(), 'Closed lost opportunities should be 40');
    }

}