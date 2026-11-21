public class SentenceSearcher {
	
    public String sentenceSearcher(String text, String word){
        
        String result = '';
        if(text == null || word == null){
            return result;
        }
        System.debug(text);
        List<String> words = text.normalizeSpace().split('\\. ');
        System.debug(words);
        for(String str : words){
            System.debug(str);
            System.debug(word);
            if(str != null && str.toLowerCase().contains(word.toLowerCase())){
                if(str.contains('.')){
					result = str;
                    return result;
                } else {
                	result = str;
                	return result + '.';    
                }
            }
        }
        System.debug(result);
        return result;
    }
}