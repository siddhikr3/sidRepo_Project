trigger DepartmentTrigger on Departments__c (before insert,after insert) {
    if(trigger.isinsert){
        system.debug('this is executing before insert: '+trigger.new);
    }

}