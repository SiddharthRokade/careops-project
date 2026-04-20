public class AccountManager {
  
    Public static void createAccounts(Integer numToCreate){
           List <Account> acc = new List <Account>();
        for(integer i = 0; i<numtoCreate;i++){
            Account accList = new Account();
            accList.Name = 'Test Corp'+i;
            acc.add(accList);

        }  
        insert acc;
        system.debug('account list is filled with new accounts');
    }
    Public static void rebrandAccounts(){
        List <Account> ACC2 = [SELECT Id  FROM Account  WHERE Name Like 'Test Corp%'];
        For(Account a : ACC2){
           a.Name = 'New Era Corp';
            
        }
        update ACC2;
        System.debug('Update Successfull');
    }
}