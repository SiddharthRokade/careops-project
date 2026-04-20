public class BankAccount {
 public static Decimal interestRate =0.05;
    public Decimal balance;
    
    public BankAccount(Decimal initialDeposit){
        balance = initialDeposit;
    }
    public void applyInterest(){
        Decimal Interest = balance*interestRate;
        System.debug('Balance updated. New Balance: ' + (balance+Interest));
    }
    
    public static void changeRate(Decimal newRate){
        interestRate = newRate;
        System.debug('GLOBAL RATE CHANGED to '+ interestRate);
    }
    
    
}