public class  AccountTriggerHandler {
    
    public static void methToCreateAccContRecs(list<Account> newRecords){
        list<contact> contList = new list<contact>();
        if(newRecords != null){
            for(Account acc : newRecords){
                contact con = new contact();
                con.FirstName = 'salesforce';
                con.LastName = 'Developer';
                con.AccountId = acc.Id;
                contList.add(con);
            }
            if(!contList.isempty()){
                insert contList;
            }
        }
    }
    
    //How would you stop users from deleting any Account marked as VIP c true
    public static void dontDeleteRecWhenVipTrue(list<Account> lstOldRecs){
        for(Account acc : lstOldRecs){
            if(acc.VIP__c == true){
                acc.addError('You cant delete this Account VIP IS CHECKED'); 
            }
        }
    }
    
    public static void afterUpdateActivities(list<Account> newAccRecs, Map<id,Account> oldAccRecs){
        
        Map<Id,Account> mapOfAccs = new Map<Id,Account>();
        
        if(!newAccRecs.isEmpty()){
            for(Account acc : newAccRecs){
                if(acc.Phone != oldAccRecs.get(acc.id).Phone){
                     mapOfAccs.put(acc.Id,acc);
                }
            }
        }
        list<Contact> accRelatedCont = [SELECT Id,AccountId, Name, Phone FROM Contact WHERE AccountId IN : mapOfAccs.keyset()];
    }
    
    public static void methToUpdateAccRelatedContsPhone(list<Account> newRecords, Map<id,Account> oldRecords){
        
        Map<Id,Account> accMap = new Map<Id,Account>();
        
        If(!newRecords.isEmpty()){
            for(Account acc : newRecords){
                if( oldRecords.containsKey(acc.Id) && oldRecords.get(acc.id).phone != acc.phone){
                    accMap.put(acc.id,acc);
                    System.debug('Updated Account Phone: ' + acc);
                }
            }
        }
        
        list<Contact> contLst = [SELECT Id,Name,AccountId,Account.Phone FROM Contact 
                                 WHERE AccountId IN : accMap.keyset()];
        List<Contact> contsToUpdate = new List<Contact>();
        if (!contLst.isEmpty()) {
            for (Contact con : contLst) {
                String updatedPhone = accMap.get(con.AccountId).Phone;
                // Only update if contact's phone is different
                if (con.Phone != updatedPhone) {
                    con.Phone = updatedPhone;
                    contsToUpdate.add(con);
                }
            }
        }
        
        if (!contsToUpdate.isEmpty()) {
            System.debug('Contacts to Update: ' + contsToUpdate);
            update contsToUpdate;
        }
    } 
    
    
    public static void methToCreateAccRelatedConts(list<Account> accNewRecords, Map<Id,Account> accOldRecords){
        List<Contact> contsToInsert = new list<Contact>();
        
        if(!accNewRecords.isEmpty()){
            for(Account acc : accNewRecords){
                if(acc.VIP__c == true){
                    Contact cont = new Contact();
                    cont.LastName = acc.Name;
                    cont.Phone = acc.Phone;
                    cont.AccountId = acc.id;
                    contsToInsert.add(cont);
                }
            }
        }
        if(!contsToInsert.isEmpty()){
            Insert contsToInsert; 
        }
    }   
}