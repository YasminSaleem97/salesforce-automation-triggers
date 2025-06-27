/**
 * @description       : 
 * @author            : Yasmin Saleem
 * @group             : 
 * @last modified on  : 06-27-2025
 * @last modified by  : Yasmin Saleem
**/
trigger TaskTrigger on Task (after insert) {
  if(Trigger.isAfter && Trigger.isInsert && !TriggerHandlerHelper.isTriggerRun){
    System.debug('Trigger Running');
    TriggerHandlerHelper.isTriggerRun = True;
    TaskTriggerHandler.handleTaskAfterInsert(Trigger.new);
  }
}