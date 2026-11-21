public class ModifyStrings {

    public String exceptFirstTwo(String str){
        
        String newString = str.substring(2).deleteWhitespace();
        return newString;
    }

}