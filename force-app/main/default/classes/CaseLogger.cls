public with sharing class CaseLogger {

    public static Case createCase(String subject, String description){

        Logger.info('Creating new Case');
        Case newCase = new Case(Subject = subject, Description = description);
        insert newCase;
        
        Case createdCase = [SELECT Id, Description, Subject FROM Case WHERE Id = :newCase.Id];
        Logger.info('Case created successfully', createdCase);
        Logger.saveLog();
        return createdCase;
    }
}