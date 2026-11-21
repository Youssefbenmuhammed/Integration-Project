public class PokemonService {

    public static final String BASE_URL = 'https://pokeapi.co/api/v2';
    
    public Map<String, Object> getPokemon(String pokemonName){
        
        HttpRequest request = new HttpRequest();
        request.setEndpoint(BASE_URL + '/pokemon/' + pokemonName);
        request.setMethod('GET');
        request.setHeader('Content-Type', 'application/json');
        
        Http http = new Http();
        HttpResponse response = http.send(request);
        
        Map<String, Object> responseMap = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
        return responseMap;
    }
    
    public Integer getPokemonWeight(String pokemonName){
        
        HttpRequest request = new HttpRequest();
        request.setEndpoint(BASE_URL + '/pokemon/' + pokemonName);
        request.setMethod('GET');
        request.setHeader('Content-Type', 'application/json');
        
        Http http = new Http();
        HttpResponse response = http.send(request);
        
        Map<String, Object> responseMap = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
        Integer weight = (Integer)responseMap.get('weight');
        return weight;
    }
    
    public Integer getPokemonHeight(String pokemonName){
        
        HttpRequest request = new HttpRequest();
        request.setEndpoint(BASE_URL + '/pokemon/' + pokemonName);
        request.setMethod('GET');
        request.setHeader('Content-Type', 'application/json');
        
        Http http = new Http();
        HttpResponse response = http.send(request);
        
        Map<String, Object> responseMap = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
        Integer height = (Integer)responseMap.get('height');
        return height;
    }
    

    public String getPokemonType(String pokemonName){
        
        HttpRequest request = new HttpRequest();
        request.setEndpoint(BASE_URL + '/pokemon/' + pokemonName);
        request.setMethod('GET');
        request.setHeader('Content-Type', 'application/json');
        
        Http http = new Http();
        HttpResponse response = http.send(request);
        
        Map<String, Object> responseMap = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
        List<Object> types = (List<Object>)responseMap.get('types');
        Map<String, Object> typeInfo = (Map<String, Object>)types.get(0);
        Map<String, Object> type = (Map<String, Object>)typeInfo.get('type');
        
        String typeName =(String)type.get('name');
        return typeName;
    }
    

    
}