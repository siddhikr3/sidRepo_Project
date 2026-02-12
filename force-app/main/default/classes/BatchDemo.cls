public class BatchDemo Implements database.batchable<sobject>{
    public list<Account> start(database.batchablecontext sbc){
        list<Account> accList = [Select id,Name,phone from Account where phone != null];
        return accList;
    }
    public void Execute(database.batchablecontext ebc,list<Account> accList){ 
        list<Account> accsList = new list<Account>();
        for(Account acc :accList){
            acc.Phone = '9059040383';
            accsList.add(acc);
        }
        update accsList;
    }
    public void Finish(database.batchablecontext fbc){
        
    }
    
}