public class PokemonFetcher {

    private static final String BASE_URL = 'https://pokeapi.co/api/v2';
    
    
    public String fetchPokemon(String pokemonName){
        
        HttpRequest request = new HttpRequest();
        request.setEndpoint(BASE_URL + '/pokemon/' + pokemonName);
        request.setMethod('GET');
        request.setHeader('Content-Type', 'application/json');
        
        Http http = new Http();
        HttpResponse response = http.send(request);
        
        return response.getBody();
    }
}