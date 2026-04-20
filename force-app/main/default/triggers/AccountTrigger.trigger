trigger AccountTrigger on Account (before insert , before update,before Delete , After insert) {
    if(Trigger.isBefore){
          if(Trigger.isInsert){
         for(Account acc : Trigger.new){
        if(acc.Industry == null){
            acc.Industry ='Agriculture';
        }
    }
    }
   
    if(Trigger.isUpdate){
        for(Account acc : Trigger.new){
            if (acc.Rating == 'Hot'){
            acc.Type = 'Other';
        }
        }
    }
    if(Trigger.isDelete){
        for(Account acc : Trigger.old){
            if(acc.Rating == 'Hot'){
                acc.addError('You Cannot Delete a Hot Account !');
            }
        }
    }
    }
    List<Contact> conList = new List<Contact> ();
    if(Trigger.isAfter && Trigger.isInsert){
        for(Account acc : Trigger.new){
            Contact c = new Contact();
            c.LastName ='Default Contact';
            c.AccountId = acc.Id;
            conList.add(c);
            
        }
        if(!conList.isEmpty()){
            insert conList;
        }
    }
}