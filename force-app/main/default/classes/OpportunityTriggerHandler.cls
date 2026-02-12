public class OpportunityTriggerHandler {
    //How would you restrict any update on Opportunity after the CloseDate is past today?
    public static void toRestrictAnyUpdateOpp(list<Opportunity> newRecords, map<id,Opportunity> mapOldRecords){
        for(Opportunity opp : newRecords){
            Opportunity oppOld = mapOldRecords.get(opp.id);
            if(opp.CloseDate != oppOld.CloseDate || opp.Name !=  oppOld.Name || opp.Amount != oppOld.Amount){
                opp.addError('you cant update this opportunity bcz it is closed');
            }
        }
    }
}