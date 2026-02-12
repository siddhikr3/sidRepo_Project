trigger CaseTrigger on Case (after insert) {
    if(trigger.isafter && trigger.isinsert) {
    //  CaseHandlerClass.handleAfterInsertActivities(trigger.new);
    }
    
    if(trigger.isInsert && trigger.isAfter){
        CaseHandlerClass.afterInsertTheCaseActivity(trigger.new);
    }
}