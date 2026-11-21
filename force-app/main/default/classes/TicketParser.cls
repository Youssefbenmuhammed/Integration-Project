public class TicketParser {

    
    public String getCustomerName(String jsonString){
        
        Ticket parser = (Ticket)JSON.deserialize(jsonString, Ticket.class);
        return parser?.customer?.name;
    }
    
    public String getAssigneeName(String jsonString){
        Ticket parser = (Ticket)JSON.deserialize(jsonString, Ticket.class);
        return parser?.assignee?.name;
    }
    
    public class Ticket{
        public String ticketId;
        public String subject;
        public Customer customer;
        public Agent assignee;
    }
    
    public class Customer{
        public String customerId;
        public String name;
    }
    
    public class Agent{
        public String agentId;
        public String name;
    }
}