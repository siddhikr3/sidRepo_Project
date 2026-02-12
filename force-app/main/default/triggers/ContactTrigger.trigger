trigger ContactTrigger on Contact (after insert, after update , before Insert) {
    /*  if(Trigger.isAfter && Trigger.isInsert) {
// ContactHandler.syncContactPhones(Trigger.new);
}

if(trigger.isafter && (trigger.isupdate || trigger.isinsert)){
// ContactHandler.methToUpdateContRelatedAccDescription(trigger.new, trigger.oldMap);
}

if(trigger.isbefore && trigger.isinsert){
// ContactHandler.beforeInsertActivities(trigger.new);
}

if(trigger.isBefore && (trigger.isInsert || trigger.isUpdate)){
//ContactHandler.validateContactCountOnAccount(trigger.new);
}*/
    /*Set<Id> accIds = new Set<Id>();
    
    if(trigger.isAfter && trigger.isUpdate){        
        for(Contact con : trigger.new){      
            if(con.Account != null && con.Description != trigger.oldMap.get(con.Id).Description){                
                accIds.add(Con.AccountId);          
            }
        }       
        
    Map<Id,Account> accMap = new Map<Id,Account>([SELECT Id, Description FROM Account WHERE Id IN : accIds]);
    List<Account> accList = new List<Account>();
    
    for(Contact con : trigger.new){
        Account acc = accMap.get(con.AccountId);
        acc.Description = con.Description;
        accList.add(acc);
    }
    
    update accList;
    }*/

}