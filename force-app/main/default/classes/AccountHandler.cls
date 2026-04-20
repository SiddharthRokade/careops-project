public class AccountHandler {
    public static Account insertNewAccount(string accountName){
        try{
            Account acct =new Account(Name = accountName);
            insert acct;
            return acct;
        } catch(DmlException e){
            system.debug('DML Exception:'+e.getMessage());
            return null;
        }
        
    }
}