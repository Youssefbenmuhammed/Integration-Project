@RestResource(urlMapping= '/testCallouts')
global with sharing class PostmanWebService {
    
    @HttpPost
    global static void handlePostRequest(){
        
        RestRequest request = RestContext.request;
        String requestBody = request.requestBody.toString();
        Logger.debug('Request body: ' + requestBody);
        Logger.saveLog();
    }

}