public with sharing class AccountInlineEditController {

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts() {
        return [SELECT Id, Name, Industry, Phone FROM Account LIMIT 20];
    }

    @AuraEnabled
    public static void updateAccounts(List<Account> accountsToUpdate) {
        update accountsToUpdate;
    }
}