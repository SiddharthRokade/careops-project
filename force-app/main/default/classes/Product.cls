public class Product {
   public static integer slicePrice = 20;
    integer sliceOrdered;
    
    public Product(integer quantity){
        sliceOrdered = quantity;
          
    }
    public void getBill(){
      integer   Price = sliceOrdered*slicePrice;
        System.debug('Price is = '+Price);
    }
    public static void changePrice(integer newPrice){
        slicePrice = newPrice;
    }
}