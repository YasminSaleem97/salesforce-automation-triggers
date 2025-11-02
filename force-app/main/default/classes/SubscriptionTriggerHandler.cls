public with sharing class SubscriptionTriggerHandler {
    public static void updateAccountTotals(
        List<Subscription__c> newList,
        List<Subscription__c> oldList, 
        Boolean isDelete,
        Boolean isUndelete
    ){
          Set<Id> accountIds = new Set<Id>();
            if (isDelete && oldList != null) {
                for (Subscription__c sVar : oldList) {
                    if (sVar.Account__c != null) {
                        accountIds.add(sVar.Account__c);
                    }
                }
            } else if (isUndelete && newList != null) {
                for (Subscription__c sVar : newList) {
                    if (sVar.Account__c != null) {
                        accountIds.add(sVar.Account__c);
                    }
                }
            } else {
                if (newList != null) {
                    for (Subscription__c sVar : newList) {
                        if (sVar.Account__c != null) {
                            accountIds.add(sVar.Account__c);
                        }
                    }
                }
                if (oldList != null) {
                    for (Subscription__c sVar : oldList) {
                        if (sVar.Account__c != null) {
                            accountIds.add(sVar.Account__c);
                        }
                    }
                }
            }
          if(accountIds.isEmpty()) return;

          Map<Id, Decimal> accountToTotalMap = new Map<Id,Decimal>();

          for(AggregateResult ar: [
            SELECT Account__c accId, Sum(Subscription_Value__c) total
            FROM Subscription__c 
            WHERE Account__c IN :accountIds 
                AND Status__c = 'Active'
            GROUP BY Account__c 
          ]){
                accountToTotalMap.put((Id) ar.get('accId'), (Decimal)ar.get('total'));               
          }
          List<Account> accountsToUpdate = new List<Account>();
          for(Id accId: accountIds){
            Account acc = new Account(
                Id = accId, 
                Total_Active_Subscriptions__c = accountToTotalMap.containskey(accId)
                    ? accountToTotalMap.get(accId) 
                    : 0
            );
            accountsToUpdate.add(acc);
          }
          try{
            update accountsToUpdate;
          }catch(DmlException ex){
                   System.debug('Error updating Account: ' + ex.getMessage());
           }
    }
}                                  

