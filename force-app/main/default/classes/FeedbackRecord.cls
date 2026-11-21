public class FeedbackRecord {
	
    public String productId;
    public Integer rating;
    
    public FeedbackRecord(String productId, Integer rating){
        
        this.productId = productId;
        if(rating > 0 && rating <= 5){
        	this.rating = rating;    
        }
    }
}