public class BankApxClass {
   /* public static void mandatorycheck(list<Account> newrecs){
        switch on trigger.OperationType{
        when BEFORE_INSERT{
        for(Account accnewrecs : newrecs){
         if(accnewrecs.phone == null){
           accnewrecs.phone.addError('phone number must be 10 digits');
         }
         }
         }
         }
       }
    public static void validActivecheck(list<Account> newrecs){
    switch on trigger.OperationType{
        when BEFORE_INSERT{
        for(Account accnewrecs : newrecs){
         if(accnewrecs.Active__c == null){
           accnewrecs.Active__c.addError(' you Idiot how can you forger of Active accHolder');
         }
         }
         }
         }
         } 
     public static void updateAccounts(List<Account> accounts) {
        for (Account acc : accounts) {
            if (acc.AnnualRevenue != null && acc.AnnualRevenue > 100000) {
                acc.Industry = 'Agriculture';
                acc.Type = 'Prospect';
            }
            }
            }
    public static void annualRevenue(list<Account> newrecs){
         for(Account accs : newrecs){
             if(accs.AnnualRevenue <= 100000 && accs.AnnualRevenue >= 5000000){
                accs.Email__c = 'siddu@gmail.com';
             }
    public static void PreventPhoneChange(list<Account> lstofnewrecs){
        for(Account accrc :lstofnewrecs){
            if(accrc.Phone == accrc.Phone){
               accrc.addError('Phone field value cannot be Changed');
            }
        }
    }*/
    public static void MethodToUpdateRelatedContants(list<Account> newAccRecs, list<Account> oldAccRecs ){
        /*list<id> AccIds = new list<id>();
        for(Account newAcc : newAccRecs){
            AccIds.add(newAcc.id);
            for(Account oldAcc : oldAccRecs){
                if(newAcc.phone != oldAcc.phone){
                    
                }
            }
        }
       list<contact> lstofConts = [select id,Name,phone,AccountId from contact where AccountId In: AccIds];
        for(Contact con : lstofConts){
            for(Account ac :newAccRecs){
                con.phone = ac.phone;
            }
        }*/
    }
}