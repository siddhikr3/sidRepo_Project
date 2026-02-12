trigger OpportunityTrigger on Opportunity (Before update,after insert, after update, after delete, after undelete) {
    if(trigger.isupdate && trigger.isbefore){
       // OpportunityTriggerHandler.toRestrictAnyUpdateOpp(trigger.new,trigger.oldmap);
    }
    
    Set<Id> accIds = new Set<Id>();
    if(trigger.isAfter & (trigger.isInsert || trigger.isUndelete)){
        if(!trigger.new.isEmpty()){
            for(Opportunity opp : trigger.new){
                if(opp.AccountId != null){
                    accIds.add(opp.AccountId);
                }
            }
        }
    }
    
    if(trigger.isAfter && trigger.isUpdate){
        
        if(!trigger.new.isEmpty()){
            for(Opportunity oppor : trigger.new){
                if(oppor.AccountId != trigger.oldMap.get(oppor.Id).AccountId){
                    accIds.add(oppor.AccountId);
                    accIds.add(trigger.oldMap.get(oppor.Id).AccountId);
                }
                else{
                    accIds.add(oppor.AccountId); 
                }
            }
            
        }
    }
    
    if(trigger.isAfter && trigger.isDelete){
        if(!trigger.old.isEmpty()){
            for(Opportunity oldOpp : trigger.old){
                accIds.add(oldOpp.AccountId);
            }
        }
    }
    
    if(!accIds.isEmpty()){
        
        List<AggregateResult> aggrList = [SELECT AccountId ids, sum(Amount) totalAm FROM Opportunity
                                          WHERE AccountId IN : accIds GROUP BY AccountId];
        Map<Id,Account> accMap = new Map<Id,Account>();
        
        if(!aggrList.isEmpty())
        {
            for(AggregateResult aggr : aggrList)
            {
                Account acc = new Account();
                acc.Id = (Id)aggr.get('ids');
                acc.Total_Opp_Amount__c = (Decimal)aggr.get('totalAm');
                accMap.put(acc.Id,acc);
            }
        }
        else
        {
            for(Id accId : accIds)
            {
                Account acc = new Account();
                acc.Id = accId;
                acc.Total_Opp_Amount__c = 0;
                accMap.put(acc.Id,acc);
            }
        }
        
        if(!accMap.isEmpty())
        {
            update accMap.values();
        }
    }
}