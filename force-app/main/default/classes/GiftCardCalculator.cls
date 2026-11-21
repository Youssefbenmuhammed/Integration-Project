public class GiftCardCalculator {

    public Integer calculateGiftCard(Decimal purchaseAmount, String customerType){
        Integer giftCard;
        
        if(customerType == 'Prime' && purchaseAmount > 500){
            return giftCard = 100;
        } else if(customerType == 'Prime' && purchaseAmount < 500){
            return giftCard = 50;
        } else if (customerType == 'Regular' && purchaseAmount > 300){
            return giftCard = 50;
        } else {
            return giftCard = 20;
        }
    }
}