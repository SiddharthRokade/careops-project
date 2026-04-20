@isTest
public class FareheinideToCelsiousTest {
    @isTest Static void TestWarm(){
        Decimal Priority = FareheinideToCelsious.fTOc(70);
        System.assertEquals(21.11,Priority);
    }
 
    @isTest Static Void TestFrozen(){
        Decimal Priority =  FareheinideToCelsious.fTOc(10);
        System.assertEquals(-12.22,Priority );
    }
       @isTest Static void TestCold(){
        Decimal Priority =  FareheinideToCelsious.fTOc(20);
        System.assertEquals(-6.66, Priority);
    }
}