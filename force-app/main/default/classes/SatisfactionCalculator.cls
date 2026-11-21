public class SatisfactionCalculator {
    
    
    public Map<String, Decimal> calculateAverageSatisfaction(List<FeedbackRecord> records){
        
        Map<String, Decimal> averageSatisfactionMap = new Map<String, Decimal>();
        Map<String, Integer> ratingCountMap = new Map<String, Integer>();
        Map<String, Decimal> totalRatingMap = new Map<String, Decimal>();
        
        
        if(records == null || records.isEmpty()){
            return averageSatisfactionMap;
        }
        
        for(FeedbackRecord record: records){
            String product = record.productId;
            Integer rate = record.rating;
            
            if(rate != null && product != null){
                if(ratingCountMap.containsKey(product)){
                    ratingCountMap.put(product, ratingCountMap.get(product) + 1);
                } else {
                    ratingCountMap.put(product, 1);
                }
                if(totalRatingMap.containsKey(product)){
                    totalRatingMap.put(product, totalRatingMap.get(product) + rate);
                } else {
                    totalRatingMap.put(product, rate);
                }
            }
            
        }
        
        for(String product : totalRatingMap.keySet()){
            Decimal averageRating = totalRatingMap.get(product) / ratingCountMap.get(product);
            averageSatisfactionMap.put(product, averageRating);
        }
        return averageSatisfactionMap;
    }
    
}