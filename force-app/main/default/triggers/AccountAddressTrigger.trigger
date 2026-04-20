trigger AccountAddressTrigger on Account (before insert, before update) {
    for (Account acct : Trigger.new) {
        // Only act when user checked the box and BillingPostalCode is populated
        if (acct.Match_Billing_Address__c && acct.BillingPostalCode != null) {
            acct.ShippingPostalCode = acct.BillingPostalCode;
        }
    }
}