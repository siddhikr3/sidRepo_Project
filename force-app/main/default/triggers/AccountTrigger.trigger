trigger AccountTrigger on Account (After update, After insert, Before Delete,Before insert) {
    
    /*if(trigger.isdelete && trigger.isbefore){
AccountTriggerHandler.dontDeleteRecWhenVipTrue(trigger.old);
}

if(trigger.isupdate && trigger.isafter){
//AccountTriggerHandler.afterUpdateActivities(trigger.new, trigger.oldmap);
}

if(trigger.isupdate && trigger.isafter){
// AccountTriggerHandler.methToUpdateAccRelatedContsPhone(trigger.new, trigger.oldmap);
} */

/*if(trigger.isAfter && (trigger.isinsert || trigger.isupdate)){
AccountTriggerHandler.methToCreateAccRelatedConts(trigger.new,trigger.oldMap);
} */
  
    
    
    /*Map<id,Account> accMap = new Map<id,Account>();
    
    if(trigger.isAfter && trigger.isUpdate){  
        for(Account acc : trigger.new){
            if(acc.Phone != trigger.oldMap.get(acc.id).Phone){       
                accMap.put(acc.id,acc);             
            }
        }            
        List<Contact> accRltConts = [SELECT Id, Phone, AccountId FROM Contact WHERE AccountId IN : accMap.keyset()];
        List<Contact> contsToUpdate = new List<Contact>();
        
        if(!accRltConts.isEmpty()){            
            for(Contact con : accRltConts){               
                con.Phone = accMap.get(con.AccountId).Phone;
                contsToUpdate.add(con);
            }
        }
        update contsToUpdate; */
        
    if(trigger.isinsert && trigger.isAfter){
        AccountTriggerHandler.methToCreateAccContRecs(trigger.new);
    }   
}