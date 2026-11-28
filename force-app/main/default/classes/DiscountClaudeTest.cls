@isTest
private with sharing class DiscountClaudeTest {
    
    @isTest
    static void testCalculateDiscountGoldTierWithBonus(){
        
        Decimal expectedDiscount = 400.00;
        
        Test.startTest();
        Decimal discountAmount = DiscountClaude.calculateDiscount(2000, 'Gold');
        Test.stopTest();
        
        Assert.areEqual(expectedDiscount, discountAmount, 'Discount Amount should be 400');
    }
    
    @isTest
    static void testCalculateDiscountSilverTierWithBonus(){
        
        Decimal expectedDiscount = 150.00;
        
        Test.startTest();
        Decimal discountAmount = DiscountClaude.calculateDiscount(1000, 'Silver');
        Test.stopTest();
        
        Assert.areEqual(expectedDiscount, discountAmount, 'Discount Amount should be 150');
    }
    
    @isTest
    static void testCalculateDiscountBronzeTierWithoutBonus(){
        
        Decimal expectedDiscount = 45.00;
        
        Test.startTest();
        Decimal discountAmount = DiscountClaude.calculateDiscount(900, 'Bronze');
        Test.stopTest();
        
        Assert.areEqual(expectedDiscount, discountAmount, 'Discount Amount should be 45');
    }
    
    @isTest
    static void testCalculateDiscountNullAmount(){
        
        Test.startTest();
        try{
            Decimal discountAmount = DiscountClaude.calculateDiscount(null, 'Bronze');
            Assert.fail('Expected to throw an exception');
        } catch (DiscountClaude.DiscountException e){

            Assert.isTrue(e.getMessage().contains('Order total must be zero or greater'), 'Exception should be thrown');
        }
        Test.stopTest();
    }

    @isTest
    static void testCalculateDiscountNegativeAmount(){
        
        Test.startTest();
        try{
            Decimal discountAmount = DiscountClaude.calculateDiscount(-1000, 'Bronze');
            Assert.fail('Expected to throw an exception');
        } catch (DiscountClaude.DiscountException e){

            Assert.isTrue(e.getMessage().contains('Order total must be zero or greater'), 'Exception should be thrown');
        }
        Test.stopTest();
    }

    @isTest
    static void testCalculateDiscountZeroAmount(){
        
        Decimal expectedDiscount = 0;
        
        Test.startTest();
        Decimal discountAmount = DiscountClaude.calculateDiscount(0, 'Silver');
        Test.stopTest();
        
        Assert.areEqual(expectedDiscount, discountAmount, 'Discount Amount should be 0');
    }

    @isTest
    static void testCalculateDiscountNullTier(){
        
        Decimal expectedDiscount = 50;
        
        Test.startTest();
        Decimal discountAmount = DiscountClaude.calculateDiscount(1000, null);
        Test.stopTest();
        
        Assert.areEqual(expectedDiscount, discountAmount, 'Discount Amount should be 50');
    }

    
}