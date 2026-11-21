public class NumberPatternGenerator {
	
    public List<String> generateNumberPattern(Integer n){
        
        List<String> pattern = new List<String>();
        if(n == null || n < 1){
            return pattern;
        }
        
        
        for(Integer i = 1; i <= n; i++){
        	String str = String.valueOf(i);
            
            str = str.repeat(i);
            pattern.add(str);
        }
        return pattern;
    }
}