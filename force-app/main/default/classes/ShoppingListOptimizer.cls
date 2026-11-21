public class ShoppingListOptimizer {
    
    
    
    public List<String> optimizeShoppingList(Map<String, Integer> products){
        
        List<String> sortedProducts = new List<String>();
        
        if(products == null || products.isEmpty()){
            return sortedProducts;
        }
        
        List<Item> items = new List<Item>();
        for(String product : products.keySet()){
        	
            if(product != null && !String.isEmpty(product)){
             	items.add(new Item(product, products.get(product)));   
            }
        }
        
        items.sort();
        
        for(Item prod : items){
            sortedProducts.add(prod.name + ' (' + prod.quantity + ')');
        }
        return sortedProducts;
        
    }

}