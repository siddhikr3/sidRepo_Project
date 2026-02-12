public class ContactHandler {
    public static void syncContactPhones(List<Contact> newContacts) {
        Set<Id> accountIds = new Set<Id>();

        // Collect Account IDs from new contacts
        for(Contact con : newContacts){
            if(con.AccountId != null){
                accountIds.add(con.AccountId);
            }
        }

        //if(accountIds.isEmpty()) return;

        // Get Account with Phone and their existing contacts
        Map<Id, Account> accountMap = new Map<Id, Account>(
            [SELECT Id, Phone, 
                    (SELECT Id, Phone FROM Contacts) 
             FROM Account 
             WHERE Id IN :accountIds AND Phone != null]
        );

        List<Contact> contactsToUpdate = new List<Contact>();

        for(Contact con : newContacts){
            Account acc = accountMap.get(con.AccountId);
            if(acc != null){
                // Update phone of new contact
                con.Phone = acc.Phone;
                contactsToUpdate.add(con);

                // Update existing contacts of that account
                for(Contact existingCon : acc.Contacts){
                    if(existingCon.Phone != acc.Phone){
                        existingCon.Phone = acc.Phone;
                        contactsToUpdate.add(existingCon);
                    }
                }
            }
        }

        // DML update for all contacts
        if(!contactsToUpdate.isEmpty()){
            update contactsToUpdate;
        }
    }
    
    public static void methToUpdateContRelatedAccDescription(list<Contact> newContRecs, Map<Id,Contact> oldContRecs){
        
        set<id> accIds = new set<id>();
         
        for(Contact con : newContRecs){
            if(con.AccountId != null && con.Description != oldContRecs.get(con.AccountId).Description){
                accIds.add(con.AccountId);
            }
        }
        if(!accIds.isEmpty()){
            Map<Id,Account> accMap = new Map<Id,Account>([SELECT Id,Description FROM Account WHERE Id In : accIds]);
            List<Account> accsToUpdate = new List<Account>();
            
            if(!newContRecs.isEmpty()){
                for(Contact cont : newContRecs){
                    Account acc = accMap.get(cont.Id); 
                    acc.Description = cont.Description;
                    accsToUpdate.add(acc);
                }
            }
            
            if(!accsToUpdate.isempty()){
                update accsToUpdate;
            }
        }
    }
    
    public static void beforeInsertActivities(List<Contact> contNewRecs){
         
        if(!contNewRecs.isEmpty()){
            for(Contact con : contNewRecs){
                con.Description = 'newly created contact....';
            }
        }
        
    }
    
    public static void validateContactCountOnAccount(List<Contact> newContRecs){
        
        Set<Id> accIds = new Set<Id>();
        
        if(!newContRecs.isEmpty()){
            for(Contact con : newContRecs){
                if(con.AccountId != null){
                    accIds.add(con.AccountId);
                }
            }
        }
        
        if(!accIds.isEmpty()){
            
            Map<Id,Integer> contactCountMap = new Map<Id,Integer>();
            
            List<AggregateResult> aggrList = [SELECT AccountId, Count(Id) contactCount FROM Contact
                                              WHERE AccountId IN : accIds GROUP BY AccountId];
            
           if(!aggrList.isEmpty()){
                for(AggregateResult aggr : aggrList){
                contactCountMap.put((Id)aggr.get('AccountId'),(Integer)aggr.get('contactCount'));
                }
           }
            
        }
    }
    
}