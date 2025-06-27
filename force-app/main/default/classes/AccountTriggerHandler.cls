/**
 * @description       : 
 * @author            : Yasmin Saleem
 * @group             : 
 * @last modified on  : 06-27-2025
 * @last modified by  : Yasmin Saleem
 * When an Account is inserted with Channel_Source__c = 'Email', do the following:

✅ Step 1 — In AccountTrigger:
Create a Task with:

Subject: "Patient got onboarded"

WhatId: The Account Id

Status: "Not Started"

Priority: "Normal"
**/
public with sharing class AccountTriggerHandler {
    public static void createTaskAfterAccountInsert(List<Account> newAccounts) {
        List<Task> tasksToInsert = new List<Task>();
       
        for(Account acc: newAccounts){
          if(acc.Channel_Source__c == 'Email'){
            Task newTask = new Task( Subject='Patient got onboarded', WhatId=acc.Id, Status='Not Stared', Priority= 'Normal');
            tasksToInsert.add(newTask);
          }
        }
        if(!tasksToInsert.isEmpty()){
          insert tasksToInsert;
        }
    }
}