public class DailyCaseAutoClose implements Schedulable {
	
    public void execute(SchedulableContext SC){
        List<Case> casesToUpdate = updateCasesToClosed();
        update casesToUpdate;
    }
    
    private List<Case> updateCasesToClosed(){
        List<Case> cases = [SELECT Id, CaseNumber, Status, Priority FROM Case WHERE Status = 'Waiting on Customer' AND Priority = 'Low'];
        
        if(cases != null && !cases.isEmpty()){
            for(Case caseR : cases){
                caseR.Status = 'Closed';
            }
        }
        return cases;
    }
    
}