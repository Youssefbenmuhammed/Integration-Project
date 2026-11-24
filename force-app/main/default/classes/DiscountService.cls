public with sharing class DiscountService {
    public class DiscountException extends Exception {}

    public static Decimal applyDiscount(Decimal amount, Decimal percentage) {
        
        Decimal amt = (amount == null) ? 0 : amount;
        Decimal pct = (percentage == null) ? 0 : percentage;

        if(pct < 0 || pct > 100) {
            throw new DiscountException('Discount percentage must be between 0 and 100.');
        }

        Decimal discount = (amt * pct) / 100;
        return amt - discount;
    }
}