public class FibonacciGenerator {
	
    public List<Integer> generateFibonacciSeries(Integer num){
        if(num == null || num < 0){
            return new List<Integer>(0);
        }
        
        List<Integer> fiboList = new List<Integer>();
        for(Integer i = 0; i <= num; i++){
            if(i == 0){
                fiboList.add(0);
            } else if(i == 1){
                fiboList.add(1);
                fiboList.add(1);
            } else if(fiboList[i] + fiboList[i - 1] <= num){
               fiboList.add(fiboList[i] + fiboList[i-1]);
            } else {
                return fiboList;
            }
        }
        return fiboList;
    }
}