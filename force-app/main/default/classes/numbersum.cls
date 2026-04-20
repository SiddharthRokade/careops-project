public class numbersum {
    public static integer SumofNum(List<integer> numbers){
     integer sum = 0;
        for(integer n : numbers){
            if(n>10){
                sum+=n;
            }
        }
        return sum;
    }
}