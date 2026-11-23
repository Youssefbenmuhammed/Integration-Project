public class PokemonParser {
    
    private static final String BASE_URL = 'https://pokeapi.co/api/v2';
    
    public String getName(String jsonBody) {
        // Write your code here
        Map<String, Object> responseMap = (Map<String, Object>)JSON.deserializeUntyped(jsonBody);
        return (String)responseMap.get('name');
        
    }
    
    public Integer getWeight(String jsonBody) {
        // Write your code here
        Map<String, Object> responseMap = (Map<String, Object>)JSON.deserializeUntyped(jsonBody);
        return (Integer)responseMap.get('weight');
        
    }
    
    public Integer getHeight(String jsonBody) {
        // Write your code here
        Map<String, Object> responseMap = (Map<String, Object>)JSON.deserializeUntyped(jsonBody);
        return (Integer)responseMap.get('height');
        
    }
    
    public String getTypeName(String jsonBody) {
        // Write your code here
        
        Map<String, Object> responseMap = (Map<String, Object>)JSON.deserializeUntyped(jsonBody);
        
        List<Object> types = (List<Object>)responseMap.get('types');
        Map<String, Object> typeInfo = (Map<String, Object>)types.get(0);
        Map<String, Object> type = (Map<String, Object>)typeInfo.get('type');
        String typeName = (String)type.get('name');
        
        return typeName;
    }
    
}