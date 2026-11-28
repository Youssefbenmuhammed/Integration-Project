public class SalesforceIntegration {

    public String retrieveAccounts(){
        HttpRequest request= new HttpRequest();
        request.setEndpoint('callout:FirstNamedCredential/services/data/v62.0/query?q=SELECT+Id,Name+FROM+Account+LIMIT+5');
        request.setMethod('GET');
        
        Http http = new Http();
        HttpResponse response = http.send(request);
        return response.getBody();
    }
}