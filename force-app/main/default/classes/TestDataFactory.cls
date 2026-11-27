public with sharing class TestDataFactory {

    public static void createOpportunities(Integer count){

        List<Opportunity> oppList = new List<Opportunity>();

        for(Integer i = 1; i <= count; i++){
            oppList.add(New Opportunity(Name = 'Test Opportunity ' + i, CloseDate = Date.today().addDays(10), StageName = 'Qualification'));
        }
        insert oppList;
    }

    public static List<Opportunity> createOpportunitiesAsClosedWon(Integer count){

        List<Opportunity> oppList = new List<Opportunity>();

        for(Integer i = 1; i <= count; i++){
            oppList.add(New Opportunity(Name = 'Test Won Opportunity ' + i, CloseDate = Date.today().addDays(10), StageName = 'Closed Won'));
        }
        insert oppList;
        return oppList;
    }
}