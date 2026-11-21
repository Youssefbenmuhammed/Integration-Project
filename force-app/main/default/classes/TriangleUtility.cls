public class TriangleUtility {

    public Double calculateTriangleArea(Double base, Double height){
        if(base > 0 && height > 0){
            Double area = 0.5*base*height;
            return area;
        } else {
            return 0;
        }
    }
}