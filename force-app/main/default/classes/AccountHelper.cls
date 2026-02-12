public class AccountHelper {
    @AuraEnabled(Cacheable = true)
    public static List<Account> getAccountData(){
        return [Select Id,Name,Industry,Rating From Account With USER_MODE];
        //system.debug(AccRecs);
        //return AccRecs;
    }
}