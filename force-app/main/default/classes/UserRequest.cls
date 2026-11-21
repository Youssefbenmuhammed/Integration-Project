public class UserRequest {
    
    public String userId;
    public String name;
    public String email;
    public Address address;

    public String toJSon(String userId, String name, String email, String country, String city){
        UserRequest user = new UserRequest();
        user.userId = userId;
        user.name = name;
        user.email = email;
        Address userAddress = new Address();
        userAddress.city = city;
        userAddress.country = country;
        user.address = userAddress;
        return JSON.serialize(user);
    }
    

    public class Address{
        public String country;
        public String city;
    }
}