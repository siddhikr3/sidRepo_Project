global class DelAccsBatch implements Database.Batchable<SObject> {

    global Database.QueryLocator start(Database.BatchableContext bc) {
        return Database.getQueryLocator(
            'SELECT Id,Phone FROM Account WHERE Phone = null'
        );
    }

    global void execute(Database.BatchableContext bc, List<Account> scope) {
        // Delete the records in chunks
        List<Account> dltAccs = new List<Account>();
        for(Account acc : scope){
            if(acc.Phone == Null){
                dltAccs.add(acc);
            } 
        }
        delete dltAccs;   // ✔ safe, allowed
    }

    global void finish(Database.BatchableContext bc) {
        System.debug('Deletion Completed Successfully.');
    }
}