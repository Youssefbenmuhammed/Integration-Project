public class WordCounter {
	
    public Integer countWordsMethod(String str){
        if(str == null || String.isBlank(str) || str == ' '){
            return 0;
        }
        return str.normalizeSpace().split(' ').size();
    }
}