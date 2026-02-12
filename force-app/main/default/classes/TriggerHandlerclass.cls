public class TriggerHandlerclass {
    public static void methodToUpdaterelatedOpp(list<Account> lstofnewrecs, map<id ,Account> mapofcontrecs){
        map<Id,Account> accOfMap = new map<Id,Account>();
        list<Contact> cont = new list<Contact>();
        for(Account acc : lstofnewrecs ){
            if(acc.Phone != mapofcontrecs.get(acc.Id).Phone){
                accOfMap.put(acc.Id,acc); 
            }
        }
        for (Contact con : [SELECT Id, Phone, AccountId FROM Contact WHERE AccountId IN :accOfMap.keySet()]) {
            con.Phone = accOfMap.get(con.AccountId).Phone;
            cont.add(con);
        }
        if(!cont.isEmpty()){
            update cont;
        }
    }
    
}