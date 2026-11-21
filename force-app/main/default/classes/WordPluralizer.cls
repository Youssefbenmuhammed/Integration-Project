public class WordPluralizer {
	
    public Set<String> pluralize(List<String> words){
        
        Map<string, Integer> wordOccurenceMap = new Map<String, Integer>();
        Set<String> pluralWords = new Set<String>();
        
        if(words == null || words.isEmpty()){
            return new Set<String>();
        }
        
        for(String word : words){
            if(word != null){
                if(wordOccurenceMap.containsKey(word)){
                    wordOccurenceMap.put(word, wordOccurenceMap.get(word) +1);
                } else {
                    wordOccurenceMap.put(word, 1);
                }
            }
        }
        
        for(String word : wordOccurenceMap.keySet()){
            if(wordOccurenceMap.get(word) > 1){
                pluralWords.add(word + 's');
            } else {
                pluralWords.add(word);
            }
        }
        return pluralWords;
    }
}