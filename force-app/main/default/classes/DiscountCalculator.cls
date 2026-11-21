public class DiscountCalculator {

    public Decimal calculateDiscount(Decimal totalAmount){
        Decimal amountAfterDiscount;
        if(totalAmount > 1000){
            return amountAfterDiscount = totalAmount * (1 - 0.10);
        } else {
            return amountAfterDiscount = totalAmount * (1 - 0.05);
        }
    }
}