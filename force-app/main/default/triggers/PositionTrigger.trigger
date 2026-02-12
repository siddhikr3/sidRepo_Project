trigger PositionTrigger on postion__c (before insert) {
    if(trigger.isinsert && trigger.isbefore){
        PositionHandlerClass.handleBeforeInsertActivities(trigger.new);
    }

}