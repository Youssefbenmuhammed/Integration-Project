@isTest
private with sharing class DiscountServiceTest {

    @isTest
    static void testApplyDiscount_Positive() {
        Decimal expectedAmountToBePaid = 3750; // 5000 - (5000 * 25 / 100)
        Decimal amountToBePaid = DiscountService.applyDiscount(5000, 25);

        Assert.areEqual(expectedAmountToBePaid, amountToBePaid, 'The discounted amount should be 3750.');
        Assert.isNotNull(amountToBePaid, 'The discounted amount should not be null.');
    }
    
    @isTest
    static void testApplyDiscount_NullDiscount(){

        Decimal expectedResult1 = 5000; //5000 - 0% = 5000
        Decimal expectedResult2 = 0; //0 - 20% = 0
        Decimal expectedResult3 = 0; //0 - 0% = 0
        Decimal result1 = DiscountService.applyDiscount(5000, null);
        Decimal result2 = DiscountService.applyDiscount(null, 20);
        Decimal result3 = DiscountService.applyDiscount(null, null);

        Assert.areEqual(expectedResult1, result1, 'The amount should be 5000.');
        Assert.areEqual(expectedResult2, result2, 'The result should be 0.');
        Assert.areEqual(expectedResult3, result3, 'The result should be 0.');

    }

    @isTest
    static void testApplyDiscount_NegativeDiscount(){

        try {
            DiscountService.applyDiscount(5000, -10);
            Assert.fail('Expected DiscountException was not thrown.');
        } catch (DiscountService.DiscountException e) {
            System.assertEquals('Discount percentage must be between 0 and 100.', e.getMessage(), 'Unexpected exception message.');
        }
    }
}