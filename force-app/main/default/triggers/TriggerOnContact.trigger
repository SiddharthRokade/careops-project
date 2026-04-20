trigger TriggerOnContact on Contact (before insert) {
    for(Contact con : Trigger.new){
        if(con.Phone == null){
            con.Phone = '9999999999';
        }
    }
}