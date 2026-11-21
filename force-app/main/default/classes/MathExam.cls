public class MathExam {
	
    public Decimal calculateAverage(List<Integer> grades){
        
        if(grades == null || grades.isEmpty()){
            return 0;
        }
        
        Decimal sum = 0;
        for(Integer grade: grades){
            sum += grade;
        }
        return sum / grades.size();
    }
}