public with sharing class DiscountClaude {

    public class DiscountException extends Exception {}

    public static Decimal calculateDiscount(Decimal orderTotal, String customerTier) {
        if (orderTotal == null || orderTotal < 0) {
            throw new DiscountException('Order total must be zero or greater.');
        }

        Decimal rate = 0;
        if (customerTier == 'Gold') {
            rate = 0.15;
        } else if (customerTier == 'Silver') {
            rate = 0.10;
        } else if (customerTier == 'Bronze') {
            rate = 0.05;
        }

        if (orderTotal >= 1000) {
            rate += 0.05;
        }

        return (orderTotal * rate).setScale(2);
    }
}