public class student {
    String Sname;
    String School;
    Integer Score;
    public void Displaydetails(){
        if(Score == 0){
            System.debug('Score not available');
        }
        if(Score > 70){
            System.debug('Congratulations 🎉 '+Sname+' You Have '+Score+' from '+School+' You are pass');
        }
        
        else{
             System.debug('Sorry  '+Sname+' You Have Failed because of '+Score+' from '+School);
        }
    }
    
    public student(String a , String b, Integer c){
        Sname = a;
        School = b;
        Score = c;
        
    }
    

}