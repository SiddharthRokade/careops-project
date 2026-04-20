public class Freelancer {
   string name ;
   Decimal hourlyRate ;
    
    public Freelancer(string a , Decimal rate ){
        name = a; 
        hourlyRate = rate;
    }
    
    public Decimal calculatePay(Integer hoursWorked){
        Decimal Total = hoursWorked*hourlyRate;
        return Total;
        
    }
}