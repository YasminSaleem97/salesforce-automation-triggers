trigger SubscriptionTrigger on Subscription__c (after insert, after update, after delete, after undelete) {
    if(Trigger.isAfter){
        if(Trigger.isInsert||Trigger.isUpdate||Trigger.isDelete||Trigger.isUndelete){
            SubscriptionTriggerHandler.updateAccountTotals(
                Trigger.new,
                Trigger.old,
                Trigger.isDelete,
                Trigger.isUndelete);
        }
    }
}