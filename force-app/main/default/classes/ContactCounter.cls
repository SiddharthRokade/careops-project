public with sharing class ContactCounter {
    @future
    public static void countContacts(List<Id> accountIds) {
       for (Id accId : accountIds) {
         Integer contactCount = [SELECT COUNT() From Contact WHERE AccountId = :accId];
         
         Account acc = [SELECT Id , Number_of_Contacts__c FROM Account WHERE Id = :accId];
            acc.Number_of_Contacts__c = contactCount;
            update acc;
       }
    }
}