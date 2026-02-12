public class CreateContactFrmLwc {
    @AuraEnabled
    public static Contact contactFrmLwc(Contact conInfoFromLwc){
        try {
          
        return conInfoFromLwc;

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }

}