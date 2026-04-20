@isTest
public class TestUtilityTest {
    @isTest static void TestTP(){
        String Priority = TestUtility.getTaskPriority('US');
        System.assertEquals('High',Priority);
    }
     @isTest static void TestTPI(){
        String Priority = TestUtility.getTaskPriority('AU');
        System.assertEquals('Normal',Priority);
    }
     @isTest static void TestTPII(){
        String Priority = TestUtility.getTaskPriority('');
        System.assertEquals(null,Priority);
    }
}