public class Person {
	public String name;
    public Integer age;
    public String favoriteColor;
    
    public String sayName(){
        return 'My name is ' + name;
    }
    
    public String sayAge(){
        return 'I am ' + age + ' years old';
    }
    
    public String sayFavoriteColor(){
        return 'My favorite color is ' + favoriteColor;
    }
    
    public String sayAllInfo(){
        String savedName = sayName();
        String savedAge= sayAge();
        String savedColor = sayFavoriteColor();
        
        String fullStatement = savedName + '\n' + savedAge + '\n' + savedColor;
        System.debug(fullStatement);
        return fullStatement;
    }
}