public class AccountTen {
 
    public static void tenAccount(List<Account> accList){
        for(Account acc : accList){
            if(acc.Phone == null){
                System.debug('this account has null value of phone '+acc.Name);
            }
        }
        
        
    }
}