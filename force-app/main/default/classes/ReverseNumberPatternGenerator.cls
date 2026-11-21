public class ReverseNumberPatternGenerator {
	
    public List<String> generateReverseNumberPattern(Integer n){
        
        List<String> pattern = new List<String>();
        if(n == null || n < 1){
            return pattern;
        }
        
        
        for(Integer i = n; i > 0; i--){
        	String str = String.valueOf(i);
            
            str = str.repeat(i);
            pattern.add(str);
        }
        return pattern;
    }
}