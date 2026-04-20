public class AccUtility {

    Public static void mainprocess(){
        try{
            insertAcct();
        }
        catch(AcctException ae){
            System.debug('Message : '+ae.getMessage());
              System.debug('Cause : '+ae.getCause());
              System.debug('Line Number : '+ae.getLineNumber());
        }
    }
    Public static void insertAcct(){
        try{
             Account a = new Account ();
             insert a ;
        }
        catch(DMLException de){
           throw new AcctException('Account is not inserted' , de );
        }
    }
}