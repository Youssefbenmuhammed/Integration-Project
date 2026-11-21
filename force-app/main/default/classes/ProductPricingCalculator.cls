public class ProductPricingCalculator {

    public Decimal calculateProductPrice(Decimal productCost, String category){
        Decimal profitMargin;
        if(category == 'outdoor' && productCost > 100){
            profitMargin = 0.2;
        } else if (category == 'outdoor' && productCost <= 100){
            profitMargin = 0.15;
        } else {
            profitMargin = 0.10;
        }
        Decimal sellingPrice = productCost / (1 - profitMargin);
        return sellingPrice;
    }
}