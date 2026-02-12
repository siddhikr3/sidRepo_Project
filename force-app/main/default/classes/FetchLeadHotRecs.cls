public with sharing class FetchLeadHotRecs {
    @AuraEnabled(cacheable=true)
    public static List<Lead> leadHotRecords() {
        return [SELECT Id, Name, Status, Rating FROM Lead WHERE Rating = 'Hot' LIMIT 10];
    }
}