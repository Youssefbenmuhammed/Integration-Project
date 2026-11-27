public with sharing class ContactValidator {

    public static Boolean validateEmail(Contact con){

        if(con.Email == null || String.isEmpty(con.Email)){
            Logger.error('Contact email is missing', con);
            Logger.saveLog();
            return false;
        }
        Logger.info('Contact email is valid', con);
        Logger.saveLog();
        return true;

    }
}