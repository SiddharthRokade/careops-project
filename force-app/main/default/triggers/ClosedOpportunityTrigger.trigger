trigger ClosedOpportunityTrigger on Opportunity (after insert, after update) {
    List<Task> tasksToInsert = new List<Task>();

    for (Opportunity opp : Trigger.new) {
        // Only if Stage has changed to Closed Won
        Opportunity oldOpp = Trigger.isInsert ? null : Trigger.oldMap.get(opp.Id);
        Boolean isNowClosedWon = opp.StageName == 'Closed Won';
        Boolean wasNotClosedWon = Trigger.isInsert || (oldOpp.StageName != 'Closed Won');

        if (isNowClosedWon && wasNotClosedWon) {
            tasksToInsert.add(new Task(
                Subject = 'Follow Up Test Task',
                WhatId = opp.Id
            ));
        }
    }

    if (!tasksToInsert.isEmpty()) {
        insert tasksToInsert;
    }
}