public with sharing class LeadScorer {
    
    public static void scoreLeads(Lead[] leads){

        Logger.info('Scoring ' + leads.size() + ' leads');

        for(Lead ld : leads) Logger.debug('Scoring lead: ' + ld.Company);
        Logger.info('Lead scoring completed');
        Logger.saveLog();
    }
}