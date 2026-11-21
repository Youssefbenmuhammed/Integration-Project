public class Spacecraft {
	
    public String model;
    public String manufacturer;
    public Integer crewSize;
    public Boolean isLaunched;
    
    
    public Spacecraft(String model, String manufacturer, Integer crewSize) {
        
        this.model = model;
        this.manufacturer = manufacturer;
        this.crewSize = crewSize;
        this.isLaunched = false;
    }
    
    public void toggleLaunchStatus(){
        isLaunched = !isLaunched;
    }
    
    public static String calculateMarsWeight(Decimal earthWeight){
        Decimal marsWeight = earthWeight * 0.38;
        Decimal marsWeightRounded = marsWeight.setScale(4, RoundingMode.HALF_UP);
        Integer marsWeightInt= (Integer)marsWeight;
        String str = 'yourweightonearth:' + earthWeight + '\n' + 'calculation:' +
       marsWeight + '\n' + 'yourweightonmars:' + marsWeightRounded + '\n' + 'yourweightonmars:' + marsWeightInt;
       System.debug(str);
       return  'yourweightonearth:' + earthWeight + '\n' + 'calculation:' +
           marsWeight + '\n' + 'yourweightonmars:' + marsWeightRounded + '\n' + 'yourweightonmars:' + marsWeightInt;}
    
}