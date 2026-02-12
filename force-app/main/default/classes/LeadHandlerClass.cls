public class LeadHandlerClass {
    //How do you automatically create a Task when a Lead is created?
    public static void handleAfterInsertActivities(list<lead> newLeadRecords){
        list<Task> relatedLdTask = new list<Task>();
        for(Lead newlead : newLeadRecords){
            Task newTask = new Task();
            newTask.Subject = 'Follow up with lead';
            newTask.WhatId = null;
            newTask.WhoId = newlead.Id;
            newTask.Priority = 'High';
            newTask.Status ='In Progress';
            newTask.OwnerId = newlead.OwnerId;
            newTask.ActivityDate = Date.today().addDays(2);
            relatedLdTask.add(newTask);
        }
        insert relatedLdTask;
    }
}