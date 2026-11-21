public class QuarterlyHealthCheck implements Schedulable{

    public void execute(SchedulableContext SC){
        System.debug('QuarterlyHealthCheck');
    }
}