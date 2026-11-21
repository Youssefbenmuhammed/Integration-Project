public class PascalsTriangleGenerator {
    
    public List<List<Integer>> generatePascalsTriangle(Integer num){
        
        List<List<Integer>> triangle = new List<List<Integer>>();
        
        if(num == 0 || num < 1){
            return triangle;
        }
        
        for(Integer i = 0; i < num; i++){
            
            List<Integer> row = new List<Integer>();
            
            for(Integer j = 0; j <= i; j++){
                if(j == 0 || j == i){
                    row.add(1);
                } else {
                    Integer value = triangle[i - 1][j - 1] + triangle[i-1][j];
                    row.add(value);
                }
            }
            triangle.add(row);
        }
        return triangle;
    }

}