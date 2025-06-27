public with sharing class BoatDataService {

  @AuraEnabled(cacheable= false)
  public static List<BoatReview__c> getAllReviews(Id boatId){
   return [SELECT Boat__c, 	Name, Comment__c, Rating__c
           FROM BoatReview__c
           WHERE Boat__c =: boatId];
  }

  @AuraEnabled(cacheable=true)
  public static List<Boat__c> getBoats(String boatTypeId){
    
    if(String.isNotBlank(boatTypeId)){
      return  [SELECT Name, Boat_Image__c, BoatType__c, Contact__c, Description__c, 	Geolocation__c,
               Length__c, 	Picture__c, Year_Built__c 
               FROM Boat__c
               WHERE BoatType__c = :boatTypeId WITH Security_Enforced];
    }
    else{
      return [SELECT Name, Boat_Image__c, BoatType__c, Contact__c, Description__c, 	Geolocation__c,
              Length__c, Picture__c, Year_Built__c 
              FROM Boat__c
              ];
    }
  }

  @AuraEnabled(cacheable=true)
  public static List<Boat__c> getSimilarBoats(Id boatId, String similarBy){
    return [SELECT Name, Boat_Image__c, BoatType__c, Contact__c, Description__c, 	Geolocation__c,
            Length__c, Picture__c, Year_Built__c , Price__c	
            FROM Boat__c 
            WHERE BoatType__c = :boatId WITH Security_Enforced]; 
  }

  @AuraEnabled(cacheable=true)
  public static List<BoatType__c> getBoatTypes(){
    return [SELECT Name
            FROM BoatType__c 
            WITH Security_Enforced]; 
  }
    

  @AuraEnabled(cacheable=true)
  public static String getBoatsByLocation(String boatTypeId){
    if(String.isNotBlank(boatTypeId)){
      return Json.serialize('SELECT Id, Name, Geolocation__c FROM Boat__c WHERE Id =: boatTypeId');
    }

    else{
      return Json.serialize('SELECT Id, Name, Geolocation__c FROM Boat__c');
    }
    
             

  }

  @AuraEnabled(cacheable=true)
  public static String updateBoatList(Object data){
    List<Boat__c> boatsForUpdate = (List<Boat__c>) JSON.deserialize(
      JSON.serialize(data),
      List<Boat__c>.class
  );
  
  update boatsForUpdate;
  return 'Success: Boats updated successfully';
  }
}