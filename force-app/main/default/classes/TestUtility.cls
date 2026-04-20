public class TestUtility {

    public static String getTaskPriority(String Country){
        if(String.isBlank( Country) ||  Country.length() > 2){
            return null ; 
        }
        
        String TaskPriority;
        
        if( Country == 'US' ){
            TaskPriority ='High';
        }
        else {
            TaskPriority 
                = 'Normal';
        }
        return taskPriority;
    }
}