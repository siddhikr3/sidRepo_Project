trigger LeadTrigger on Lead(After Insert) {
    if(trigger.isinsert && trigger.isAfter){
        LeadHandlerClass.handleAfterInsertActivities(trigger.new);
    }
 
}