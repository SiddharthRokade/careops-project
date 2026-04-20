@isTest
public class InterestCalculatorTest {
    @isTest static void SimpleI(){
        Integer S = InterestCalculator.simpleInterest(1000);
        System.assertEquals(70,S);
    }
    @isTest static void SimpleII(){
        Integer S = InterestCalculator.simpleInterest(2000);
        System.assertEquals(140,S);
    }
}