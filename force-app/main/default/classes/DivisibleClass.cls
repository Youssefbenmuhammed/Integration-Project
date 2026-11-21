public class DivisibleClass {

    public Boolean isDivisibleBy2And7(Integer num){
        return Math.mod(num, 2) == 0 && Math.mod(num, 7) == 0;
    }
}