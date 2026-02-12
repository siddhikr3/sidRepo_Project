public class createAccountFromLwc {
    @AuraEnabled
    public static Account createAccountRec(Account recInfoFromLwc){
        try {
            system.debug(recInfoFromLwc);
           Account accRecs = new Account();
           accRecs.Age__c = recInfoFromLwc.Age__c;
           accRecs.ismarried__c = recInfoFromLwc.ismarried__c;
           accRecs.Courses__c = recInfoFromLwc.Courses__c;
            insert accRecs;
            system.debug(accRecs.id);
            return recInfoFromLwc;
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}