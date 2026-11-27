public with sharing class BulkAccountProcessor {

    public static void updateAccountRatings(Account[] accounts){

        Logger.info('Processing ' + accounts.size() + ' accounts');

        for(Account acc : accounts){
            acc.Rating = 'Hot';
        }

        try{
            update accounts;
            Logger.info('Successfully updated accounts');
            Logger.saveLog();
        } catch(Exception e){
            Logger.warn('Bulk update failed', e);
            Logger.saveLog();
        }
    }
}