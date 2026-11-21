public class WeatherAnalyzer {

    public String analyzeTemperature(Decimal temperature){
        if(temperature >= 15 && temperature <= 30){
            return 'Mild';
        } else if (temperature > 30){
            return 'Hot';
        } else {
            return 'Cold';
        }
    }
}