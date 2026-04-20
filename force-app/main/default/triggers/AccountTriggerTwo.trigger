trigger AccountTriggerTwo on Account (before insert) {
    for(Account acc : Trigger.new){
        if(acc.Industry == null){
            acc.Industry = 'IT';
        }
    }
}