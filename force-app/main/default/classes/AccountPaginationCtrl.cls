public with sharing class AccountPaginationCtrl {
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts(Integer limitSize, Integer offsetSize) {
        return [
            SELECT Id, Name, Industry, Rating
            FROM Account
            ORDER BY Name
            LIMIT :limitSize
            OFFSET :offsetSize
        ];
    }
}