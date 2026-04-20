public class FareheinideToCelsious {
    public static Decimal fTOc (Decimal fh){
        Decimal cs = (fh-32)*5/9;
        System.debug('Conversion is equel to '+cs.SetScale(2));
        return cs.SetScale(2);
        
    }
    
}