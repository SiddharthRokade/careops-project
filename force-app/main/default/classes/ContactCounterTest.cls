@isTest
private class ContactCounterTest {

    @isTest
    static void testCountContacts() {
        // Step 1: Create a test Account
        Account acc = new Account(Name = 'Test Account');
        insert acc;

        // Step 2: Create 2 Contacts for that Account
        List<Contact> contacts = new List<Contact>{
            new Contact(LastName = 'Test1', AccountId = acc.Id),
            new Contact(LastName = 'Test2', AccountId = acc.Id)
        };
        insert contacts;

        // Step 3: Call the future method
        Test.startTest();
        ContactCounter.countContacts(new List<Id>{acc.Id});
        Test.stopTest();

        // Step 4: Re-query the account to check updated field
        Account updatedAcc = [SELECT Number_of_Contacts__c FROM Account WHERE Id = :acc.Id];
        System.assertEquals(2, updatedAcc.Number_of_Contacts__c);
    }
}