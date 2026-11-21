public class DateUtility {

    public Boolean isMoreThan90DaysFromGivenDate(Date dt){
        
        if(Date.today().daysBetween(dt) > 90 || Date.today().daysBetween(dt) < -90){
            return true;
        }
        return false;
    }
}