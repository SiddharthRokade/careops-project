public class OpportunityUpdate {
    public static List<Opportunity> getDetails(List<Opportunity> OppList ) {
        
        if(OppList == null || OppList.isEmpty()){
           
            return OppList;
        }
        
        for(Opportunity Opp : OppList){
            if(Opp.StageName == 'Prospecting'){
                Opp.Approval_Status__c = 'Pending';
            }
        }
        
        return OppList;
        
    }
}