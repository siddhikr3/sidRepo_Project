public class CaseHandlerClass {
    public static void handleAfterInsertActivities(list<Case> newCaseRecords){
        list<Id> lstOfNewCaseIds = new list<Id>();
        
        for(Case cs : newCaseRecords){
            lstOfNewCaseIds.add(cs.id);
            
        }
    }
    
    public static void afterInsertTheCaseActivity(List<Case> newCaseRecs){
        Set<Id> accIds = new Set<Id>();
        
        if(!newCaseRecs.isEmpty()){
            for(Case cs : newCaseRecs){
                if(cs.AccountId != null){
                    accIds.add(cs.AccountId);
                }
            }
    }
        Map<Id,Account> accMap = new Map<Id,Account>([SELECT Id, Latest_Case_Number__c FROM Account WHERE Id IN : accIds]);
        
    }
}