global class LeadUpdateBatch implements Database.Batchable<sObject> {
    global Database.QueryLocator start(Database.BatchableContext bc){
        String Query = 'Select LeadSource,AnnualRevenue,City,Company From Lead Where LeadSource =\'Web Application\' ' ;
        return Database.getQueryLocator(Query);
    }
    global Void execute(Database.BatchableContext bc, List<Lead> Llist){
        for(Lead L1 : Llist){
            l1.LeadSource = 'Web';
        }
       update Llist;
    }
     global Void finish(Database.BatchableContext bc){
            System.debug('Done');
        }
}