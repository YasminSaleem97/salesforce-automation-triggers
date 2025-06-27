/**
 * @description       : 
 * @author            : Yasmin Saleem
 * @group             : 
 * @last modified on  : 06-27-2025
 * @last modified by  : Yasmin Saleem
**/
trigger AccountTrigger on Account (after insert) {
  if(Trigger.isAfter && Trigger.isInsert){
    AccountTriggerHandler.createTaskAfterAccountInsert(Trigger.new);
  }
}