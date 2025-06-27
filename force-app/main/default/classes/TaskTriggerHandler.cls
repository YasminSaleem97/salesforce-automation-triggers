/**
 * @description       : 
 * @author            : Yasmin Saleem
 * @group             : 
 * @last modified on  : 06-27-2025
 * @last modified by  : Yasmin Saleem
**/
public with sharing class TaskTriggerHandler {
  public static void handleTaskAfterInsert(List<Task> newTasksList){
    Set<Id> accountIds = new Set<Id>();
    for(Task t:newTasksList){
      if(t.WhatId!= null && String.valueOf(t.WhatId).startsWith('001')){
        accountIds.add((Id)t.WhatId);
      }
    }
    if(accountIds.isEmpty()) return;
    Map<Id,Account> accMap = new Map<Id, Account>([SELECT Id, Email__c FROM Account WHERE Id IN :accountIds]);
    List<Task> tasksToInsert = new List<Task>();
    List<Messaging.SingleEmailMessage> emailList = new List<Messaging.SingleEmailMessage>();
     
      for(Task t:newTasksList){
        if(accMap.containsKey(t.WhatId)  && accMap.get(t.WhatId).Email__c != null){
          Account acc = accMap.get(t.WhatId);
          Task newTask = new Task(Subject='Email Sent', WhatId = acc.Id, Email__c = acc.Email__c, OwnerId = UserInfo.getUserId());
          tasksToInsert.add(newTask);
        
        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
        email.setToAddresses(new String[] {acc.Email__c} );
        email.setSubject('Welcome');
        email.SetPlainTextBody('You have successfully onboarded');
        Id orgWideEmailId = [SELECT Id FROM OrgWideEmailAddress LIMIT 1].Id;
        email.setOrgWideEmailAddressId(orgWideEmailId);


        emailList.add(email);
        }
      }
      if(!tasksToInsert.isEmpty()){
        insert tasksToInsert;
      }

      if(!emailList.isEmpty()){
        Messaging.sendEmail(emailList);
      }

  }
}