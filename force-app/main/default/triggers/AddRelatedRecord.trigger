trigger AddRelatedRecord on Account (after insert, after update) {
    List<Opportunity> oppList = new List<Opportunity>();

    // Query existing opportunities in bulk
    Map<Id, Account> acctMap = new Map<Id, Account>(
        [SELECT Id, (SELECT Id FROM Opportunities)
         FROM Account
         WHERE Id IN :Trigger.newMap.keySet()]
    );

    for (Account a : Trigger.new) {
        // If no opportunities exist, create one
        if (acctMap.get(a.Id).Opportunities.isEmpty()) {
            oppList.add(new Opportunity(
                Name                = a.Name + ' Opportunity',
                StageName           = 'Prospecting',
                CloseDate           = System.today().addMonths(1),
                AccountId           = a.Id,
                Discount_Percent__c = 0  // 📌 REQUIRED field default
            ));
        }
    }

    if (!oppList.isEmpty()) {
        insert oppList;
    }
}