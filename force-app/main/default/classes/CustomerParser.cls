public class CustomerParser {
	
    public Customer parseCustomer(String jsonString){
    	Customer customer = (Customer)JSON.deserialize(jsonString, Customer.class);
        
        return customer;
    }
    
    public class Customer{
        public String id;
        public String name;
        public String email;
    }
}