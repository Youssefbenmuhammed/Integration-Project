public class FamilyBudget {
	
    List<Decimal> expenses = new List<Decimal>();
    
    public void addExpense(Decimal expense){
        
        if(expense != null && expense > 0){
            expenses.add(expense);
        }
    }
    
    public Decimal totalExpenses(){
        
        Decimal sum = 0;
        for(Decimal exp : expenses){
            sum += exp;
        }
        return sum;
    }
    
    public Boolean withinBudget(Decimal budget){
        
        if(budget != null && budget > 0){
            if(budget > totalExpenses()){
                return true;
            }
        }
        return false;
        
    }
    
}