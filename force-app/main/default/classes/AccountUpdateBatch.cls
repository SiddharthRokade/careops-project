global class AccountUpdateBatch implements Database.Batchable<sObject>{
    global Database.QueryLocator start(Database.BatchableContext bc){
        String query = 'Select Id, BillingCity , BillingCountry, BillingState,  AccountNumber ,Name From Account Where BillingCity = \'Mumbai\' ';
        return Database.getQueryLocator(query);
    }
    global void execute (Database.BatchableContext bc , List<Account> accList){
        for(Account acc : accList){
            acc.BillingState = 'Maharashtra';
            acc.BillingCountry = 'India';
        }
        update accList;
    }
    global void finish(Database.BatchableContext bc){
        System.Debug('Done');
    }
    }