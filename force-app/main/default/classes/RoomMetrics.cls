public class RoomMetrics {

    public Decimal calculateArea(Decimal width, Decimal height){
        
        Decimal recArea = width * height;
        return recArea;
    }
    
    public Decimal calculatePerimeter(Decimal width, Decimal height){
        
        Decimal recPerimeter = (width + height) * 2;
        return recPerimeter;
    }
    
    public String compareAreas(Decimal area1, Decimal area2){
        if(area1 > area2){
            return 'Area 1 is larger';
        } else if(area1 < area2){
            return 'Area 2 is larger';
        } else {
            return 'Areas are equal';
        }
    }
}