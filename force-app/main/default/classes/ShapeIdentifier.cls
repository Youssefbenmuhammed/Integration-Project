public class ShapeIdentifier {
	
    public String identifyShape(Decimal width, Decimal height){
    	
        String shapeType = '';
        if(width == height){
            shapeType = 'Square';
        } else {
            shapeType = 'Rectangle';
        }
         return 'The shape with width ' + width + ' and ' + 'height ' + height + ' is a ' + shapeType + '.';
    }
}