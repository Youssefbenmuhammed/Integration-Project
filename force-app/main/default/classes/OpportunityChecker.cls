public with sharing class OpportunityChecker {
    
    public static void checkOpportunity(Opportunity opp){

        Logger.info('Checking opportunity: ' + opp.Name);
        if(opp.Amount == null){
            Logger.warn('Opportunity missing Amount');
            Logger.saveLog();
        } else if (opp.CloseDate == null){
            Logger.warn('Opportunity missing Amount');
            Logger.saveLog();
        } else {
            Logger.info('Opportunity data is complete');
            Logger.saveLog();
        }
    }
}