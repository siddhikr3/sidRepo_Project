public class PositionHandlerClass {
    public static void handleBeforeInsertActivities(List<postion__c> lstOfNewRecs){
        for(postion__c pos : lstOfNewRecs){
            if(pos.Position_Status__c == 'New Position'){
                pos.Open_Date__c = date.today();
                pos.Max_Pay__c = 10000;
                pos.Min_Pay__c = 15000;
            }
        }
    }
}