public class UserParser {

    public String getCity(String jsonString){
        User user = (User)JSON.deserialize(jsonString, User.class);
        return user.address.city;
    }
    
    
    public class User{
    	public String userId;
        public String name;
        public Address address;
    }
    
    public class Address{
        public String city;
        public String country;
    }
}