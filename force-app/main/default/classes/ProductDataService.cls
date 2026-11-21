public class ProductDataService {

    public String extractName(String jsonResponse){
        
        Map<String, Object> parsedResponse = (Map<String, Object>)JSON.deserializeUntyped(jsonResponse);
        return (String)parsedResponse.get('name');
    }
    
    public Boolean extractInStock(String jsonResponse){
        Map<String, Object> parsedResponse = (Map<String, Object>)JSON.deserializeUntyped(jsonResponse);
        return (Boolean)parsedResponse.get('inStock');
    }
    
    
}