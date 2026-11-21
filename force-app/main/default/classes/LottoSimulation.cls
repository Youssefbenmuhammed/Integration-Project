public class LottoSimulation {
    
    public Integer playLotto(Integer num1, Integer num2, Integer num3){
        
        List<Integer> numbers = new List<Integer>();
        for(Integer i = 1; i <= 1000; i++){
            numbers.add(Integer.valueOf(Math.floor((Math.random() * 10) + 1)));
            numbers.add(Integer.valueOf(Math.floor((Math.random() * 10) + 1)));
            numbers.add(Integer.valueOf(Math.floor((Math.random() * 10) + 1)));
            if(numbers.contains(num1) && numbers.contains(num2) && numbers.contains(num3)){
                return 3;
            } else {
                numbers.clear();
            }
        }
        return 1000;
    } 

}