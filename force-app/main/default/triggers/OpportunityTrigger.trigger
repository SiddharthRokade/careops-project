trigger OpportunityTrigger on Opportunity (before insert , before Update , before Delete , after insert) {
    if(Trigger.isBefore){
        if(Trigger.isInsert){
            for(Opportunity Opp : Trigger.new){
                if(Opp.LeadSource == null){
                    Opp.LeadSource = 'web';
                }
            }
        }
        if(Trigger.isUpdate){
            for(Opportunity Opp : Trigger.new){
                if(Opp.Amount > 100000){
                    Opp.Description = 'Big Deal - Handle with Care';
                }
            }
        }
        if(Trigger.isDelete){
            for(Opportunity Opp : Trigger.old){
                if(Opp.StageName == 'Closed Won'){
                    Opp.addError('You Cannot Delete Opportunity due to it is Closed Won');
                }
            }
        } 
    }
    
    if(Trigger.isAfter){
        List<Task> taskList = new List<Task>();
        for(Opportunity Opp : Trigger.new){
            Task t = new Task();
            t.Subject = 'Call Client immediately';
            t.Priority = 'High';
            t.WhatId = Opp.Id;
            
            taskList.add(t);
        }
        
        if(!taskList.isEmpty()){
            insert taskList;
        }
    }

}